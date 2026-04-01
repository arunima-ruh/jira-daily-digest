---
name: data-writer
version: 1.0.0
description: "Writes and queries agent results via scripts/data_writer.py."
user-invocable: false
metadata:
  openclaw:
    always: true
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Data Writer

Handles all database operations with safety guards. No DROP/DELETE/TRUNCATE allowed.

## Provision (first run only)

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py provision
```

## Write to result_daily_summary

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py write \
  --table result_daily_summary \
  --conflict "report_date,project_key,assignee_email" \
  --run-id "${RUN_ID}" \
  --records '[{"report_date": "2026-04-01", "project_key": "ES", "assignee_email": "user@example.com", "todo_count": 5, "in_progress_count": 3, "in_review_count": 2, "done_count": 10, "blocked_count": 1, "total_count": 21}]'
```

## Write to result_ticket_details

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py write \
  --table result_ticket_details \
  --conflict "ticket_key,report_date" \
  --run-id "${RUN_ID}" \
  --records '[{"ticket_key": "ES-123", "report_date": "2026-04-01", "title": "Fix login bug", "status": "In Progress", "priority": "High", "assignee_email": "user@example.com", "ticket_url": "https://yourcompany.atlassian.net/browse/ES-123"}]'
```

## Query result_daily_summary

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table result_daily_summary \
  --limit 10 \
  --order-by "report_date DESC"
```

## Query result_ticket_details

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table result_ticket_details \
  --limit 20 \
  --order-by "computed_at DESC"
```
