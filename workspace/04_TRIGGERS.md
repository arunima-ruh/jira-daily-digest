# Step 4 of 5 — Triggers

## Conversational Triggers

| Trigger Type      | Enabled | Description                          |
|-------------------|---------|--------------------------------------|
| Direct Messages   | Yes     | User can query stored data via chat  |
| @Mentions         | No      | Not applicable (no group channels)   |
| Keyword Detection | No      | Not configured                       |

**Sample conversational queries:**
- "How many tickets are in progress today?"
- "Show me the last 7 days of summaries"
- "What tickets are blocked?"

## Scheduled Triggers (Cron)

| Job Name        | Schedule           | Workflow | Description                    |
|-----------------|--------------------|----------|--------------------------------|
| daily-digest    | `30 4 * * *`       | main     | Daily Jira status report at 10 AM IST (4:30 AM UTC) |

**Human-readable schedule:** Every day at 10:00 AM IST

## Heartbeat Triggers

| Heartbeat Type  | Interval | Action                               |
|-----------------|----------|--------------------------------------|
| Health Check    | None     | Not configured                       |

## Webhook Triggers

| Webhook Name    | Source        | Event Type   | Action                |
|-----------------|---------------|--------------|----------------------|
| None            | —             | —            | Not configured       |

## Trigger Summary

| Metric                  | Value                      |
|-------------------------|----------------------------|
| Total Triggers          | 2                          |
| Scheduled Jobs          | 1                          |
| Conversational Intents  | 1                          |
| Webhooks                | 0                          |
| Heartbeats              | 0                          |
