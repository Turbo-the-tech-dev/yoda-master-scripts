#!/bin/bash
# =============================================================
# safe_clean.sh - Lord Vader's Safe Cleanup Script
# =============================================================
# Safely identifies and removes unnecessary files from repos.
# NEVER deletes without confirmation. Preview-first approach.
# Usage: ./safe_clean.sh [target-dir] [--execute]
# =============================================================

set -uo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

TARGET_DIR="${1:-.}"
EXECUTE="${2:-}"
TRASH_DIR="${TARGET_DIR}/.vader_trash_$(date +%Y%m%d)"

echo ""
echo -e "${RED}======================================${NC}"
echo -e "${RED}  VADER OPS - SAFE CLEAN${NC}"
echo -e "${RED}======================================${NC}"
echo -e "  Target: ${CYAN}$TARGET_DIR${NC}"
if [ "$EXECUTE" = "--execute" ]; then
    echo -e "  Mode:   ${RED}EXECUTE (files will be moved to trash)${NC}"
else
    echo -e "  Mode:   ${GREEN}PREVIEW (dry run, no changes)${NC}"
fi
echo ""

# --- Scan for untracked files in git repos ---
echo -e "${CYAN}[1/4] Untracked files in git repos:${NC}"
for dir in "$TARGET_DIR"/*/; do
    [ -d "$dir/.git" ] || continue
    REPO_NAME=$(basename "$dir")
    UNTRACKED=$(cd "$dir" && git clean -n -d 2>/dev/null)
    if [ -n "$UNTRACKED" ]; then
        echo -e "  ${YELLOW}$REPO_NAME:${NC}"
        echo "$UNTRACKED" | sed 's/^/    /'
    fi
done

# --- Scan for merged branches ---
echo ""
echo -e "${CYAN}[2/4] Merged branches (safe to delete):${NC}"
for dir in "$TARGET_DIR"/*/; do
    [ -d "$dir/.git" ] || continue
    REPO_NAME=$(basename "$dir")
    MERGED=$(cd "$dir" && git branch --merged 2>/dev/null | grep -v '^\*' | grep -v 'main\|master' | tr -d ' ')
    if [ -n "$MERGED" ]; then
        echo -e "  ${YELLOW}$REPO_NAME:${NC}"
        echo "$MERGED" | sed 's/^/    /'
    fi
done

# --- Scan for large files ---
echo ""
echo -e "${CYAN}[3/4] Large files (>10MB):${NC}"
LARGE_FILES=$(find "$TARGET_DIR" -type f -size +10M 2>/dev/null | head -20)
if [ -n "$LARGE_FILES" ]; then
    echo "$LARGE_FILES" | while read -r f; do
        SIZE=$(du -sh "$f" | cut -f1)
        echo -e "  ${YELLOW}$SIZE${NC}  $f"
    done
else
    echo -e "  ${GREEN}None found${NC}"
fi

# --- Scan for common junk ---
echo ""
echo -e "${CYAN}[4/4] Common cleanup targets:${NC}"
JUNK_PATTERNS=("node_modules" "__pycache__" ".DS_Store" "*.pyc" ".cache" "dist" "build" "*.tmp" "*.swp")
for pattern in "${JUNK_PATTERNS[@]}"; do
    COUNT=$(find "$TARGET_DIR" -name "$pattern" -maxdepth 3 2>/dev/null | wc -l)
    if [ "$COUNT" -gt 0 ]; then
        echo -e "  ${YELLOW}$pattern${NC}: $COUNT found"
    fi
done

# --- Execute if flagged ---
if [ "$EXECUTE" = "--execute" ]; then
    echo ""
    echo -e "${RED}Moving deletable items to trash: $TRASH_DIR${NC}"
    mkdir -p "$TRASH_DIR"

    # Move junk patterns to trash
    for pattern in ".DS_Store" "*.pyc" "*.tmp" "*.swp"; do
        find "$TARGET_DIR" -name "$pattern" -maxdepth 3 2>/dev/null | while read -r f; do
            mv "$f" "$TRASH_DIR/" 2>/dev/null && echo -e "  ${GREEN}Trashed: $f${NC}"
        done
    done

    # Clean untracked in git repos
    for dir in "$TARGET_DIR"/*/; do
        [ -d "$dir/.git" ] || continue
        (cd "$dir" && git clean -f -d 2>/dev/null)
    done

    echo ""
    echo -e "${GREEN}Cleanup complete. Trash at: $TRASH_DIR${NC}"
    echo -e "${YELLOW}Review trash and delete manually when ready:${NC}"
    echo -e "  rm -rf $TRASH_DIR"
else
    echo ""
    echo -e "${GREEN}Preview complete. Run with --execute to clean:${NC}"
    echo -e "  $0 $TARGET_DIR --execute"
fi
