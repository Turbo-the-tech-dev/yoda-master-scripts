# Yoda Master Scripts - Project Overview

## Project Overview

**Yoda Master Scripts** is a comprehensive bash-based repository management toolkit designed for maintaining, debugging, and safeguarding multiple Git repositories. The project follows a Star Wars-themed design philosophy with "Vader Ops" branding throughout.

### Purpose

This toolkit provides a complete DevOps workflow for managing repository fleets (100+ repos), with a focus on:
- **Debugging**: Diagnose issues across projects
- **Synchronization**: Keep all repos in sync with remotes
- **Backup**: Create portable git bundles and tar archives
- **Cleanup**: Safely remove junk files with preview-first approach
- **Verification**: Final checkpoint before deployment

### Architecture

```
.yoda-master-scripts/
├── yoda_master.sh          # Main orchestrator (entry point)
└── toolbox/
    ├── debug_stem.sh       # Phase 1: Diagnose issues
    ├── git_sync_all.sh     # Phase 2: Sync all repos
    ├── backup_repos.sh     # Phase 3: Create backups
    ├── safe_clean.sh       # Phase 4: Safe cleanup
    └── verify_all.sh       # Phase 5: Final verification
```

### Pipeline Workflow

```
[1] DEBUG  →  [2] SYNC  →  [3] BACKUP  →  [4] CLEAN  →  [5] VERIFY
```

---

## Building and Running

### Prerequisites

- Bash 4.0+
- Git
- Standard Unix utilities: `find`, `du`, `tar`, `stat`

### Usage

#### Main Entry Point

```bash
# Show help
./yoda_master.sh help

# Debug a project
./yoda_master.sh debug /path/to/project [good-commit]

# Sync all repos
./yoda_master.sh sync /path/to/repos [commit-message]

# Backup repos
./yoda_master.sh backup /path/to/repos /path/to/backups [bundle|tar|both]

# Clean (preview mode)
./yoda_master.sh clean /path/to/repos
./yoda_master.sh clean /path/to/repos --execute

# Verify everything
./yoda_master.sh verify /path/to/repos [/path/to/backups]

# Run full pipeline
./yoda_master.sh full /path/to/repos /path/to/backups
```

#### Individual Scripts

Each script in `toolbox/` can be run independently:

```bash
./toolbox/debug_stem.sh /path/to/project [good-commit]
./toolbox/git_sync_all.sh /path/to/repos [message]
./toolbox/backup_repos.sh /path/to/repos /path/to/backups [bundle|tar|both]
./toolbox/safe_clean.sh /path/to/repos [--execute]
./toolbox/verify_all.sh /path/to/repos [/path/to/backups]
```

### Full Pipeline Example

```bash
REPOS="/path/to/__CLONE_WARS__"
BACKUPS="$HOME/backups"

# 1. Debug any problem repo
./toolbox/debug_stem.sh $REPOS/my-broken-project

# 2. Sync everything
./toolbox/git_sync_all.sh $REPOS

# 3. Create backups
./toolbox/backup_repos.sh $REPOS $BACKUPS both

# 4. Clean up (preview first!)
./toolbox/safe_clean.sh $REPOS
./toolbox/safe_clean.sh $REPOS --execute

# 5. Final verification
./toolbox/verify_all.sh $REPOS $BACKUPS
```

---

## Development Conventions

### Script Structure

All scripts follow a consistent pattern:
1. **Shebang**: `#!/bin/bash`
2. **Safety**: `set -uo pipefail` for strict error handling
3. **Color codes**: RED, GREEN, YELLOW, CYAN, NC for terminal output
4. **Header block**: Usage documentation at top of each file
5. **Structured output**: Banners with `===` separators and status reports

### Safety Rules

1. **NEVER** force-push without explicit user confirmation
2. **NEVER** delete files permanently - always use trash
3. **NEVER** auto-resolve merge conflicts
4. **ALWAYS** preview before executing destructive operations
5. **ALWAYS** verify after any write operation
6. **ALWAYS** preserve `.env` and credential files

### Error Handling

| Error | Action |
|-------|--------|
| Git push fails | Check auth, report to user |
| Merge conflict | Skip repo, flag for manual review |
| Bundle corrupt | Re-create or fallback to tar |
| Disk full | Run safe_clean in preview, alert user |
| Repo not found | Log warning, skip, continue |
| Network down | Skip push/pull, queue for retry |

### Reporting Format

Every operation produces output in this format:

```
========================================
  VADER OPS - [OPERATION NAME]
========================================
  Target:  /path/to/target
  Date:    YYYY-MM-DD HH:MM:SS
  Status:  [PASS / WARN / FAIL]
  Details:
    - item 1
    - item 2
========================================
```

---

## Key Files

| File | Description |
|------|-------------|
| `yoda_master.sh` | Main orchestrator with command routing |
| `toolbox/debug_stem.sh` | Diagnoses project issues (git status, logs, configs, dependencies) |
| `toolbox/git_sync_all.sh` | Syncs all repos: stage, commit, pull, push |
| `toolbox/backup_repos.sh` | Creates git bundles and/or tar archives |
| `toolbox/safe_clean.sh` | Preview-first cleanup with trash support |
| `toolbox/verify_all.sh` | Final verification of repos and backups |
| `toolbox/AGENT.md` | Autonomous agent decision logic and automation flow |
| `toolbox/README.md` | Detailed documentation for each phase |
| `NEXT_SHIFT_PROMPTS.md` | 10 development prompts for future enhancements |
| `WHITE_TEAM_VS_RED_TEAM.md` | Team documentation (security/testing) |

---

## Environment Variables

```bash
GALAXY_HOME="/path/to/__The_Galaxy__"
CLONE_WARS="$GALAXY_HOME/__CLONE_WARS__"
VADER_OPS="$CLONE_WARS/__VADER_OPS__"
BACKUP_DIR="$HOME/backups"
SYNC_INTERVAL=86400        # 24 hours in seconds
BACKUP_INTERVAL=604800     # 7 days in seconds
DISK_THRESHOLD=80          # percent
```

---

## Integration Points

- **Cron**: Schedule `git_sync_all.sh` daily, `backup_repos.sh` weekly
- **CI/CD**: Run `verify_all.sh` before deployment
- **Pre-commit hooks**: Wire `debug_stem.sh` into git hooks
- **Monitoring**: Parse verify output for alerting
- **Termux**: Native notification support for mobile workflows

---

## Future Development

See `NEXT_SHIFT_PROMPTS.md` for 10 planned enhancements including:
- Cron job scheduler with log rotation
- Interactive TUI menu system
- Repo health dashboard
- Notification system (Termux/webhooks)
- Selective sync with `.yoda-ignore`
- Diff report generator
- Dependency auditor
- Template generator
- Remote fleet sync (SSH)
- Self-update mechanism
