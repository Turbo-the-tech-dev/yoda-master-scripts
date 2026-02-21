#!/bin/bash
# =============================================================
# yoda_master.sh - Master Yoda's Command Center
# =============================================================
# "Do or do not. There is no try."
# Central orchestrator that calls toolbox scripts in sequence.
# Usage: ./yoda_master.sh [command] [args...]
# =============================================================

set -uo pipefail

YODA_HOME="$(cd "$(dirname "$0")" && pwd)"
TOOLBOX="$YODA_HOME/toolbox"
GALAXY_HOME="$(dirname "$YODA_HOME")"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

yoda_say() {
    echo ""
    echo -e "${GREEN}  ╔══════════════════════════════════╗${NC}"
    echo -e "${GREEN}  ║  ${YELLOW}$1${GREEN}  ║${NC}"
    echo -e "${GREEN}  ╚══════════════════════════════════╝${NC}"
    echo ""
}

show_help() {
    yoda_say "MASTER YODA'S COMMAND CENTER"
    echo "  Commands, these are:"
    echo ""
    echo "    debug   [path] [good-commit]  - Diagnose a project"
    echo "    sync    [path] [message]      - Sync all repos"
    echo "    backup  [src] [dest] [mode]   - Backup repos"
    echo "    clean   [path] [--execute]    - Safe cleanup"
    echo "    verify  [repos] [backups]     - Verify everything"
    echo "    full    [path]                - Run full pipeline"
    echo "    help                          - Show this message"
    echo ""
    echo "  The toolbox, located at: $TOOLBOX"
    echo ""
}

case "${1:-help}" in
    debug)
        yoda_say "Hmm, broken something is..."
        "$TOOLBOX/debug_stem.sh" "${@:2}"
        ;;
    sync)
        yoda_say "Synchronize the fleet, we must"
        "$TOOLBOX/git_sync_all.sh" "${@:2}"
        ;;
    backup)
        yoda_say "Safe, your data must be kept"
        "$TOOLBOX/backup_repos.sh" "${@:2}"
        ;;
    clean)
        yoda_say "Clutter leads to suffering"
        "$TOOLBOX/safe_clean.sh" "${@:2}"
        ;;
    verify)
        yoda_say "Trust, but verify you must"
        "$TOOLBOX/verify_all.sh" "${@:2}"
        ;;
    full)
        TARGET="${2:-$GALAXY_HOME/__CLONE_WARS__}"
        BACKUP_DIR="${3:-$HOME/backups_$(date +%Y%m%d)}"
        yoda_say "Full pipeline, running I am"
        echo "Target: $TARGET"
        echo "Backups: $BACKUP_DIR"
        echo ""
        "$TOOLBOX/git_sync_all.sh" "$TARGET"
        "$TOOLBOX/backup_repos.sh" "$TARGET" "$BACKUP_DIR" both
        "$TOOLBOX/safe_clean.sh" "$TARGET"
        "$TOOLBOX/verify_all.sh" "$TARGET" "$BACKUP_DIR"
        yoda_say "Complete, the pipeline is"
        ;;
    help|*)
        show_help
        ;;
esac
