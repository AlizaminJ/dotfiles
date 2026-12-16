#!/bin/bash
# Install the pi coding agent globally. Release-age and script safeguards come from scripts/pnpm.sh.
set -euo pipefail

PACKAGE="@earendil-works/pi-coding-agent"

if ! command -v pnpm >/dev/null 2>&1; then
  echo "❌ pnpm is required. Run dotfiles homebrew first." >&2
  exit 1
fi

# pnpm refuses global installs when its bin dir is not on PATH.
if [[ -z "${PNPM_HOME:-}" ]]; then
  if [[ "$(uname -s)" == Darwin ]]; then
    PNPM_HOME="$HOME/Library/pnpm"
  else
    PNPM_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/pnpm"
  fi
fi
export PNPM_HOME
export PATH="$PNPM_HOME/bin:$PATH"

if pnpm list -g --depth=0 2>/dev/null | grep -qF "$PACKAGE"; then
  echo "✅ pi coding agent already installed."
  exit 0
fi

echo "📦 Installing $PACKAGE..."
pnpm add -g --ignore-scripts "$PACKAGE"
echo "✅ pi coding agent installed."
