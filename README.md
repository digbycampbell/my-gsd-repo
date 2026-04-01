# GSD — Get Shit Done

A Claude Code skill framework that brings structured project management, parallel agent workflows, and smart automation to any codebase.

## What This Repo Is

This is a **git submodule** designed to be mounted at `.claude/gsd/` inside any project that uses Claude Code. It provides:

- **Slash commands** (`/gsd:*`) — project planning, phase execution, codebase mapping, milestones, debugging, and more
- **Specialist agents** — parallel subagents for mapping, planning, research, verification, UI audits, etc.
- **Hooks** — context monitoring, prompt guards, update checks, and a status line
- **Workflow engine** — structured step-by-step workflows invoked by the commands
- **Binary tools** (`gsd-tools.cjs`) — state management, git integration, model profile resolution

## How to Add to a Project

```bash
git submodule add https://github.com/digbycampbell/my-gsd-repo.git .claude/gsd
git submodule update --init --recursive
```

After adding, create symlinks so Claude Code discovers the commands and agents:

```bash
# From your project root
ln -s gsd/commands/gsd .claude/commands/gsd
ln -s gsd/agents .claude/agents
```

Then merge the GSD hooks into your `.claude/settings.json` (use `settings.json` in this repo as reference — paths are already set for the `.claude/gsd/` mount point).

## Structure

```
agents/              # Specialist Claude Code subagent definitions
commands/gsd/        # Slash command entry points (/gsd:*)
get-shit-done/
  bin/               # gsd-tools.cjs — core binary (state, git, model profiles)
  workflows/         # Step-by-step workflow logic (loaded by commands)
  templates/         # Document templates (.planning/ structure)
  references/        # Reference docs loaded by agents/workflows
hooks/               # Claude Code hook scripts
  gsd-check-update.js     # SessionStart: checks for framework updates
  gsd-context-monitor.js  # PostToolUse: monitors context window usage
  gsd-prompt-guard.js     # PreToolUse: guards against unsafe write operations
  gsd-statusline.js       # StatusLine: shows GSD project state
settings.json        # Hook configuration template (copy into .claude/settings.json)
gsd-file-manifest.json   # Internal file manifest used by update checker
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

Current version: see `get-shit-done/VERSION`
