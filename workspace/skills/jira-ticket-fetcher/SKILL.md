---
name: jira-ticket-fetcher
version: 1.0.0
description: "Fetches tickets from Jira REST API for project ES assigned to JIRA_EMAIL."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [curl, jq]
      env: [JIRA_URL, JIRA_EMAIL, JIRA_API_TOKEN]
---

# Jira Ticket Fetcher

Fetches tickets from Jira REST API using JQL query.

## I/O Contract

- **Input:** None (uses env vars)
- **Output:** `/tmp/jira_tickets_${RUN_ID}.json`
- **Format:** JSON array of ticket objects

## Execution

```bash
{baseDir}/scripts/run.sh
```
