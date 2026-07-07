#!/bin/bash
# T3MP3ST — Claude Code on the web SessionStart hook.
# Installs Node dependencies so tests, linters, and typecheck work out of the box.
set -euo pipefail

# Only run in the remote (Claude Code on the web) environment.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# Idempotent: `npm install` reconciles node_modules against package-lock.json
# and is a no-op when everything is already present. Preferred over `npm ci`
# so the cached container state is reused across sessions.
npm install --no-audit --no-fund
