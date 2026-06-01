# Revenue Terms Agent

Revenue Terms Agent is a Google Cloud Agent Builder submission package for contract revenue-risk review.

It wraps the proven Contract Revenue Radar audit engine as a hosted `/audit` tool, then uses Gemini/Agent Builder plus a partner MCP memory layer to retrieve and save approved fallback positions for redacted SOWs, MSAs, order forms, implementation agreements, and managed-services templates.

## Competition Target

- Hackathon: Google Cloud Rapid Agent Hackathon
- Official page: https://rapid-agent.devpost.com/
- Target prize: $5,000 partner-track first prize
- Recommended partner track: MongoDB MCP
- Alternate partner track: Elastic MCP
- Public repo URL: https://github.com/lolomix/revenue-terms-agent
- Project demo URL: https://lolomix.github.io/revenue-terms-agent/

## What It Does

1. Accepts redacted contract text and basic deal context.
2. Calls the audit API to detect payment delay, renewal loss, scope creep, refund/credit, security/data, IP ownership, and renewal-fee risks.
3. Retrieves approved fallback positions from partner MCP memory.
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
openapi/                   Agent Builder OpenAPI tool schema
agent_builder/             System instructions and MongoDB MCP memory schema
deploy/                    Cloud Run Dockerfile, deploy script, smoke test
ARCHITECTURE.md            Agent + tool + partner MCP architecture
DEVPOST_ANSWERS.md         Copy-ready submission draft
VIDEO_SCRIPT_3_MIN.md      Demo recording plan
DEMO_RECORDING_KIT.md      Reproducible recording commands and storyboard
BUILD_CHECKLIST.md         Remaining implementation gates
```

## Local Verification

```bash
python -m venv .venv
. .venv/bin/activate
pip install -e ".[qdrant]"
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

## Agent Builder Setup

1. Deploy the audit API to Cloud Run:

```bash
PROJECT_ID=your-google-cloud-project REGION=us-central1 bash deploy/deploy_cloud_run.sh
```

2. Replace `https://YOUR_CLOUD_RUN_URL` in `openapi/revenue_terms_agent_openapi.yaml` with the Cloud Run URL.
3. Import the OpenAPI file as an Agent Builder tool.
4. Use `agent_builder/SYSTEM_INSTRUCTIONS.md` as the agent instruction block.
5. Configure the selected partner MCP server, ideally MongoDB MCP using `agent_builder/MONGODB_MCP_MEMORY_SCHEMA.md`.
6. Record the demo with `DEMO_RECORDING_KIT.md` and `VIDEO_SCRIPT_3_MIN.md`.

## Current Status

Completed locally:

- Audit API code and OpenAPI schema.
- Cloud Run Dockerfile and deployment script.
- Agent Builder system instructions.
- MongoDB MCP memory schema.
- Unit tests and local smoke-test path.
- Public repo packaging with MIT license.

External actions still required:

- Google Cloud project with billing/permissions.
- Cloud Run deployment URL.
- Agent Builder agent configuration.
- Partner MCP server credentials/config.
- Hosted project URL and demo video.
- Devpost submission.
