---
name: report-formatter
version: 1.0.0
description: "Formats grouped tickets into Slack-friendly markdown with direct ticket links."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [jq]
      env: [RUN_ID]
---

# Report Formatter

Formats ticket data into a readable Slack message grouped by status.

## I/O Contract

- **Input:** `/tmp/jira_tickets_${RUN_ID}.json`
- **Output:** `/tmp/slack_message_${RUN_ID}.txt`
- **Format:** JSON → Plain text (Slack markdown)

## Execution

```bash
{baseDir}/scripts/run.sh
```
