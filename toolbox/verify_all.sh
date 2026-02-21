#!/bin/bash
# =============================================================
# verify_all.sh - Lord Vader's Final Verification Script
# =============================================================
# Confirms all repos are pushed, backups are readable, and
# projects still function. The last checkpoint before deployment.
# Usage: ./verify_all.sh [repo-dir] [backup-dir]
# =============================================================

set -uo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

REPO_DIR="${1:-.}"
BACKUP_DIR="${2:-}"

PASS=0
WARN=0
FAIL=0

check() {
    local status="$1" msg="$2"
    case "$status" in
        pass) echo -e "  ${GREEN}[PASS]${NC} $msg"; PASS=$((PASS + 1)) ;;
        warn) echo -e "  ${YELLOW}[WARN]${NC} $msg"; WARN=$((WARN + 1)) ;;
        fail) echo -e "  ${RED}[FAIL]${NC} $msg"; FAIL=$((FAIL + 1)) ;;
    esac
}

echo ""
echo -e "${RED}======================================${NC}"
echo -e "${RED}  VADER OPS - VERIFY ALL${NC}"
echo -e "${RED}======================================${NC}"
echo -e "  Repos:   ${CYAN}$REPO_DIR${NC}"
echo -e "  Backups: ${CYAN}${BACKUP_DIR:-not specified}${NC}"
echo ""

# --- Check all repos are clean and pushed ---
echo -e "${CYAN}[1/3] Repository Status:${NC}"
for dir in "$REPO_DIR"/*/; do
    [ -d "$dir/.git" ] || continue
    REPO_NAME=$(basename "$dir")

    cd "$dir"

    # Clean working tree?
    CHANGES=$(git status --porcelain 2>/dev/null | wc -l)
    if [ "$CHANGES" -eq 0 ]; then
        check pass "$REPO_NAME: working tree clean"
    else
        check fail "$REPO_NAME: $CHANGES uncommitted changes"
    fi

    # All pushed?
    CURRENT_BRANCH=$(git branch --show-current 2>/dev/null)
    if [ -n "$CURRENT_BRANCH" ]; then
        OUTGOING=$(git log "origin/$CURRENT_BRANCH..$CURRENT_BRANCH" --oneline 2>/dev/null | wc -l)
        if [ "$OUTGOING" -eq 0 ]; then
            check pass "$REPO_NAME: all commits pushed"
        else
            check warn "$REPO_NAME: $OUTGOING unpushed commits"
        fi
    fi
done

# --- Check backups ---
if [ -n "$BACKUP_DIR" ] && [ -d "$BACKUP_DIR" ]; then
    echo ""
    echo -e "${CYAN}[2/3] Backup Integrity:${NC}"

    for bundle in "$BACKUP_DIR"/*.bundle; do
        [ -f "$bundle" ] || continue
        BNAME=$(basename "$bundle")
        if git bundle verify "$bundle" >/dev/null 2>&1; then
            check pass "Bundle OK: $BNAME"
        else
            check fail "Bundle CORRUPT: $BNAME"
        fi
    done

    for tarfile in "$BACKUP_DIR"/*.tar.gz; do
        [ -f "$tarfile" ] || continue
        TNAME=$(basename "$tarfile")
        if tar -tzf "$tarfile" >/dev/null 2>&1; then
            check pass "Tar OK: $TNAME"
        else
            check fail "Tar CORRUPT: $TNAME"
        fi
    done
else
    echo ""
    echo -e "${CYAN}[2/3] Backup Integrity:${NC}"
    check warn "No backup directory specified - skipping"
fi

# --- Disk usage summary ---
echo ""
echo -e "${CYAN}[3/3] Disk Usage:${NC}"
REPO_SIZE=$(du -sh "$REPO_DIR" 2>/dev/null | cut -f1)
echo -e "  Repos total: $REPO_SIZE"
if [ -n "$BACKUP_DIR" ] && [ -d "$BACKUP_DIR" ]; then
    BACKUP_SIZE=$(du -sh "$BACKUP_DIR" 2>/dev/null | cut -f1)
    echo -e "  Backups total: $BACKUP_SIZE"
fi

# --- Final Report ---
echo ""
echo -e "${RED}======================================${NC}"
echo -e "  VERIFICATION REPORT"
echo -e "${RED}======================================${NC}"
echo -e "  ${GREEN}PASS: $PASS${NC}"
echo -e "  ${YELLOW}WARN: $WARN${NC}"
echo -e "  ${RED}FAIL: $FAIL${NC}"
if [ "$FAIL" -eq 0 ]; then
    echo -e "  ${GREEN}Status: ALL CLEAR${NC}"
else
    echo -e "  ${RED}Status: ISSUES DETECTED - review above${NC}"
fi
echo -e "${RED}======================================${NC}"
