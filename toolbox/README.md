# VADER OPS - Debug, Sync, Backup, Clean, Verify

> "I find your lack of backups disturbing." - Lord Vader

## Overview

This toolkit provides a complete workflow for maintaining, debugging, and safeguarding your repositories. Each script handles one phase of the pipeline and can be used independently or chained together.

---

## Workflow

```
[1] DEBUG  -->  [2] SYNC  -->  [3] BACKUP  -->  [4] CLEAN  -->  [5] VERIFY
```

### Phase 1: Debug (`debug_stem.sh`)

Diagnose issues in any project by inspecting git history, logs, configs, and dependencies.

```bash
# Debug current directory
./debug_stem.sh .

# Debug with a known-good commit for comparison
./debug_stem.sh /path/to/project abc1234
```

**What it checks:**
- Git status and recent commits
- Uncommitted changes
- Diff against a known-good commit
- Log files in the project
- Config files (.env, config.json, etc.)
- Dependency manifests (package.json, requirements.txt, etc.)
- Disk usage

---

### Phase 2: Sync (`git_sync_all.sh`)

Stage, commit, pull, and push ALL repos in a directory. Keeps the fleet synchronized.

```bash
# Sync all repos in Clone Wars
./git_sync_all.sh /path/to/__CLONE_WARS__

# Sync with a custom commit message
./git_sync_all.sh /path/to/repos "Maintenance sync before deploy"
```

**What it does:**
- Auto-detects default branch (main/master)
- Stages all changes and commits
- Pulls from remote (catches conflicts early)
- Pushes unpushed commits
- Reports success/skip/fail per repo

---

### Phase 3: Backup (`backup_repos.sh`)

Create portable git bundles and/or tar archives for all repos.

```bash
# Bundle all repos (default)
./backup_repos.sh /path/to/repos /path/to/backup

# Tar archive all repos
./backup_repos.sh /path/to/repos /path/to/backup tar

# Both bundle and tar
./backup_repos.sh /path/to/repos /path/to/backup both
```

**Backup types:**
- **Git bundle**: Portable, includes full history, can be cloned from
- **Tar archive**: Full directory snapshot including `.git`

---

### Phase 4: Clean (`safe_clean.sh`)

Identify and safely remove unnecessary files. **Preview-first** - never deletes without showing you what will happen.

```bash
# Preview what would be cleaned (DRY RUN)
./safe_clean.sh /path/to/repos

# Execute cleanup (moves to trash, not permanent delete)
./safe_clean.sh /path/to/repos --execute
```

**What it scans:**
- Untracked files in git repos
- Merged branches safe to delete
- Large files (>10MB)
- Common junk: `node_modules`, `__pycache__`, `.DS_Store`, `*.pyc`, `.cache`, `*.tmp`, `*.swp`

**Safety features:**
- Preview mode by default
- Moves to trash folder instead of deleting
- You manually confirm final deletion

---

### Phase 5: Verify (`verify_all.sh`)

Final checkpoint. Confirms everything is clean, pushed, and backed up.

```bash
# Verify repos only
./verify_all.sh /path/to/repos

# Verify repos + backup integrity
./verify_all.sh /path/to/repos /path/to/backups
```

**What it checks:**
- All working trees are clean
- All commits are pushed
- Bundle files pass `git bundle verify`
- Tar archives are readable
- Disk usage summary

---

## Full Pipeline Example

```bash
REPOS="/data/data/com.termux/files/home/__The_Galaxy__/__CLONE_WARS__"
BACKUPS="$HOME/backups"
OPS="$REPOS/__VADER_OPS__"

# 1. Debug any problem repo
$OPS/debug_stem.sh $REPOS/my-broken-project

# 2. Sync everything
$OPS/git_sync_all.sh $REPOS

# 3. Create backups
$OPS/backup_repos.sh $REPOS $BACKUPS both

# 4. Clean up (preview first!)
$OPS/safe_clean.sh $REPOS
$OPS/safe_clean.sh $REPOS --execute

# 5. Final verification
$OPS/verify_all.sh $REPOS $BACKUPS
```

---

## Quick Reference

| Script | Purpose | Safe? |
|--------|---------|-------|
| `debug_stem.sh` | Diagnose project issues | Read-only |
| `git_sync_all.sh` | Sync all repos to remote | Commits & pushes |
| `backup_repos.sh` | Create portable backups | Creates files only |
| `safe_clean.sh` | Remove junk files | Preview-first, uses trash |
| `verify_all.sh` | Confirm everything is good | Read-only |

---

## Future Applications

These scripts are designed to be composable. Use them as building blocks for:

- **CI/CD pipelines**: Run verify before deploy
- **Cron jobs**: Scheduled sync and backup
- **Pre-commit hooks**: Debug check before committing
- **Fleet management**: Manage 100+ repos from one command
- **Disaster recovery**: Bundle backups + verify = peace of mind
