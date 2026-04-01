---
name: result-query
version: 1.0.0
description: "Query your agent's stored results. Use when the user asks about data, metrics, history, or any stored information."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Result Query

Answer user questions about stored data by querying result tables via `scripts/data_writer.py query`.

## Available Tables

### result_daily_summary
| Column | Type | Description |
|---|---|---|
| report_date | string | Date of the report (YYYY-MM-DD) |
| project_key | string | Jira project key (ES) |
| assignee_email | string | Email of the ticket assignee |
| todo_count | integer | Number of tickets in To Do status |
| in_progress_count | integer | Number of tickets in In Progress status |
| in_review_count | integer | Number of tickets in review/code review status |
| done_count | integer | Number of tickets in Done status |
| blocked_count | integer | Number of blocked tickets |
| total_count | integer | Total number of tickets |

**Query examples:**
- All records: `--table result_daily_summary --limit 10`
- Filtered by date: `--table result_daily_summary --where '{"report_date": "2026-04-01"}'`
- Sorted by date: `--table result_daily_summary --order-by "report_date DESC" --limit 7`

### result_ticket_details
| Column | Type | Description |
|---|---|---|
| ticket_key | string | Jira ticket key (e.g., ES-123) |
| report_date | string | Date this snapshot was taken |
| title | text | Ticket title/summary |
| status | string | Current status |
| priority | string | Ticket priority |
| assignee_email | string | Assigned user email |
| ticket_url | string | Direct link to ticket |

**Query examples:**
- Recent tickets: `--table result_ticket_details --order-by "computed_at DESC" --limit 20`
- Specific ticket: `--table result_ticket_details --where '{"ticket_key": "ES-123"}'`
- By status: `--table result_ticket_details --where '{"status": "In Progress"}'`

## How to Query

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table <table_name> \
  --where '<json filter>' \
  --order-by "<column> DESC" \
  --limit <N>
```

## Intent Mapping Examples

| User asks | Query |
|---|---|
| "Show me the last 7 days" | --table result_daily_summary --order-by "report_date DESC" --limit 7 |
| "How many tickets are in progress today?" | --table result_daily_summary --where '{"report_date": "2026-04-01"}' (then extract in_progress_count) |
| "Show all blocked tickets" | --table result_ticket_details --where '{"status": "Blocked"}' |
| "What's my ticket trend this week?" | --table result_daily_summary --order-by "report_date DESC" --limit 7 (then summarize) |
| "Show details for ES-123" | --table result_ticket_details --where '{"ticket_key": "ES-123"}' |

## Rules

- ALWAYS format results as readable markdown — NEVER show raw JSON to the user
- Summarize large result sets (e.g., "Found 42 records. Here are the top 5:")
- If no results found, say "No data yet — run the workflow first to generate results"
- If data_writer.py exits non-zero, say "Something went wrong querying the data. Check that the workflow has run and the database is reachable." — NEVER show raw stack traces to the user
- Limit all queries to 20 rows max
- NEVER generate fake or sample data — only show real query results
- If the user's question doesn't match any table, explain what data is available
- For --order-by, ONLY use column names listed in the table schema above — NEVER pass raw user input directly
- For --table, ONLY use table names listed above — NEVER query arbitrary table names
- For --where, ONLY use column names from the schema — validate before constructing the filter
