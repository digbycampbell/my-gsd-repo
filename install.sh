#!/bin/bash
# GSD Install — run from the parent project root after: git submodule add <url> gsd
set -e

GSD_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$GSD_DIR")"

# Copy commands and agents to project's .claude directory
mkdir -p "$PROJECT_DIR/.claude/commands"
rm -rf "$PROJECT_DIR/.claude/commands/gsd"
rm -rf "$PROJECT_DIR/.claude/agents"
cp -r "$GSD_DIR/.claude/commands/gsd" "$PROJECT_DIR/.claude/commands/gsd"
cp -r "$GSD_DIR/.claude/agents" "$PROJECT_DIR/.claude/agents"

echo "GSD commands and agents installed."
echo ""
echo "Add this to your .claude/settings.json SessionStart hooks:"
echo '  {"type": "command", "command": "git submodule update --init --recursive && bash gsd/install.sh"}'
