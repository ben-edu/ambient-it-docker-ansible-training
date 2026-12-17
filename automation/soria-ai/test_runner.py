"""Offline unit tests. No network, secrets or paid calls."""
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
import json
import os
import zipfile
import runner

HTML = '<!doctype html><html lang="fr"><head><title>SORIA</title></head><body>SORIA_AGENT_OK</body></html>'


class RunnerTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.out = Path(self.tmp.name)
        self.patch_out = patch.object(runner, "OUT", self.out)
        self.patch_out.start()
        self.addCleanup(self.patch_out.stop)

    def test_extract_only_final_text(self):
        obj = {"steps": [{"type": "thought", "content": [{"type": "text", "text": "skip"}]},
                         {"type": "model_output", "content": [{"type": "text", "text": "ok"}]}]}
        self.assertEqual(runner.output_text(obj), "ok")

    def test_usage_no_string_fields(self):
        self.assertEqual(runner.usage({"usage": {"total_tokens": 15, "other": "ignore"}}),
                         {"total_tokens": 15})

    def test_html_structure(self):
        self.assertEqual(runner.html_candidate(HTML, runner.PILOT_MARKER), HTML + "\n")

    def test_html_fenced(self):
        self.assertEqual(runner.html_candidate("```html\n" + HTML + "\n```"), HTML + "\n")

    def test_html_invalid(self):
        for val in ("plain text", HTML.replace('lang="fr"', 'lang="en"'), HTML.replace("<title>SORIA</title>", "")):
            with self.assertRaises(runner.Failure):
                runner.html_candidate(val)

    def test_id_validation(self):
        self.assertEqual(runner.safe_id("environments/env_123", "environments"), "env_123")
        for val in ("../leak", "https://example.com", ".", None):
            with self.assertRaises(runner.Failure):
                runner.safe_id(val)

    def test_pilot_end_to_end_mock(self):
        (self.out / "manifest.json").write_text("{}")
        responses = [
            {"id": "i_1", "status": "completed", "steps": [{"type":"model_output","content":[{"type":"text","text":"SORIA_GEMINI_OK"}]}],
             "usage":{"total_tokens":15}},
            {"id":"i_2","status":"in_progress"},
            {"id":"i_2","status":"completed","environment_id":"env_2","usage":{"total_tokens":300}},
            HTML.encode(),
        ]
        with patch.dict(os.environ, {"MODE":"PILOT","AUDIENCE":"APPRENANT","ALLOW_API":"true"}), \
             patch.object(runner, "api", side_effect=responses) as api, patch.object(runner.time, "sleep"):
            runner.execute()
        calls = api.call_args_list
        self.assertEqual(len(calls), 4)
        self.assertEqual(calls[0].args[2]["store"], False)
        self.assertEqual(calls[1].args[2]["agent_config"]["max_total_tokens"], 12000)
        self.assertEqual(calls[1].args[2]["tools"], [{"type":"code_execution"}])
        self.assertEqual(calls[3].args[1], "/environments/env_2/files/workspace/soria-pilot.html?alt=media")
        report = json.loads((self.out / "report.json").read_text())
        self.assertEqual(report["status"], "PILOT_OK")
        self.assertEqual(report["interactions"][1]["usage"]["total_tokens"], 300)
        with zipfile.ZipFile(self.out / "soria-candidate.zip") as z:
            self.assertEqual(set(z.namelist()), {"manifest.json","report.json","gemini-pilot.txt","agent-pilot.html"})

    def test_pilot_failure_does_not_call_agent(self):
        (self.out / "manifest.json").write_text("{}")
        with patch.dict(os.environ, {"MODE":"PILOT","ALLOW_API":"true"}), \
             patch.object(runner, "api", side_effect=runner.Failure("Gemini HTTP 429")) as api:
            with self.assertRaises(runner.Failure):
                runner.execute()
        self.assertEqual(api.call_count, 1)
        self.assertEqual(json.loads((self.out / "report.json").read_text())["status"], "FAILED")

    def test_no_api_without_flag(self):
        with patch.dict(os.environ, {"MODE":"PILOT","ALLOW_API":"false"}), patch.object(runner, "api") as api:
            with self.assertRaises(runner.Failure):
                runner.execute()
        api.assert_not_called()

    def test_incomplete_agent_is_not_pilot_ok(self):
        steps = []
        with patch.object(runner, "api", return_value={"id":"i_2","status":"incomplete","usage":{"total_tokens":12000}}) as api:
            with self.assertRaises(runner.Failure):
                runner.agent_call("synthetic", steps, "soria-pilot.html")
        self.assertEqual(api.call_count, 1)
        self.assertEqual(steps[0]["status"], "incomplete")

    def test_agent_cancel_on_poll_failure(self):
        steps = []
        responses = [{"id":"i_2","status":"in_progress"}, runner.Failure("poll failed"), {"status":"cancelled"}]
        with patch.object(runner, "api", side_effect=responses) as api, patch.object(runner.time, "sleep"):
            with self.assertRaises(runner.Failure):
                runner.agent_call("synthetic", steps, "soria-pilot.html")
        self.assertEqual(api.call_args_list[-1].args, ("POST","/interactions/i_2/cancel"))
        self.assertTrue(steps[0]["cancellation_requested"])

    def test_design_candidate_mock(self):
        (self.out / "manifest.json").write_text("{}")
        with patch.dict(os.environ, {"MODE":"GEMINI_DESIGN","ALLOW_API":"true","AUDIENCE":"APPRENANT",
                                     "BRIEF":"expliquer le besoin", "PUBLIC_SOURCE":"TP", "SOURCE_REF":"D04"}), \
             patch.object(runner, "read_public_context", return_value=("contracts", {})), \
             patch.object(runner, "model_call", return_value=HTML) as model:
            runner.execute()
        self.assertIn("expliquer le besoin", model.call_args.args[0])
        self.assertEqual(json.loads((self.out / "report.json").read_text())["status"], "CANDIDATE_CREATED")


if __name__ == "__main__":
    unittest.main()
