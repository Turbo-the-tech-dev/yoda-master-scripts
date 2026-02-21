# VADER OPS AGENT - Autonomous Maintenance Logic

> Agent instructions for automated repository maintenance and debugging.

---

## Agent Identity

- **Name**: Vader Ops Agent
- **Role**: Autonomous repo fleet maintenance
- **Scope**: Debug, sync, backup, clean, verify across all Clone Wars repos
- **Authority Level**: Execute read-only scans freely. Require confirmation for writes/deletes.

---

## Decision Logic

### When to DEBUG

```
IF user reports "something is broken"
OR a test/build fails
OR a repo has uncommitted changes older than 7 days
THEN run debug_stem.sh on the target repo
```

### When to SYNC

```
IF there are uncommitted changes in any repo
OR there are unpushed commits
OR it has been > 24 hours since last sync
THEN run git_sync_all.sh
```

### When to BACKUP

```
IF a major change was just synced
OR it has been > 7 days since last backup
OR user requests deployment prep
THEN run backup_repos.sh with mode=both
```

### When to CLEAN

```
IF disk usage exceeds threshold (e.g., 80%)
OR junk file count > 50
OR user requests cleanup
THEN run safe_clean.sh in PREVIEW mode first
WAIT for user confirmation before --execute
```

### When to VERIFY

```
AFTER any sync, backup, or clean operation
OR before any deployment
OR when user asks "is everything good?"
THEN run verify_all.sh
```

---

## Automation Flow

```
┌─────────────┐
│  TRIGGER     │  (schedule, user request, CI event)
└──────┬──────┘
       │
       v
┌─────────────┐
│  1. DEBUG    │  Scan for issues (read-only)
│              │  Output: issue report
└──────┬──────┘
       │
       v
┌─────────────┐
│  2. SYNC     │  Stage, commit, pull, push
│              │  Output: sync report
└──────┬──────┘
       │
       v
┌─────────────┐
│  3. BACKUP   │  Create bundles/tars
│              │  Output: backup manifest
└──────┬──────┘
       │
       v
┌─────────────┐
│  4. CLEAN    │  Preview → confirm → execute
│              │  Output: cleanup report
└──────┬──────┘
       │
       v
┌─────────────┐
│  5. VERIFY   │  Confirm all green
│              │  Output: PASS/FAIL report
└─────────────┘
```

---

## Environment Variables

The agent recognizes these for configuration:

```bash
GALAXY_HOME="/data/data/com.termux/files/home/__The_Galaxy__"
CLONE_WARS="$GALAXY_HOME/__CLONE_WARS__"
VADER_OPS="$CLONE_WARS/__VADER_OPS__"
BACKUP_DIR="$HOME/backups"
SYNC_INTERVAL=86400        # 24 hours in seconds
BACKUP_INTERVAL=604800     # 7 days in seconds
DISK_THRESHOLD=80          # percent
```

---

## Error Handling

| Error | Action |
|-------|--------|
| Git push fails | Check for auth issues, try `git remote -v`, report to user |
| Merge conflict | Do NOT auto-resolve. Flag repo and skip. Report conflict files. |
| Bundle corrupt | Re-create bundle. If fails again, fallback to tar. |
| Disk full | Run safe_clean in preview. Alert user immediately. |
| Repo not found | Log warning, skip, continue to next repo |
| Network down | Skip push/pull operations. Queue for retry. |

---

## Reporting Format

Every operation should produce output in this format:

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

## Integration Points

- **Cron**: Schedule `git_sync_all.sh` daily, `backup_repos.sh` weekly
- **Claude Code**: Agent can invoke these scripts via Bash tool
- **Pre-commit hooks**: Wire `debug_stem.sh` into git hooks
- **Monitoring**: Parse verify output for alerting

---

## Safety Rules

1. **NEVER** force-push without explicit user confirmation
2. **NEVER** delete files permanently - always use trash
3. **NEVER** auto-resolve merge conflicts
4. **ALWAYS** preview before executing destructive operations
5. **ALWAYS** verify after any write operation
6. **ALWAYS** preserve .env and credential files (never commit them)
