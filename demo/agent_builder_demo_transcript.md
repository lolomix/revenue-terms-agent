# Agent Builder Demo Transcript

This is a recording aid for the Revenue Terms Agent Google Rapid Agent demo. Use the hosted Agent Builder flow when available; use this transcript as the exact fallback narrative for local prototype recording.

## User Prompt

```text
Review this redacted SaaS implementation SOW before legal markup. Focus on payment timing, acceptance, customer dependencies, scope creep, renewal/termination, service credits, data/security blockers, and reusable IP. Use approved fallback memory if available, but ask before saving any new fallback preference.
```

## Agent Plan

```text
I will audit the redacted SOW for revenue-risk clauses, retrieve approved fallback positions for matching risk types, draft priority questions and fallback language, and ask before saving any new reviewer decision.
```

## Tool Call

```json
{
  "tool": "auditContractRevenueTerms",
  "arguments": {
    "filename": "saas_msa_example.md",
    "no_qdrant": false,
    "text": "<redacted SaaS implementation SOW excerpt>"
  }
}
```

## Tool Result Summary

```text
Risk score: high
Top findings:
1. Payment delay - acceptance and payment timing can be buyer-controlled.
2. IP ownership - work-for-hire or broad assignment can transfer reusable methods/tools.
3. Renewal fee trap - renewal language can allow unclear price increases or weak opt-out.
```

## Partner MCP Retrieval

```json
{
  "collection": "fallback_positions",
  "filter": {
    "active": true,
    "risk_type": {
      "$in": ["payment_delay", "ip_ownership", "renewal_fee_trap"]
    },
    "applies_to_segment": {
      "$in": ["SaaS implementation", ""]
    }
  }
}
```

## Retrieved Memories

```text
payment_delay_saas_net15:
For SaaS implementation work, use Net 15 from invoice date with deemed acceptance after 5 business days.

ip_ownership_background_ip:
Vendor retains all pre-existing IP, tools, frameworks, templates, methods, and reusable components; customer receives a limited license to project deliverables.

renewal_fee_cap_3pct:
Renewal requires written election and any annual increase is capped at the lesser of CPI or 3%.
```

## Agent Response

```text
The SOW has a high revenue-risk profile. I would route three issues before legal markup:

1. Payment timing and acceptance.
Recommended fallback: Net 15 from invoice date, with acceptance deemed after 5 business days unless the customer gives specific written defects.

2. Reusable IP ownership.
Recommended fallback: vendor retains pre-existing IP, tools, frameworks, templates, methods, and reusable components; customer receives a limited license to project deliverables.

3. Renewal fee escalation.
Recommended fallback: renewal requires written election, and any annual increase is capped at the lesser of CPI or 3%.

Before I save these as approved fallback preferences for future SaaS implementation reviews, do you approve them as written, want edits, or want them marked as proposed only?
```

## Human Approval

```text
Approve payment and IP fallback. Mark renewal fee cap as proposed only until finance reviews it.
```

## Save Reviewer Decision

```json
{
  "collection": "reviewer_decisions",
  "document": {
    "decision_id": "decision_demo_001",
    "audit_run_id": "audit_demo_001",
    "approved_by_role": "Revenue Operations",
    "created_at": "2026-06-01T00:00:00Z",
    "decisions": [
      {
        "risk_type": "payment_delay",
        "decision": "approved fallback",
        "memory_id": "payment_delay_saas_net15"
      },
      {
        "risk_type": "ip_ownership",
        "decision": "approved fallback",
        "memory_id": "ip_ownership_background_ip"
      },
      {
        "risk_type": "renewal_fee_trap",
        "decision": "proposed only pending finance review",
        "memory_id": "renewal_fee_cap_3pct"
      }
    ]
  }
}
```

## Final Review Packet

```text
Priority questions:
- Can payment be due on a fixed invoice or milestone date instead of open-ended acceptance?
- Does the IP clause preserve reusable tools, methods, templates, and pre-existing code?
- Who approves renewal price increases and opt-out windows?

Fallback positions:
- Net 15 from invoice date; deemed acceptance after 5 business days.
- Vendor retains pre-existing IP and reusable components.
- Renewal price increase capped at the lesser of CPI or 3%, pending finance approval.

Sales/ops checklist:
- Confirm payment due date is not dependent on unilateral customer acceptance.
- Confirm change requests require written approval before work begins.
- Confirm renewals and convenience termination have business owner approval.
- Confirm credits or refunds are capped.
- Confirm data/security terms map to an approved appendix or review owner.

Boundary:
This is business-risk review, not legal advice. Counsel should approve final contract language.
```
