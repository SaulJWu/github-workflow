# github-workflow

🐙 GitHub CLI workflow skill for [OpenClaw](https://github.com/openclaw/openclaw) AI agent teams.

Provides scripted tools for issue management, PR operations, quick commits, and a three-agent team sprint workflow.

## Features

- **Issue Ops**: List, create, close, assign, scan priorities, stats
- **PR Ops**: List, create, check CI, review changes, merge
- **Quick Commit**: One-command add + commit + push with issue linking
- **Three-Agent Workflow**: Viper PM (scanner) + Chief Engineer (reviewer) + Peter (developer)
- **Auto Auth**: Session-start gh CLI login recovery

## Scripts

| Script | Purpose |
|--------|---------|
| `scripts/setup-gh.sh` | Auto-restore gh CLI auth |
| `scripts/issue-ops.sh` | Issue CRUD + scan + stats |
| `scripts/pr-ops.sh` | PR list, create, review, merge |
| `scripts/quick-commit.sh` | Quick add + commit + push |

## Usage

```bash
# Setup
bash scripts/setup-gh.sh

# Issues
GH_REPO=owner/repo bash scripts/issue-ops.sh scan
GH_REPO=owner/repo bash scripts/issue-ops.sh create "Bug title" "Description" --label P1

# Quick commit with issue link
bash scripts/quick-commit.sh "Fix price display" --fixes 42
```

## Install as OpenClaw Skill

Copy the `github-workflow` folder to your OpenClaw workspace `skills/` directory.

## License

MIT
