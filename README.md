# Revenue Terms Reasoning Agent

Revenue Terms Reasoning Agent is a Microsoft Agents League submission branch for contract revenue-risk review.

It exposes a hosted `/audit` tool, then uses a reasoning-agent workflow to retrieve and save approved fallback positions for redacted SOWs, MSAs, order forms, implementation agreements, and managed-services templates.

## Competition Target

- Hackathon: Microsoft Agents League Hackathon
- Official registration: https://info.microsoft.com/Agents-League-Hackathon-Registration.html
- Recommended track: Reasoning Agents
- Recommended platform: Microsoft Foundry
- Public branch URL: https://github.com/lolomix/revenue-terms-agent/tree/microsoft-agents-league-2026
- Project demo URL: https://lolomix.github.io/revenue-terms-agent/

## What It Does

1. Accepts redacted contract text and basic deal context.
2. Calls the audit API to detect payment delay, renewal loss, scope creep, refund/credit, security/data, IP ownership, and renewal-fee risks.
3. Retrieves approved fallback positions from a memory/data source.
4. Produces an agent brief with priority questions, fallback language, and a sales/ops checklist.
5. Asks for human approval before saving new fallback preferences.

This is business-risk review, not legal advice.

## Repository Contents

```text
src/contract_radar/        Audit engine, agent brief builder, memory prototype
scripts/                   Local API server, CLI demo, MCP-style stdio tool
samples/                   Redacted sample contracts, API request, memory data
tests/                     Unit tests for audit, memory, and MCP outputs
docs/                      GitHub Pages project demo
openapi/                   OpenAPI tool schema for the audit action
agent_builder/             System instructions and memory schema references
deploy/                    Cloud Run Dockerfile, deploy script, smoke test
ARCHITECTURE.md            Agent + tool + memory/data-source architecture
DEVPOST_ANSWERS.md         Copy-ready submission draft
VIDEO_SCRIPT_3_MIN.md      Demo recording plan
DEMO_RECORDING_KIT.md      Reproducible recording commands and storyboard
BUILD_CHECKLIST.md         Remaining implementation gates
MICROSOFT_AGENTS_LEAGUE.md Microsoft-specific judging surface and proof checklist
```

## Local Verification

```bash
python -m venv .venv
. .venv/bin/activate
pip install -e .
python -m unittest discover -s tests
```

Run the local audit API:

```bash
python scripts/serve_agent_api.py --host 127.0.0.1 --port 8765
```

In another terminal:

```bash
bash deploy/local_smoke_test.sh
```

Prepare demo recording outputs:

```bash
bash scripts/prepare_demo_recording.sh
```

## Microsoft Foundry Setup

1. Deploy or host the audit API over HTTPS:

```bash
PROJECT_ID=your-cloud-project REGION=us-central1 bash deploy/deploy_cloud_run.sh
```

2. Replace `https://YOUR_CLOUD_RUN_URL` in `openapi/revenue_terms_agent_openapi.yaml` with the hosted URL.
3. Import the OpenAPI file as a Microsoft Foundry action/tool where available.
4. Use `agent_builder/SYSTEM_INSTRUCTIONS.md` as the reasoning-agent instruction block.
5. Configure a visible memory/data source such as Azure AI Search, Dataverse, SharePoint, or a demo memory API.
6. Record the demo with `DEMO_RECORDING_KIT.md` and `VIDEO_SCRIPT_3_MIN.md`.

## Current Status

Completed locally:

- Audit API code and OpenAPI schema.
- Cloud Run Dockerfile and deployment script.
- Reasoning-agent system instructions.
- Local approved-fallback memory schema.
- Unit tests and local smoke-test path.
- Public repo packaging with MIT license.

External actions still required:

- Microsoft Agents League registration/profile activation.
- Microsoft Foundry or Copilot Studio access.
- Hosted HTTPS audit API URL.
- Microsoft Foundry action/tool configuration.
- Memory/data source proof.
- Hosted project URL and demo video.
- Final Microsoft Agents League submission.
