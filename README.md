# GSD — Get Shit Done

A Claude Code skill framework that brings structured project management, parallel agent workflows, and smart automation to any codebase.

## What This Repo Is

This is a **git submodule** designed to be mounted directly at `.claude/` in any project that uses Claude Code. Its root contains a `.claude/` folder — when the submodule is checked out at the right path, that `.claude/` folder becomes the project's `.claude/` directory, making all GSD commands, agents, and hooks immediately available.

## How to Add to a Project

```bash
# 1. Add this repo as a submodule at gsd/ in your project root
git submodule add https://github.com/digbycampbell/my-gsd-repo.git gsd
git submodule update --init --recursive

# 2. Create symlinks so Claude Code discovers commands and agents
mkdir -p .claude/commands
ln -s ../gsd/.claude/agents .claude/agents
ln -s ../../gsd/.claude/commands/gsd .claude/commands/gsd
```

Then merge the GSD hooks from `gsd/.claude/settings.json` into your project's `.claude/settings.json`, updating paths to use `gsd/.claude/hooks/` — for example:

```json
{
  "hooks": {
    "PostToolUse": [{ "matcher": "Bash|Edit|Write|MultiEdit|Agent|Task", "hooks": [{ "type": "command", "command": "node gsd/.claude/hooks/gsd-context-monitor.js", "timeout": 10 }] }],
    "PreToolUse": [{ "matcher": "Write|Edit", "hooks": [{ "type": "command", "command": "node gsd/.claude/hooks/gsd-prompt-guard.js", "timeout": 5 }] }]
  },
  "statusLine": { "type": "command", "command": "node gsd/.claude/hooks/gsd-statusline.js" }
}
```

Your existing `.claude/settings.json` and any other `.claude/` files are left untouched — GSD is added alongside them, not in place of them.

## What's Inside `.claude/`

```
.claude/
  agents/              # Specialist Claude Code subagent definitions
  commands/gsd/        # Slash command entry points (/gsd:*)
  get-shit-done/
    bin/               # gsd-tools.cjs — core binary (state, git, model profiles)
    workflows/         # Step-by-step workflow logic (loaded by commands)
    templates/         # Document templates (.planning/ structure)
    references/        # Reference docs loaded by agents/workflows
  hooks/
    gsd-check-update.js     # SessionStart: checks for framework updates
    gsd-context-monitor.js  # PostToolUse: monitors context window usage
    gsd-prompt-guard.js     # PreToolUse: guards against unsafe write operations
    gsd-statusline.js       # StatusLine: shows GSD project state
  settings.json        # Hook configuration (merged into project .claude/settings.json)
  package.json
  gsd-file-manifest.json
```

## Key Commands

| Command | Description |
|---|---|
| `/gsd:map-codebase` | Analyze existing codebase → produces `.planning/codebase/` docs |
| `/gsd:new-project` | Initialize GSD project planning structure |
| `/gsd:plan-phase` | Plan the next development phase |
| `/gsd:execute-phase` | Execute a planned phase with parallel agents |
| `/gsd:next` | Jump to the next pending task |
| `/gsd:health` | Check project health and planning state |
| `/gsd:help` | Full command reference |

## Version

Current version: see `.claude/get-shit-done/VERSION`
