#!/usr/bin/env bash
# Claude Code HUD — installer
# Installs the token/context statusline into the global Claude profile (~/.claude)

set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Claude Code HUD..."

# 1. Copy statusline script
cp "${SCRIPT_DIR}/statusline.py" "${CLAUDE_DIR}/statusline.py"
chmod +x "${CLAUDE_DIR}/statusline.py"
echo "  ✓ Copied statusline.py to ${CLAUDE_DIR}/"

# 2. Merge statusLine config into settings.json (preserves existing settings)
SETTINGS="${CLAUDE_DIR}/settings.json"

python3 - "${SETTINGS}" << 'PYEOF'
import json, sys, os

settings_path = sys.argv[1]

# Read existing settings (create empty if missing)
existing = {}
if os.path.exists(settings_path):
    try:
        with open(settings_path) as f:
            existing = json.load(f) or {}
    except (json.JSONDecodeError, ValueError):
        pass  # overwrite malformed file

# Inject statusLine config
existing['statusLine'] = {
    'type': 'command',
    'command': 'python3 ~/.claude/statusline.py'
}

# Write atomically
tmp = settings_path + '.tmp'
with open(tmp, 'w') as f:
    json.dump(existing, f, indent=2)
    f.write('\n')
os.replace(tmp, settings_path)
PYEOF

echo "  ✓ Updated ${SETTINGS}"
echo ""
echo "Done. Restart Claude Code to activate the HUD."
