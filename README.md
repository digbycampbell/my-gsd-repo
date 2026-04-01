# GSD — Get Shit Done

A Claude Code skill framework that brings structured project management, parallel agent workflows, and smart automation to any codebase.

## What This Repo Is

This is a **git submodule** designed to be mounted directly at `.claude/` in any project that uses Claude Code. Its root contains a `.claude/` folder — when the submodule is checked out at the right path, that `.claude/` folder becomes the project's `.claude/` directory, making all GSD commands, agents, and hooks immediately available.

## How to Add to a Project

```bash
# Remove any existing .claude/ tracked files first (e.g. settings.json)
git rm -r --cached .claude/

# Add this repo as a submodule AT the project root (so .claude/ lands correctly)
git submodule add https://github.com/digbycampbell/my-gsd-repo.git .

# Or if you want the submodule nested, mount it so .claude/ from this repo
# maps to .claude/ in your project — see notes below.
git submodule update --init --recursive
```

> **Note:** The submodule should be added such that this repo's root sits at your project root, making `.claude/` from this repo become `.claude/` in your project. All slash commands (`/gsd:*`), agents, and hooks will then be discovered automatically by Claude Code.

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
