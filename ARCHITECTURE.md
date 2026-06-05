# Architecture: Revenue Terms Agent

## System Overview

```text
User goal
  -> Microsoft Foundry reasoning agent
  -> multi-step planning/reasoning
  -> Revenue Terms audit tool
  -> memory/data source
  -> Agent brief + fallback positions + checklist
  -> Human approval
  -> Save accepted decisions
```

## Tool 1: Contract Audit

Local audit tool:

```text
scripts/serve_agent_api.py
```

Local memory prototype:

```text
src/contract_radar/memory_agent.py
scripts/memory_agent_demo.py
samples/clause_memory.json
```

Endpoint:

```text
POST /audit
```

Input:

- `text`
- `filename`

Output:

- `risk_score`
- `findings`
- `agent_brief`
- `markdown_report`

## Tool 2: Memory / Data Source

Recommended memory records:

- `audit_runs`
- `clause_preferences`
- `fallback_positions`
- `reviewer_decisions`
- `team_playbooks`

Example memory record:

```json
{
  "team": "implementation",
  "risk_type": "payment_delay",
  "approved_fallback": "Payment due Net 15 from milestone completion; acceptance deemed after 5 business days.",
  "approved_by": "finance",
  "created_at": "2026-06-01"
}
```

## Agent Steps

1. Ask user for contract text and business context.
2. Call `/audit`.
3. Retrieve matching fallback preferences from memory/data source.
4. Compare new findings to approved preferences.
5. Draft fallback positions and priority questions.
6. Ask user which positions to approve.
7. Save approved positions back to the memory/data source.
8. Return final review packet.

## Human Oversight

The agent cannot approve final legal language. It asks the user before saving preferences and flags final counsel review.

## Hosted Prototype

Minimum viable hosted setup:

- Cloud Run service for `/audit`.
- Microsoft Foundry agent with audit tool/action.
- Memory/data source configured with Azure AI Search, Dataverse, SharePoint, or a visible demo memory API.
- Public demo URL with sample contract flow.

Before external memory wiring, the local prototype proves the workflow by reading approved memories from JSON, filtering active records by risk type and segment, and producing `memory_agent_report.md`.
