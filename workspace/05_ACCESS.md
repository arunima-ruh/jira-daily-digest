# Step 5 of 5 — Access & Permissions

## Team Assignments

| Team           | Access Level | Members                  |
|----------------|--------------|--------------------------|
| Engineering    | Owner        | TBD                      |

## Approval Workflow

| Approver Role  | Scope                    | Notification Channel |
|----------------|--------------------------|----------------------|
| Not configured | —                        | —                    |

## Model Configuration

| Setting                 | Value                    |
|-------------------------|--------------------------|
| Default Model           | `openrouter/anthropic/claude-sonnet-4.5` |
| Token Budget (per run)  | 1,000,000 tokens         |
| Reasoning Mode          | Low (standard)           |
| Temperature             | 0.7                      |

## Skill-Level Permissions

| Skill ID              | Requires Approval | Approver        |
|-----------------------|-------------------|-----------------|
| data-writer           | No                | —               |
| jira-ticket-fetcher   | No                | —               |
| ticket-status-analyzer| No                | —               |
| report-formatter      | No                | —               |
| result-query          | No                | —               |

## External Service Access

| Service       | Access Type | Required Env Vars              |
|---------------|-------------|--------------------------------|
| Jira          | Read-only   | JIRA_URL, JIRA_EMAIL, JIRA_API_TOKEN |
| Slack         | Send DMs    | SLACK_BOT_TOKEN                |
| PostgreSQL    | Read/Write  | PG_CONNECTION_STRING (optional) |

## Rate Limits

| Resource       | Limit                    | Enforcement        |
|----------------|--------------------------|--------------------|
| Jira API       | 100 tickets per fetch    | Client-side        |
| Slack API      | 1 message per run        | Native tool        |
| Database       | No limit                 | —                  |

## Access Summary

| Metric                  | Value                      |
|-------------------------|----------------------------|
| Teams with Access       | 1                          |
| Skills Requiring HiTL   | 0                          |
| External Services       | 3                          |
| Token Budget            | 1,000,000                  |
