#!/usr/bin/env bash
set -euo pipefail

echo "Testing Jira Daily Digest workflow..."

# Load environment
if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

# Check environment
./check-environment.sh

# Set runtime variables
export PROJECT_ROOT=$(pwd)
export RUN_ID=$(uuidgen 2>/dev/null || echo "test-run-$(date +%s)")

echo ""
echo "Running workflow with RUN_ID: ${RUN_ID}"
echo ""

# Run workflow
openclaw workflow run workflows/main.yaml

echo ""
echo "✓ Workflow test complete"
