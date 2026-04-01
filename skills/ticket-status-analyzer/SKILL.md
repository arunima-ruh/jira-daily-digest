---
name: ticket-status-analyzer
version: 1.0.0
description: "Groups tickets by status, computes counts, stores daily snapshot."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [python3, jq]
      env: [RUN_ID, PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Ticket Status Analyzer

Groups tickets by status and writes aggregated counts to the database.

## I/O Contract

- **Input:** `/tmp/jira_tickets_${RUN_ID}.json`
- **Output:** Database write to `result_daily_summary` and `result_ticket_details`
- **Format:** JSON → PostgreSQL

## Execution

```bash
{baseDir}/scripts/run.sh
```
