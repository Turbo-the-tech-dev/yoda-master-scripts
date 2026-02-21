#!/bin/bash
# =============================================================
# debug_stem.sh - Lord Vader's Project Debugging Script
# =============================================================
# Diagnose issues in any project/repo by checking recent changes,
# comparing states, and inspecting logs.
# Usage: ./debug_stem.sh /path/to/project [good-commit]
# =============================================================

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

PROJECT_DIR="${1:-.}"
GOOD_COMMIT="${2:-}"

log()  { echo -e "${CYAN}[DEBUG]${NC} $*"; }
warn() { echo -e "${YELLOW}[WARN]${NC} $*"; }
err()  { echo -e "${RED}[ERROR]${NC} $*"; }
ok()   { echo -e "${GREEN}[OK]${NC} $*"; }

if [ ! -d "$PROJECT_DIR" ]; then
    err "Directory not found: $PROJECT_DIR"
    exit 1
fi

cd "$PROJECT_DIR"
echo ""
echo -e "${RED}======================================${NC}"
echo -e "${RED}  VADER OPS - PROJECT DEBUGGER${NC}"
echo -e "${RED}======================================${NC}"
echo -e "  Target: ${CYAN}$(pwd)${NC}"
echo -e "  Date:   $(date)"
echo ""

# --- Step 1: Check if it's a git repo ---
if [ -d .git ]; then
    ok "Git repository detected"
    echo ""

    # Current branch and status
    log "Branch: $(git branch --show-current 2>/dev/null || echo 'detached HEAD')"
    log "Last 5 commits:"
    git log --oneline -5 2>/dev/null | sed 's/^/    /'
    echo ""

    # Check for uncommitted changes
    CHANGES=$(git status --porcelain 2>/dev/null | wc -l)
    if [ "$CHANGES" -gt 0 ]; then
        warn "Uncommitted changes detected ($CHANGES files)"
        git status --short | head -20 | sed 's/^/    /'
    else
        ok "Working tree is clean"
    fi
    echo ""

    # Diff against known-good commit
    if [ -n "$GOOD_COMMIT" ]; then
        log "Diff against known-good commit: $GOOD_COMMIT"
        DIFF_STAT=$(git diff --stat "$GOOD_COMMIT" 2>/dev/null)
        if [ -n "$DIFF_STAT" ]; then
            echo "$DIFF_STAT" | sed 's/^/    /'
        else
            ok "No differences from $GOOD_COMMIT"
        fi
        echo ""
        log "To bisect, run:"
        echo "    git bisect start"
        echo "    git bisect bad HEAD"
        echo "    git bisect good $GOOD_COMMIT"
    fi
else
    warn "Not a git repository - skipping version control checks"
fi

# --- Step 2: Check for common log files ---
echo ""
log "Scanning for log files..."
LOG_COUNT=0
for pattern in "*.log" "logs/*.log" "log/*.log" "*.err" "crash*" "debug*"; do
    FOUND=$(find . -maxdepth 3 -name "$pattern" -type f 2>/dev/null | head -5)
    if [ -n "$FOUND" ]; then
        echo "$FOUND" | while read -r f; do
            echo -e "    ${YELLOW}$f${NC} ($(wc -l < "$f") lines, last modified: $(stat -c %y "$f" 2>/dev/null || stat -f %Sm "$f" 2>/dev/null))"
            LOG_COUNT=$((LOG_COUNT + 1))
        done
    fi
done
if [ "$LOG_COUNT" -eq 0 ]; then
    log "No log files found in top 3 levels"
fi

# --- Step 3: Check for common config issues ---
echo ""
log "Checking for common config files..."
for cfg in ".env" ".env.local" "config.json" "config.yaml" "config.yml" "settings.json"; do
    if [ -f "$cfg" ]; then
        ok "Found: $cfg ($(wc -l < "$cfg") lines)"
    fi
done

# --- Step 4: Check for dependency files ---
echo ""
log "Checking dependency manifests..."
for dep in "package.json" "requirements.txt" "Pipfile" "Cargo.toml" "go.mod" "Gemfile" "build.gradle"; do
    if [ -f "$dep" ]; then
        ok "Found: $dep"
    fi
done

# --- Step 5: Disk usage ---
echo ""
log "Project disk usage:"
du -sh . 2>/dev/null | sed 's/^/    /'

echo ""
echo -e "${GREEN}Debug scan complete.${NC}"
echo -e "Next steps: Review flagged items above and isolate the issue."
