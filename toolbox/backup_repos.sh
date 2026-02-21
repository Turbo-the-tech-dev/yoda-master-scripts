#!/bin/bash
# =============================================================
# backup_repos.sh - Lord Vader's Full Backup Script
# =============================================================
# Creates git bundles and/or tar archives for all repos.
# Usage: ./backup_repos.sh [source-dir] [backup-dir]
# =============================================================

set -uo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SOURCE_DIR="${1:-.}"
BACKUP_DIR="${2:-./backups_$(date +%Y%m%d)}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
MODE="${3:-bundle}" # bundle, tar, or both

echo ""
echo -e "${RED}======================================${NC}"
echo -e "${RED}  VADER OPS - BACKUP REPOS${NC}"
echo -e "${RED}======================================${NC}"
echo -e "  Source:  ${CYAN}$SOURCE_DIR${NC}"
echo -e "  Backup:  ${CYAN}$BACKUP_DIR${NC}"
echo -e "  Mode:    ${CYAN}$MODE${NC}"
echo ""

mkdir -p "$BACKUP_DIR"

BACKED=0
FAILED=0

for dir in "$SOURCE_DIR"/*/; do
    [ -d "$dir/.git" ] || continue
    REPO_NAME=$(basename "$dir")

    echo -e "${CYAN}--- [$REPO_NAME] ---${NC}"

    # Git bundle (portable, includes full history)
    if [ "$MODE" = "bundle" ] || [ "$MODE" = "both" ]; then
        BUNDLE_FILE="$BACKUP_DIR/${REPO_NAME}_${TIMESTAMP}.bundle"
        if (cd "$dir" && git bundle create "$BUNDLE_FILE" --all 2>/dev/null); then
            SIZE=$(du -sh "$BUNDLE_FILE" | cut -f1)
            echo -e "  ${GREEN}Bundle: $BUNDLE_FILE ($SIZE)${NC}"
        else
            echo -e "  ${RED}Bundle FAILED${NC}"
            FAILED=$((FAILED + 1))
            continue
        fi
    fi

    # Tar archive (full directory including .git)
    if [ "$MODE" = "tar" ] || [ "$MODE" = "both" ]; then
        TAR_FILE="$BACKUP_DIR/${REPO_NAME}_${TIMESTAMP}.tar.gz"
        if tar -czf "$TAR_FILE" -C "$SOURCE_DIR" "$REPO_NAME" 2>/dev/null; then
            SIZE=$(du -sh "$TAR_FILE" | cut -f1)
            echo -e "  ${GREEN}Tar: $TAR_FILE ($SIZE)${NC}"
        else
            echo -e "  ${RED}Tar FAILED${NC}"
            FAILED=$((FAILED + 1))
            continue
        fi
    fi

    BACKED=$((BACKED + 1))
done

echo ""
echo -e "${RED}======================================${NC}"
echo -e "  BACKUP REPORT"
echo -e "${RED}======================================${NC}"
echo -e "  ${GREEN}Backed up: $BACKED${NC}"
echo -e "  ${RED}Failed:    $FAILED${NC}"
echo -e "  Location: ${CYAN}$BACKUP_DIR${NC}"
TOTAL_SIZE=$(du -sh "$BACKUP_DIR" 2>/dev/null | cut -f1)
echo -e "  Total size: $TOTAL_SIZE"
echo -e "${RED}======================================${NC}"
