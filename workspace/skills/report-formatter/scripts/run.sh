#!/usr/bin/env bash
set -euo pipefail

# ── Environment Validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/jira_tickets_${RUN_ID}.json"
OUTPUT_FILE="/tmp/slack_message_${RUN_ID}.txt"

# ── Input Validation ──────────────────────────────────────────────────────────
if [ ! -s "${INPUT_FILE}" ]; then
  echo "ERROR: Input file ${INPUT_FILE} is missing or empty" >&2
  exit 1
fi

echo "[report-formatter] Formatting report..."

# ── Generate Report ───────────────────────────────────────────────────────────
REPORT_DATE=$(date -u +"%B %d, %Y")

cat > "${OUTPUT_FILE}" <<EOF
📋 *Jira Daily Digest - ES Project*
_${REPORT_DATE}_

EOF

# Group tickets by status
for STATUS in "To Do" "In Progress" "In Review" "Done" "Blocked"; do
  TICKETS=$(jq -r --arg status "${STATUS}" '
    [.[] | select(.status == $status or (.status | test($status; "i")))] |
    if length > 0 then
      "\n*\($status)* (\(length) tickets)\n" +
      (map("• <\(.ticket_url)|\(.ticket_key)> - \(.title)") | join("\n"))
    else
      empty
    end
  ' "${INPUT_FILE}")
  
  if [ -n "${TICKETS}" ]; then
    echo -e "${TICKETS}" >> "${OUTPUT_FILE}"
  fi
done

# Add summary footer
TOTAL=$(jq 'length' "${INPUT_FILE}")
echo -e "\n───────────────────────────" >> "${OUTPUT_FILE}"
echo "*Total:* ${TOTAL} tickets" >> "${OUTPUT_FILE}"

# ── Output Validation ─────────────────────────────────────────────────────────
if [ ! -s "${OUTPUT_FILE}" ]; then
  echo "ERROR: Output file is empty" >&2
  exit 1
fi

echo "[report-formatter] Report formatted successfully"
echo "[report-formatter] Output: ${OUTPUT_FILE}"
