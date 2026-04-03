#!/bin/bash
# GSD Install — run from the parent project root after: git submodule add <url> gsd
# This script sets up everything needed for the GSD framework:
#   - Copies commands and agents to .claude/
#   - Copies hooks to .claude/hooks/
#   - Creates .claude/package.json for CommonJS support
#   - Creates .claude/settings.json with all GSD hooks (if not already present)
set -e

GSD_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$GSD_DIR")"
CLAUDE_DIR="$PROJECT_DIR/.claude"

# Copy commands and agents to project's .claude directory
mkdir -p "$CLAUDE_DIR/commands"
rm -rf "$CLAUDE_DIR/commands/gsd"
rm -rf "$CLAUDE_DIR/agents"
cp -r "$GSD_DIR/.claude/commands/gsd" "$CLAUDE_DIR/commands/gsd"
cp -r "$GSD_DIR/.claude/agents" "$CLAUDE_DIR/agents"

# Copy hooks to project's .claude/hooks directory
mkdir -p "$CLAUDE_DIR/hooks"
cp "$GSD_DIR/.claude/hooks/"*.js "$CLAUDE_DIR/hooks/"

# Ensure package.json exists for CommonJS support
if [ ! -f "$CLAUDE_DIR/package.json" ]; then
  echo '{"type":"commonjs"}' > "$CLAUDE_DIR/package.json"
fi

# Create settings.json if it doesn't already exist
if [ ! -f "$CLAUDE_DIR/settings.json" ]; then
  cat > "$CLAUDE_DIR/settings.json" << 'SETTINGS'
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "git submodule update --init --recursive && bash gsd/install.sh"
          },
          {
            "type": "command",
            "command": "node .claude/hooks/gsd-check-update.js"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Bash|Edit|Write|MultiEdit|Agent|Task",
        "hooks": [
          {
            "type": "command",
            "command": "node .claude/hooks/gsd-context-monitor.js",
            "timeout": 10
          }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "node .claude/hooks/gsd-prompt-guard.js",
            "timeout": 5
          }
        ]
      }
    ]
  },
  "statusLine": {
    "type": "command",
    "command": "node .claude/hooks/gsd-statusline.js"
  }
}
SETTINGS
  echo "Created .claude/settings.json with GSD hooks."
else
  echo ".claude/settings.json already exists — skipping (merge GSD hooks manually if needed)."
fi

echo ""
echo "GSD framework installed successfully!"
echo "  - Commands:  .claude/commands/gsd/"
echo "  - Agents:    .claude/agents/"
echo "  - Hooks:     .claude/hooks/"
echo "  - Settings:  .claude/settings.json"
