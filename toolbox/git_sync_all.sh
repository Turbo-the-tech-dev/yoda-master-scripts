#!/bin/bash
# =============================================================
# git_sync_all.sh - Lord Vader's Git Synchronization Script
# =============================================================
# Loops through all git repos in a directory, stages, commits,
# pulls, and pushes. Ensures the fleet is in order.
# Usage: ./git_sync_all.sh [parent-directory] [commit-message]
# =============================================================

set -uo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

PARENT_DIR="${1:-.}"
COMMIT_MSG="${2:-Auto-sync $(date '+%Y-%m-%d %H:%M:%S')}"

SYNCED=0
FAILED=0
SKIPPED=0
TOTAL=0

echo ""
echo -e "${RED}======================================${NC}"
echo -e "${RED}  VADER OPS - GIT SYNC ALL${NC}"
echo -e "${RED}======================================${NC}"
echo -e "  Scanning: ${CYAN}$PARENT_DIR${NC}"
echo -e "  Message:  ${CYAN}$COMMIT_MSG${NC}"
echo ""

sync_repo() {
    local repo_dir="$1"
    local repo_name
    repo_name=$(basename "$repo_dir")

    echo -e "${CYAN}--- [$repo_name] ---${NC}"

    cd "$repo_dir" || return 1

    # Detect default branch
    DEFAULT_BRANCH=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@')
    if [ -z "$DEFAULT_BRANCH" ]; then
        DEFAULT_BRANCH=$(git branch -r 2>/dev/null | grep -E 'origin/(main|master)' | head -1 | sed 's@.*origin/@@' | tr -d ' ')
    fi
    DEFAULT_BRANCH="${DEFAULT_BRANCH:-main}"

    CURRENT_BRANCH=$(git branch --show-current 2>/dev/null)
    if [ -z "$CURRENT_BRANCH" ]; then
        echo -e "  ${YELLOW}SKIP: detached HEAD${NC}"
        return 2
    fi

    # Check for changes
    CHANGES=$(git status --porcelain 2>/dev/null | wc -l)
    if [ "$CHANGES" -gt 0 ]; then
        echo -e "  Staging $CHANGES file(s)..."
        git add -A
        git commit -m "$COMMIT_MSG" --quiet 2>/dev/null
        if [ $? -eq 0 ]; then
            echo -e "  ${GREEN}Committed${NC}"
        fi
    else
        echo -e "  No local changes"
    fi

    # Pull
    echo -e "  Pulling from origin/$CURRENT_BRANCH..."
    if git pull origin "$CURRENT_BRANCH" --quiet 2>/dev/null; then
        echo -e "  ${GREEN}Pull OK${NC}"
    else
        echo -e "  ${YELLOW}Pull failed or no remote${NC}"
    fi

    # Push
    OUTGOING=$(git log "origin/$CURRENT_BRANCH..$CURRENT_BRANCH" --oneline 2>/dev/null | wc -l)
    if [ "$OUTGOING" -gt 0 ]; then
        echo -e "  Pushing $OUTGOING commit(s)..."
        if git push origin "$CURRENT_BRANCH" --quiet 2>/dev/null; then
            echo -e "  ${GREEN}Push OK${NC}"
        else
            echo -e "  ${RED}Push FAILED${NC}"
            return 1
        fi
    else
        echo -e "  Nothing to push"
    fi

    echo -e "  ${GREEN}SYNCED${NC}"
    return 0
}

# Find and process all git repos
for dir in "$PARENT_DIR"/*/; do
    [ -d "$dir/.git" ] || continue
    TOTAL=$((TOTAL + 1))

    if sync_repo "$(cd "$dir" && pwd)"; then
        SYNCED=$((SYNCED + 1))
    else
        case $? in
            2) SKIPPED=$((SKIPPED + 1)) ;;
            *) FAILED=$((FAILED + 1)) ;;
        esac
    fi
    echo ""
done

echo -e "${RED}======================================${NC}"
echo -e "  SYNC REPORT"
echo -e "${RED}======================================${NC}"
echo -e "  Total repos:  $TOTAL"
echo -e "  ${GREEN}Synced:     $SYNCED${NC}"
echo -e "  ${YELLOW}Skipped:    $SKIPPED${NC}"
echo -e "  ${RED}Failed:     $FAILED${NC}"
echo -e "${RED}======================================${NC}"
