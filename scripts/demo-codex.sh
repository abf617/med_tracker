#!/usr/bin/env bash
set -euo pipefail
echo "Codex Demo Walkthrough"
echo "1) Skills available under ./skills:"
find "$(dirname "$0")/../skills" -maxdepth 1 -mindepth 1 -type d -printf ' - %f\n'
echo "2) Agents metadata files:"
find "$(dirname "$0")/../skills" -type f -name openai.yaml -printf ' - %p\n'
echo "3) Recommended commands:"
echo " - bash scripts/bootstrap.sh"
echo " - bash scripts/lint.sh"
echo " - bash scripts/test.sh"
echo " - bash scripts/demo-codex.sh"
