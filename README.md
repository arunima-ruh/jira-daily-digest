# 📋 Jira Daily Digest

Daily Jira status report for your assigned tickets delivered via Slack DM.

## Features

✅ Daily automated reports at 9 AM UTC
✅ Status breakdown (To Do, In Progress, Done)
✅ Detailed ticket list with links
✅ Historical trend tracking
✅ Native Slack integration

## Quick Start

```bash
git clone <repo-url>
cd jira-daily-digest
pip install -r requirements.txt
cp .env.example .env
# Edit .env with your credentials
```

## Environment Variables

- `JIRA_URL` — Your Jira instance URL
- `JIRA_EMAIL` — Your Jira email
- `JIRA_API_TOKEN` — API token from Jira settings
- `JIRA_USER_EMAIL` — Your email (for filtering)
- `SLACK_BOT_TOKEN` — Slack bot token
- `PG_CONNECTION_STRING` — PostgreSQL (optional)

## Usage

Runs automatically at 9 AM UTC daily. Or trigger manually:
```
"Run the daily Jira digest workflow"
```

## License

MIT
