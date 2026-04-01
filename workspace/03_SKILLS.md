# Step 3 of 5 — Skills

## Plain English Description (Input)

```
Create a daily Jira digest agent that picks my assigned tickets from project ES, groups them by status, stores data in PostgreSQL, and delivers a summary report via Slack DM every day at 10 AM IST.
```

## Added Skills

| #    | Skill ID          | Skill Name           | Mode   | Risk Level | Description                |
|------|-------------------|----------------------|--------|------------|----------------------------|
| S1   | `data-writer`     | Data Writer          | Auto   | Low        | Writes and queries agent results via scripts/data_writer.py |
| S2   | `jira-ticket-fetcher` | Jira Ticket Fetcher | Auto | Low | Fetches tickets from Jira REST API for project ES |
| S3   | `ticket-status-analyzer` | Status Analyzer | Auto | Low | Groups tickets by status, computes counts, stores daily snapshot |
| S4   | `report-formatter` | Report Formatter    | Auto   | Low        | Formats grouped tickets into Slack-friendly markdown |
| S5   | `result-query`    | Result Query         | Auto   | Low        | Query stored results — user-invocable for conversational data access |

## Execution Mode Summary

| Mode  | Count          | Skill IDs                  |
|-------|----------------|----------------------------|
| HiTL  | 0              | None                       |
| Auto  | 5              | data-writer, jira-ticket-fetcher, ticket-status-analyzer, report-formatter, result-query |

## HiTL Skills — Approval Details

None — all skills run automatically on schedule.

## Skill Dependencies (Execution Order)

```
data-writer (provision)
    ↓
jira-ticket-fetcher
    ↓
ticket-status-analyzer
    ↓
report-formatter
    ↓
slack-sender (native: message tool)
```

## Skills Not Found in Library — Custom Built

| Skill ID              | Reason for Custom Build                |
|-----------------------|----------------------------------------|
| `jira-ticket-fetcher` | Needs project-specific JQL query and output format |
| `ticket-status-analyzer` | Needs custom status grouping logic for ES project |
| `report-formatter`    | Needs specific Slack markdown format with ticket links |

## ClawHub Skills Considered but Not Added

| Skill Name        | Relevance | Reason Not Added                    |
|-------------------|-----------|-------------------------------------|
| `jira` (459 installs) | Medium | Too generic — needed project-specific filtering |
| `jira-automation` (334 installs) | Low | Focused on ticket creation, not reporting |
