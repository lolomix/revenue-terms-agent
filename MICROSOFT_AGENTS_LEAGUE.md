# Microsoft Agents League Submission Surface

This branch packages Revenue Terms Agent for the Microsoft Agents League Hackathon.

Official registration:

```text
https://info.microsoft.com/Agents-League-Hackathon-Registration.html
```

Target track:

```text
Reasoning Agents
```

Recommended Microsoft platform:

```text
Microsoft Foundry
```

## Project

Revenue Terms Reasoning Agent helps sales, delivery, finance, and operations teams review redacted SOWs, MSAs, order forms, and service templates before legal markup.

The agent:

1. accepts redacted contract text and deal context,
2. calls the structured `/audit` tool,
3. detects payment delay, acceptance risk, scope creep, renewal loss, credits, security blockers, reusable-IP exposure, and renewal-fee risk,
4. retrieves approved fallback positions from a memory/data source,
5. reasons about owner routing and next questions,
6. requires human approval before saving fallback preferences,
7. produces a final review packet.

This is business-risk review, not legal advice. Counsel should approve final contract language.

## Microsoft Reasoning-Agent Story

The strongest judging story is a multi-step reasoning workflow:

- classify contract context,
- call a deterministic tool,
- retrieve prior decisions,
- rank risks by revenue impact,
- route findings to business owners,
- ask for human approval,
- persist approved fallback preferences,
- return a final packet.

## Demo Proof To Capture

The final Microsoft submission still needs real external proof:

- Microsoft Foundry project or agent name,
- hosted `/audit` API URL,
- tool/action call from Microsoft Foundry,
- memory/retrieval proof using Azure AI Search, Dataverse, SharePoint, or a visible demo memory source,
- human approval step,
- final review packet,
- public/unlisted YouTube or Vimeo demo video.

## Files

```text
README.md
ARCHITECTURE.md
DEVPOST_ANSWERS.md
VIDEO_SCRIPT_3_MIN.md
openapi/revenue_terms_agent_openapi.yaml
scripts/serve_agent_api.py
scripts/memory_agent_demo.py
samples/clause_memory.json
```

## Verification

```bash
python -m unittest discover -s tests
python scripts/memory_agent_demo.py
python scripts/serve_agent_api.py --host 127.0.0.1 --port 8765
```

In another terminal:

```bash
bash deploy/local_smoke_test.sh
```

## Revenue Evidence Boundary

This branch is prize-submission preparation only. It does not count toward revenue unless official prize/payment confirmation is received and saved as evidence.
