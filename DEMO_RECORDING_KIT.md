# Demo Recording Kit

Use this kit to record a 2:45-3:00 Google Rapid Agent demo once the hosted Agent Builder flow is available. It also supports a local prototype recording while Cloud Run, Agent Builder, and partner MCP credentials are still pending.

## Public URLs

- Project demo: https://lolomix.github.io/revenue-terms-agent/
- GitHub repo: https://github.com/lolomix/revenue-terms-agent
- OpenAPI schema: https://github.com/lolomix/revenue-terms-agent/blob/main/openapi/revenue_terms_agent_openapi.yaml
- Deploy guide: https://github.com/lolomix/revenue-terms-agent/blob/main/DEPLOYMENT_GUIDE.md

## Local Prep

From the repo root:

```bash
python -m venv .venv
. .venv/bin/activate
pip install -e ".[qdrant]"
bash scripts/prepare_demo_recording.sh
```

Generated local outputs:

```text
demo_outputs/health.json
demo_outputs/audit_response.json
demo_outputs/memory_agent_report.md
demo_outputs/demo_summary.md
```

Do not commit `demo_outputs/`; it is a recording workspace.

## Recording Timeline

### 0:00-0:20 - Product and Problem

Show:

- https://lolomix.github.io/revenue-terms-agent/
- headline, static audit demo, and Agent Workflow section.

Voiceover:

```text
Revenue Terms Agent helps implementation, RevOps, and managed-services teams catch revenue-risk clauses before signature. It focuses on payment timing, scope creep, renewals, credits, security blockers, and reusable IP ownership.
```

### 0:20-0:45 - Agent Builder Setup

Show:

- `openapi/revenue_terms_agent_openapi.yaml`
- `agent_builder/SYSTEM_INSTRUCTIONS.md`

Voiceover:

```text
The Agent Builder agent uses this OpenAPI tool schema to call the hosted audit API. The instructions require the agent to audit redacted text, retrieve approved fallback memory from partner MCP, ask for human approval, and return a final review packet.
```

### 0:45-1:25 - Audit Tool Call

Show local or hosted API output:

```bash
bash scripts/prepare_demo_recording.sh
```

Open:

```text
demo_outputs/audit_response.json
```

Point out:

- `risk_score`
- `findings`
- exact source excerpts
- `agent_brief.fallback_positions`
- `agent_brief.sales_ops_checklist`

Voiceover:

```text
The audit tool returns structured findings rather than a chat answer: risk score, clause-level findings, exact excerpts, why each term matters commercially, and fallback positions for sales and operations review.
```

### 1:25-2:05 - Partner MCP Memory

Show:

- `demo/mongodb_mcp_seed.json`
- `demo_outputs/memory_agent_report.md`

Voiceover:

```text
For the partner MCP track, approved fallback positions are stored as memory records. The demo uses MongoDB-shaped records for payment delay, IP ownership, and renewal fee risk. The agent retrieves only active memories relevant to the detected risk type and business segment.
```

### 2:05-2:35 - Human Approval

Show:

- `demo/agent_builder_demo_transcript.md`

Voiceover:

```text
The agent does not silently save new legal preferences. It asks the user to approve, edit, or reject a proposed fallback before writing a reviewer decision back to partner MCP memory.
```

### 2:35-3:00 - Impact

Show:

- final checklist in `demo/agent_builder_demo_transcript.md`
- public project URL again

Voiceover:

```text
The output is a reusable review packet: findings, fallback positions, priority questions, and a sales/ops checklist. The team catches revenue risk earlier and builds a clause playbook over time. This is business-risk review, not legal advice.
```

## Agent Builder Demo Prompt

```text
Review this redacted SaaS implementation SOW before legal markup. Focus on payment timing, acceptance, customer dependencies, scope creep, renewal/termination, service credits, data/security blockers, and reusable IP.
```

Paste the content of:

```text
samples/saas_msa_example.md
```

## Must Show For Submission

- Google Cloud Agent Builder or a clear Agent Builder configuration screen.
- Gemini or Agent Builder reasoning/orchestration.
- `auditContractRevenueTerms` tool call.
- Partner MCP memory retrieval.
- Human approval before saving memory.
- Final review packet.
- Business-risk-not-legal-advice boundary.

## Current External Gaps

- Cloud Run hosted API URL.
- Google Cloud Agent Builder agent.
- Partner MCP server credentials/config.
- Final recorded demo video URL.
