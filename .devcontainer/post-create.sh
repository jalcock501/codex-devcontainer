#!/usr/bin/env bash
set -euo pipefail

mkdir -p /home/vscode/.codex
mkdir -p /home/vscode/.cache

git config --global --add safe.directory /workspace

npm config set fund false || true
npm config set audit false || true

echo "Dev container post-create complete."
