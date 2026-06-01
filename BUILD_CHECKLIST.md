# Google Rapid Agent Build Checklist

## Registration

- [ ] Join Google Cloud Rapid Agent Hackathon on Devpost.
- [ ] Choose partner track: MongoDB recommended, Elastic alternate.
- [ ] Confirm eligibility and rules.

## Google Cloud

- [ ] Create Google Cloud project.
- [ ] Enable required services for Agent Builder/Gemini.
- [ ] Create agent in Google Cloud Agent Builder.
- [ ] Configure tool calling.

## Audit Tool

- [x] Create OpenAPI schema for `/audit` endpoint.
- [x] Create Cloud Run Dockerfile.
- [x] Create Cloud Run deployment script.
- [ ] Host Revenue Terms Agent `/audit` endpoint.
- [x] Test sample request locally through existing API.
- [x] Confirm output includes findings and agent brief.

## Partner MCP

- [ ] Configure selected partner MCP server.
- [x] Create storage/search schema for audit runs and fallback preferences.
- [ ] Test read/write from the agent.
- [ ] Show partner MCP use clearly in demo.

## Demo

- [ ] Use sample contract.
- [x] Prepare local recording kit and reproducible demo outputs.
- [x] Prepare transcript for Gemini/Agent Builder agent planning steps.
- [x] Prepare audit tool call evidence.
- [x] Prepare partner MCP retrieval evidence.
- [x] Prepare human approval prompt and saved fallback example.
- [ ] Record final video with actual hosted/Agent Builder screens.
- [ ] Keep video near 3 minutes.

## Submission

- [x] Hosted project URL: https://lolomix.github.io/revenue-terms-agent/.
- [x] Public GitHub repo live: https://github.com/lolomix/revenue-terms-agent.
- [x] Open-source license visible.
- [x] GitHub Actions CI passing.
- [ ] Demo video URL.
- [ ] Devpost answers pasted from `DEVPOST_ANSWERS.md`.
