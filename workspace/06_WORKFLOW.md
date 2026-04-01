# Step 6 of 5 — Workflow Diagram

## Workflow: main

**Trigger:** Cron (`30 4 * * *`)

```
START
  |
  ├─> [Provision Database] ← [Auto]
  |     skill: data-writer
  |     action: Create schema and tables (idempotent)
  |     risk: Low
  |
  ├─> [Fetch Jira Tickets] ← [Auto]
  |     skill: jira-ticket-fetcher
  |     action: GET /rest/api/3/search (project ES, assignee JIRA_EMAIL)
  |     output: /tmp/jira_tickets_${RUN_ID}.json
  |     risk: Low
  |
  ├─> [Analyze Status] ← [Auto]
  |     skill: ticket-status-analyzer
  |     input: /tmp/jira_tickets_${RUN_ID}.json
  |     action: Group tickets by status, compute counts
  |     write: result_daily_summary, result_ticket_details
  |     risk: Low
  |
  ├─> [Format Report] ← [Auto]
  |     skill: report-formatter
  |     input: /tmp/jira_tickets_${RUN_ID}.json
  |     output: /tmp/slack_message_${RUN_ID}.txt
  |     format: Slack markdown with ticket links
  |     risk: Low
  |
  └─> [Send to Slack] ← [Auto]
        tool: message (native)
        channel: slack
        target: @me (DM)
        input: /tmp/slack_message_${RUN_ID}.txt
        risk: Low
  |
END
```

## Exception Handling

| Step                  | Failure Behavior                       | Retry? |
|-----------------------|----------------------------------------|--------|
| Provision Database    | Continue (database optional)           | No     |
| Fetch Jira Tickets    | Stop workflow, notify user             | No     |
| Analyze Status        | Stop workflow, notify user             | No     |
| Format Report         | Stop workflow, notify user             | No     |
| Send to Slack         | Stop workflow, notify user             | No     |

## Workflow Metadata

| Attribute       | Value                          |
|-----------------|--------------------------------|
| Total Steps     | 5                              |
| HiTL Steps      | 0                              |
| Auto Steps      | 5                              |
| External Calls  | 2 (Jira API, Slack API)        |
| Database Writes | 2 (result_daily_summary, result_ticket_details) |
| Estimated Duration | 10-15 seconds               |
