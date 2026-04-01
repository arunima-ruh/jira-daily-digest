#!/usr/bin/env bash
set -euo pipefail

echo "Installing dependencies for Jira Daily Digest..."

# Check for Python 3
if ! command -v python3 &> /dev/null; then
  echo "ERROR: python3 is not installed"
  exit 1
fi

# Install Python dependencies
pip3 install -r requirements.txt

echo "✓ Dependencies installed successfully"
