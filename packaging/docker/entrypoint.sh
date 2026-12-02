#!/bin/bash
set -e
if ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code is not installed in this volume yet, installing it with the official installer..."
  curl -fsSL https://claude.ai/install.sh | bash
fi
if [ ! -s /root/.claude/.credentials.json ] && [ -z "$ANTHROPIC_API_KEY" ] && [ -z "$CLAUDE_CODE_OAUTH_TOKEN" ]; then
  echo "Not signed in yet: starting claude once, sign in and then quit it with /exit."
  claude
fi
exec noname "$@"
