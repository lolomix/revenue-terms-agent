#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

PYTHON="${PYTHON:-python3}"
PORT="${PORT:-8765}"
API_URL="http://127.0.0.1:${PORT}"
OUT="demo_outputs"

mkdir -p "$OUT"

server_pid=""
cleanup() {
  if [[ -n "$server_pid" ]]; then
    kill "$server_pid" >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT

if ! curl -fsS "${API_URL}/health" >/dev/null 2>&1; then
  "$PYTHON" scripts/serve_agent_api.py --host 127.0.0.1 --port "$PORT" >"${OUT}/api_server.log" 2>&1 &
  server_pid="$!"
  for _ in $(seq 1 30); do
    if curl -fsS "${API_URL}/health" >/dev/null 2>&1; then
      break
    fi
    sleep 0.2
  done
fi

curl -fsS "${API_URL}/health" >"${OUT}/health.json"
curl -fsS "${API_URL}/capabilities" >"${OUT}/capabilities.json"
curl -fsS "${API_URL}/audit" \
  -H "Content-Type: application/json" \
  -d @samples/api_request.json \
  >"${OUT}/audit_response.json"

"$PYTHON" scripts/memory_agent_demo.py samples/saas_msa_example.md \
  --memory samples/clause_memory.json \
  --segment "SaaS implementation" \
  --no-qdrant \
  -o "${OUT}/memory_agent_report.md"

"$PYTHON" - <<'PY'
import json
from pathlib import Path

out = Path("demo_outputs")
audit = json.loads((out / "audit_response.json").read_text(encoding="utf-8"))
top = audit["findings"][:3]
lines = [
    "# Demo Recording Summary",
    "",
    f"- Health: {(out / 'health.json').read_text(encoding='utf-8').strip()}",
    f"- Backend: {audit['backend']}",
    f"- Risk score: {audit['risk_score']}/100",
    f"- Findings: {len(audit['findings'])}",
    "",
    "## Top Findings",
]
for item in top:
    lines.extend([
        "",
        f"### {item['label']} - severity {item['severity']}/5",
        f"- Source: {item['source']} / {item['heading']}",
        f"- Action: {item['action']}",
    ])
lines.extend([
    "",
    "## Agent Brief",
    "",
    audit["agent_brief"]["executive_summary"],
    "",
    "## Recording Files",
    "",
    "- demo_outputs/audit_response.json",
    "- demo_outputs/memory_agent_report.md",
    "- demo/agent_builder_demo_transcript.md",
    "- demo/mongodb_mcp_seed.json",
])
(out / "demo_summary.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
PY

echo "Demo recording assets written to ${OUT}/"
echo "Open ${OUT}/demo_summary.md, ${OUT}/audit_response.json, and ${OUT}/memory_agent_report.md"
