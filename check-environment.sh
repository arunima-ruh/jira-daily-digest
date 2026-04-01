#!/usr/bin/env bash
set -euo pipefail

echo "Checking environment for Jira Daily Digest..."

# Required variables
REQUIRED=(
  "JIRA_URL"
  "JIRA_EMAIL"
  "JIRA_API_TOKEN"
  "SLACK_BOT_TOKEN"
)

# Optional variables
OPTIONAL=(
  "PG_CONNECTION_STRING"
  "ORG_ID"
  "AGENT_ID"
)

MISSING=()

for VAR in "${REQUIRED[@]}"; do
  if [ -z "${!VAR:-}" ]; then
    MISSING+=("$VAR")
  else
    echo "✓ $VAR is set"
  fi
done

for VAR in "${OPTIONAL[@]}"; do
  if [ -z "${!VAR:-}" ]; then
    echo "⚠ $VAR is not set (optional)"
  else
    echo "✓ $VAR is set"
  fi
done

if [ ${#MISSING[@]} -gt 0 ]; then
  echo ""
  echo "ERROR: Missing required environment variables:"
  for VAR in "${MISSING[@]}"; do
    echo "  - $VAR"
  done
  echo ""
  echo "Copy .env.example to .env and fill in the values."
  exit 1
fi

echo ""
echo "✓ All required environment variables are set"
echo "✓ Environment check passed"
