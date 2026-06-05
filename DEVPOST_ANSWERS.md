# Submission Answers: Revenue Terms Reasoning Agent

## Project Title

Revenue Terms Reasoning Agent

## Challenge Track

Primary: Reasoning Agents.

Recommended Microsoft platform: Microsoft Foundry.

## Elevator Pitch

Revenue Terms Reasoning Agent audits redacted SOWs and service agreements, remembers approved fallback positions, and helps sales/ops teams route risky terms before legal review.

## What It Does

Revenue Terms Reasoning Agent is a Microsoft Foundry reasoning-agent workflow for implementation firms, RevOps teams, MSPs, and professional-services organizations.

The agent:

1. Accepts redacted contract text.
2. Calls the Revenue Terms audit tool to identify payment, acceptance, scope, renewal, credit/refund, IP, fee escalation, and security/data risks.
3. Uses a memory/data source to retrieve prior approved fallback positions and reviewer decisions.
4. Produces a business-risk report, priority questions, fallback positions, and a sales/ops checklist.
5. Keeps the user in control by asking for approval before saving new fallback preferences or routing next steps.

This is business-risk review, not legal advice.

## Real-World Problem

Professional-services teams often discover bad terms after the customer has already pushed for signature. A single payment-after-acceptance clause, vague customer dependency, broad IP assignment, or uncapped service credit can delay or erase more than the cost of a small implementation sprint.

## How It Uses Microsoft Technology

- Microsoft Foundry: reasoning-agent orchestration, planning, and tool use.
- Hosted endpoint: wraps Revenue Terms Agent `/audit`.
- Memory/data source: Azure AI Search, Dataverse, SharePoint, or visible demo memory for approved fallback positions.
- Human approval: the agent asks before saving new fallback preferences.

## How It Uses Memory

Recommended memory usage:

- store audit runs,
- store approved fallback positions,
- retrieve team-specific clause preferences,
- save final reviewer decisions,
- provide persistent memory for future contract reviews.

## Why It Moves Beyond Chat

The agent does not just answer questions. It executes a multi-step workflow:

1. audits a contract,
2. retrieves historical preferences,
3. drafts fallback positions,
4. asks approval questions,
5. saves accepted decisions,
6. prepares a review checklist.

## Repository

https://github.com/lolomix/revenue-terms-agent/tree/microsoft-agents-league-2026

## Demo Video

Use `DEMO_RECORDING_KIT.md` and `VIDEO_SCRIPT_3_MIN.md`.

## Impact

The target users already sell projects, retainers, renewals, and implementation work. The agent helps reduce late escalations, protect cash flow, and create a reusable clause playbook.
