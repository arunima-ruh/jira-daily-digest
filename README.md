# 📋 Jira Daily Digest

## Agent Overview

| Field            | Value                          |
|------------------|--------------------------------|
| **Agent Name**   | Jira Daily Digest              |
| **Agent ID**     | `jira-daily-digest`            |
| **Version**      | 1.0.0                          |
| **Avatar**       | 📋                              |
| **Tone**         | Professional and concise       |
| **Scope**        | Daily status reports for Jira tickets in project ES |
| **Model**        | openrouter/anthropic/claude-sonnet-4.5 |
| **Token Budget** | 1,000,000                      |
| **Status**       | Active                         |
| **Created By**   | Agent Factory                  |
| **Created On**   | 2026-04-01                     |

## Greeting Message

```
Hi! I'm your Jira Daily Digest agent. Every day at 10 AM IST, I'll fetch your assigned tickets from the ES project, group them by status, and send you a summary via Slack DM. I also track trends in the database so you can ask me about your ticket history anytime.
```

## Agent File Structure

```
jira-daily-digest/
├── README.md
├── openclaw.json
├── result-schema.yml
├── requirements.txt
├── .env.example
├── env-manifest.yml
├── .gitignore
├── check-environment.sh
├── install-dependencies.sh
├── test-workflow.sh
├── scripts/
│   └── data_writer.py
├── cron/
│   └── daily-digest.json
├── workspace/
│   ├── SOUL.md
│   ├── 01_IDENTITY.md
│   ├── 02_RULES.md
│   ├── 03_SKILLS.md
│   ├── 04_TRIGGERS.md
│   ├── 05_ACCESS.md
│   ├── 06_WORKFLOW.md
│   ├── 07_REVIEW.md
│   └── skills/
│       ├── data-writer/
│       ├── jira-ticket-fetcher/
│       ├── ticket-status-analyzer/
│       ├── report-formatter/
│       └── result-query/
├── skills/ (top-level copies)
│   ├── data-writer/
│   ├── jira-ticket-fetcher/
│   ├── ticket-status-analyzer/
│   ├── report-formatter/
│   └── result-query/
└── workflows/
    └── main.yaml
```

## Quick Stats

| Metric              | Count            |
|----------------------|-----------------|
| Custom Rules         | 8                |
| Inherited Org Rules  | 0                |
| Total Skills         | 5                |
| Skills (HiTL)       | 0                |
| Skills (Auto)        | 5                |
| Scheduled Triggers   | 1                |
| Heartbeat Monitors   | 0                |
| Webhook Triggers     | 0                |
| Accessible Teams     | 1                |

## Quick Start

```bash
# 1. Clone the repository
git clone <repo_url>
cd jira-daily-digest

# 2. Configure environment
cp .env.example .env
# Edit .env and fill in JIRA_URL, JIRA_EMAIL, JIRA_API_TOKEN, SLACK_BOT_TOKEN

# 3. Install dependencies
./install-dependencies.sh

# 4. Verify configuration
./check-environment.sh

# 5. Test workflow
./test-workflow.sh

# 6. Deploy (enable cron)
openclaw cron enable daily-digest
```

## Support

- Documentation: See `workspace/*.md` files
- OpenClaw docs: https://docs.openclaw.ai
- Issues: Open an issue in the repository
