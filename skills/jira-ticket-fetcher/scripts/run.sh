#!/usr/bin/env bash
set -euo pipefail

# ── Environment Validation ────────────────────────────────────────────────────
: "${JIRA_URL:?ERROR: JIRA_URL not set}"
: "${JIRA_EMAIL:?ERROR: JIRA_EMAIL not set}"
: "${JIRA_API_TOKEN:?ERROR: JIRA_API_TOKEN not set}"
: "${RUN_ID:?ERROR: RUN_ID not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
OUTPUT_FILE="/tmp/jira_tickets_${RUN_ID}.json"
TEMP_FILE="/tmp/jira_fetch_raw_${RUN_ID}.json"

# ── Fetch Tickets from Jira ───────────────────────────────────────────────────
JQL="project = ES AND assignee = \"${JIRA_EMAIL}\" ORDER BY updated DESC"
ENCODED_JQL=$(echo -n "${JQL}" | jq -sRr @uri)

echo "[jira-ticket-fetcher] Fetching tickets for project ES assigned to ${JIRA_EMAIL}..."

curl -s -f -X GET \
  -u "${JIRA_EMAIL}:${JIRA_API_TOKEN}" \
  -H "Content-Type: application/json" \
  "${JIRA_URL}/rest/api/3/search?jql=${ENCODED_JQL}&maxResults=100&fields=summary,status,priority,assignee,updated" \
  > "${TEMP_FILE}" || {
    echo "ERROR: Failed to fetch from Jira API" >&2
    rm -f "${TEMP_FILE}"
    exit 1
  }

# ── Transform to Standard Format ──────────────────────────────────────────────
jq '[.issues[] | {
  ticket_key: .key,
  title: .fields.summary,
  status: .fields.status.name,
  priority: (.fields.priority.name // "None"),
  assignee_email: (.fields.assignee.emailAddress // "Unassigned"),
  ticket_url: "\(env.JIRA_URL)/browse/\(.key)",
  updated: .fields.updated
}]' "${TEMP_FILE}" > "${OUTPUT_FILE}" || {
  echo "ERROR: Failed to transform Jira response" >&2
  rm -f "${TEMP_FILE}" "${OUTPUT_FILE}"
  exit 1
}

rm -f "${TEMP_FILE}"

# ── Output Validation ─────────────────────────────────────────────────────────
if [ ! -s "${OUTPUT_FILE}" ]; then
  echo "ERROR: Output file is empty" >&2
  exit 1
fi

TICKET_COUNT=$(jq 'length' "${OUTPUT_FILE}")
echo "[jira-ticket-fetcher] Fetched ${TICKET_COUNT} tickets successfully"
echo "[jira-ticket-fetcher] Output: ${OUTPUT_FILE}"
