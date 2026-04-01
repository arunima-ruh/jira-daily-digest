#!/usr/bin/env bash
set -euo pipefail

# ── Environment Validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${PROJECT_ROOT:?ERROR: PROJECT_ROOT not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/jira_tickets_${RUN_ID}.json"
SUMMARY_FILE="/tmp/daily_summary_${RUN_ID}.json"
DETAILS_FILE="/tmp/ticket_details_${RUN_ID}.json"

# ── Input Validation ──────────────────────────────────────────────────────────
if [ ! -s "${INPUT_FILE}" ]; then
  echo "ERROR: Input file ${INPUT_FILE} is missing or empty" >&2
  exit 1
fi

echo "[ticket-status-analyzer] Analyzing tickets..."

# ── Compute Status Counts ─────────────────────────────────────────────────────
REPORT_DATE=$(date -u +%Y-%m-%d)

jq --arg date "${REPORT_DATE}" '{
  report_date: $date,
  project_key: "ES",
  assignee_email: (.[0].assignee_email // "unknown"),
  todo_count: ([.[] | select(.status == "To Do")] | length),
  in_progress_count: ([.[] | select(.status == "In Progress")] | length),
  in_review_count: ([.[] | select(.status | test("Review|Code Review"; "i"))] | length),
  done_count: ([.[] | select(.status == "Done")] | length),
  blocked_count: ([.[] | select(.status | test("Blocked"; "i"))] | length),
  total_count: length
}' "${INPUT_FILE}" | jq -s '.' > "${SUMMARY_FILE}" || {
  echo "ERROR: Failed to compute summary" >&2
  exit 1
}

# ── Prepare Ticket Details ────────────────────────────────────────────────────
jq --arg date "${REPORT_DATE}" 'map({
  ticket_key: .ticket_key,
  report_date: $date,
  title: .title,
  status: .status,
  priority: .priority,
  assignee_email: .assignee_email,
  ticket_url: .ticket_url
})' "${INPUT_FILE}" > "${DETAILS_FILE}" || {
  echo "ERROR: Failed to prepare ticket details" >&2
  exit 1
}

# ── Write to Database ─────────────────────────────────────────────────────────
echo "[ticket-status-analyzer] Writing summary to database..."
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_daily_summary \
  --conflict "report_date,project_key,assignee_email" \
  --run-id "${RUN_ID}" \
  --records "$(cat ${SUMMARY_FILE})" || {
    echo "ERROR: Failed to write summary to database" >&2
    exit 1
  }

echo "[ticket-status-analyzer] Writing ticket details to database..."
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_ticket_details \
  --conflict "ticket_key,report_date" \
  --run-id "${RUN_ID}" \
  --records "$(cat ${DETAILS_FILE})" || {
    echo "ERROR: Failed to write ticket details to database" >&2
    exit 1
  }

echo "[ticket-status-analyzer] Analysis complete. Summary and details written to database."
