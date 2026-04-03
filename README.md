# GSD — Get Shit Done

A Claude Code skill framework that brings structured project management, parallel agent workflows, and smart automation to any codebase.

## How to Add to a Project

```bash
# 1. Add this repo as a submodule
git submodule add https://github.com/digbycampbell/my-gsd-repo.git gsd
git submodule update --init --recursive

# 2. Run the install script
bash gsd/install.sh
```

That's it. The install script handles everything:
- Copies commands and agents to `.claude/`
- Copies hooks to `.claude/hooks/`
- Creates `.claude/package.json` for CommonJS support
- Creates `.claude/settings.json` with all GSD hooks (won't overwrite if one already exists)

The SessionStart hook in settings.json auto-updates the submodule and re-runs install on each new Claude Code session, so the framework stays current.

If you already have a `.claude/settings.json`, merge the GSD hooks from `gsd/.claude/settings.json` into yours manually.

## What's Inside

```
gsd/
  .claude/
    agents/              # 18 specialist Claude Code subagent definitions
    commands/gsd/        # 60+ slash command entry points (/gsd:*)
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
    settings.json        # Hook configuration template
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
