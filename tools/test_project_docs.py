#!/usr/bin/env python3
"""Regression tests for the documentation guard, on isolated temporary copies."""
import shutil
import tempfile
import unittest
import sys
from pathlib import Path
sys.dont_write_bytecode = True
from check_project_docs import ROOT, check

class ProjectDocsTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name) / "repo"
        shutil.copytree(ROOT, self.root, ignore=shutil.ignore_patterns(
            ".git", "__pycache__", ".venv"))

    def change(self, rel, mutate):
        p = self.root / rel
        p.write_text(mutate(p.read_text(encoding="utf-8")), encoding="utf-8")

    def assert_detected(self, phrase):
        errors, *_ = check(self.root)
        self.assertTrue(any(phrase in err for err in errors), errors)

    def test_current_snapshot(self):
        self.assertEqual(check(self.root)[0], [])

    def test_duplicate_decision(self):
        def duplicate(s):
            row = next(l for l in s.splitlines() if l.startswith("| GOV-001 |"))
            return s + "\n" + row + "\n"
        self.change("docs/governance/DECISION_REGISTER.md", duplicate)
        self.assert_detected("ID en double")

    def test_missing_successor(self):
        self.change("docs/governance/DECISION_REGISTER.md",
                    lambda s: s.replace("Remplacée par LAB-004", "Remplacée par LAB-999"))
        self.assert_detected("successeur absent/inconnu")

    def test_handoff_too_long(self):
        self.change("HANDOFF.md", lambda s: s + "\n" + "mot " * 701)
        self.assert_detected("mots > 700")

    def test_second_reprise(self):
        self.change("HANDOFF.md", lambda s: s + "\n## Point de reprise immédiat\n")
        self.assert_detected("une reprise unique")

    def test_missing_link(self):
        self.change("README.md", lambda s: s + "\n[absent](missing.md)\n")
        self.assert_detected("lien local introuvable")

    def test_missing_checkpoint(self):
        self.change("docs/pedagogy/REVUE_INTERMEDIAIRE.md",
                    lambda s: s.replace("| CP11 |", "| CP99 |"))
        self.assert_detected("critère CP11 absent")

if __name__ == "__main__":
    unittest.main()
