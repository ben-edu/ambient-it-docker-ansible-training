# SORIA — Jenkins AI design pilot (PED-015)

This standalone pipeline lives in the public training-control repository, not in the SORIA website repository. Never put API keys, private trainer references, student data, or sensitive billing details here. It does not publish to staging or production, run generated commands, grant access to teaching VMs, or change the existing CI/CD.

## Install once in Jenkins

1. Use the existing folder `SORIA-AI` and Pipeline job `soria-ai-design`. In the **folder's** Credentials store, Secret text ID `soria-gemini-api-key` holds the Gemini key. Folder scope is not a replacement for restricting Job/Configure, Run/Replay and artifact/read permissions.
2. Use a dedicated Linux worker (e.g. Ubuntu 24.04, Python 3, Git, compatible Java 21/25 per Jenkins version, 1 executor), not the controller nor an Ambient IT lab VM. In Manage Jenkins → Nodes → New Node, create Permanent Agent with name and label `soria-ai`, remote root `/home/jenkins/agent`, usage Only build jobs with label expressions matching this node. Launch agent by connecting it to the controller; use WebSocket if offered. The node page provides its own agent.jar and unique command; download the jar and run the displayed command as the unprivileged agent user on that Linux worker. Do not copy the node secret into chat or public docs. Verify Connected/Online. For durable operation run the same agent command via a locally managed service with restricted secret storage. If you already have an eligible dedicated trusted node, add the label there instead. No Jenkins global configuration changes required.
3. In the job → Configure → Pipeline, Definition: **Pipeline script from SCM**, SCM: Git, repository URL `https://github.com/ben-edu/ambient-it-docker-ansible-training.git`, Credentials: none, branch specifier `*/main`, Script Path `automation/soria-ai/Jenkinsfile`. Save. Disable scheduled triggers; invoke manually first.
4. First **Build Now** (if no parameters exposed yet) or **Build with Parameters**, MODE=DRY_RUN, ALLOW_API=false. The initial Jenkins build may be necessary to initialize parameters. Tests and preflight require no network beyond SCM checkout, no key.
5. Next **Build with Parameters**: MODE=PILOT, ALLOW_API=true (only with approved budget). Leave the other defaults. One normal model interaction plus one Antigravity interaction, polls and file download; a failure stops further generation. The pipeline uses a bounded remote sandbox, no web search tool configured, no production or external credentials provided. Review console, report and cloud usage before rerunning. The privately approved initial spending limit is a test-campaign spending target; the provider's token guard and timeouts do **not** implement a hard monetary ceiling. The current model is Hydrogen; the agent cap is 12,000 non-cached tokens, potentially exceeded by one model step. Model usage includes reasoning; environment compute is not billed during preview per official documentation. Prices and availability must be checked on the actual project. No automatic retries.

## Modes

| MODE | Result |
|---|---|
| DRY_RUN | Offline mocked tests + manifest (Git commit, SHA256 of public contracts/source/brief), report; no model interaction. |
| PILOT | Gemini text marker plus Antigravity-produced French HTML marker, downloaded and structurally checked; archive report and ZIP. |
| GEMINI_DESIGN | Single bounded Gemini request producing a candidate standalone HTML; requires BRIEF, PUBLIC_SOURCE, SOURCE_REF and AUDIENCE. |
| AGENT_DESIGN | Agent generates a candidate HTML file in a fresh sandbox; downloads the fixed path, checks basic structure and packages it. Planned cap 40,000 tokens for this separately approved design job, not part of the pilot. |

For DESIGN, copy only the relevant **public** source excerpt and exact URL/version into the parameters; these parameters are visible on Jenkins. The public learner and oral-script rules and catalogue are read automatically from the checked-out Git revision. The source excerpt's hash is recorded; its claimed reference remains user-supplied. Formateur candidates stay private in restricted Jenkins artifacts. Do not insert private reference files into parameters. DESIGN requires authorization and a budget for that build; the pilot does not authorize later paid generations.

Download the candidate ZIP from the build's Artifacts, along with manifest/report. Treat HTML and any embedded code as untrusted; do not make automated website changes. Basic HTML structure validation is not accessibility/visual QA, course accuracy verification, build validation or a real TP test. Review each artifact and apply the existing integration flow after approval. Exact private site source imports, permanent managed-agent registration, visual/browser/technical tests and staging integration remain future tasks.

## Local checks and troubleshooting

`python3 -m unittest discover -s automation/soria-ai -p 'test_*.py' -v`

- Waiting for executor: node `soria-ai` must be online and label must match.
- Credential not found: check ID and folder store, not global controller credentials.
- 401/403: key access or model availability; 429: quota; 400: request or preview API configuration; no automatic retry.
- Agent incomplete/timeout: inspect status/usage; cancellation is attempted on known active interaction, not guaranteed if network/process is lost. No retry automatically.
- Report `PILOT_OK` is connection/file-transfer evidence only. `CANDIDATE_CREATED` is not a pedagogical approval.
- 15 builds/10 artifact builds retained; workspace cleaned after archive.

Official references: [Interactions](https://aistudio.google.com/docs/interactions-overview), [Managed Agents](https://aistudio.google.com/docs/managed-agents-quickstart), [Agent budget](https://aistudio.google.com/docs/antigravity-agent#budget-controls), [Pricing](https://aistudio.google.com/docs/pricing), [Jenkins agents](https://www.jenkins.io/doc/book/using/using-agents/), [Jenkins Pipeline](https://www.jenkins.io/doc/book/pipeline/getting-started/).
