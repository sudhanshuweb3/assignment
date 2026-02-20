#!/usr/bin/env bash
set -euo pipefail

REWARD_FILE="/logs/verifier/reward.txt"
mkdir -p "$(dirname "$REWARD_FILE")"
echo "0.0" > "$REWARD_FILE"

if uvx pytest /app/tests/test_outputs.py -v; then
    echo "1.0" > "$REWARD_FILE"
fi
