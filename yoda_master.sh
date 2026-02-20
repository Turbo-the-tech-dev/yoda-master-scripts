#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# YODA_MASTER.SH - The Wise Script Directory
# ═══════════════════════════════════════════════════════════════════════════════
# "Much to learn, you still have. But this script, a good start it is."
#
# An interactive master script that catalogs and displays all scripts
# in the __files__ directory with their descriptions.
# ═══════════════════════════════════════════════════════════════════════════════

set -euo pipefail

# ───────────────────────────────────────────────────────────────────────────────
# Color Codes - The Force Colors
# ───────────────────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m'  # No Color

# ───────────────────────────────────────────────────────────────────────────────
# Configuration
# ───────────────────────────────────────────────────────────────────────────────
SCRIPTS_DIR="$HOME/__The_Galaxy__/__files__"
MAX_DISPLAY=50  # Maximum scripts to display in one page

# ───────────────────────────────────────────────────────────────────────────────
# Yoda Quotes Array - Wisdom for the journey
# ───────────────────────────────────────────────────────────────────────────────
YODA_QUOTES=(
    "Do or do not. There is no try."
    "Size matters not. Look at me. Judge me by my size, do you?"
    "The Force is strong with this one."
    "Patience you must have, my young Padawan."
    "In a dark place we find ourselves, and a little more knowledge lights our way."
    "Much to learn, you still have."
    "Train yourself to let go of everything you fear to lose."
    "The greatest teacher, failure is."
    "When you look at the dark side, careful you must be. For the dark side looks back."
    "Adventure. Heh. Excitement. Heh. A Jedi craves not these things."
)

# ───────────────────────────────────────────────────────────────────────────────
# Helper Functions
# ───────────────────────────────────────────────────────────────────────────────

# Display random Yoda wisdom
show_yoda_wisdom() {
    local quote="${YODA_QUOTES[$RANDOM % ${#YODA_QUOTES[@]}]}"
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}${BOLD}  🧙 YODA'S WISDOM:${NC}"
    echo -e "${WHITE}  \"$quote\"${NC}"
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

# Display the majestic header
show_header() {
    clear
    echo -e "${GREEN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════════════════════════╗"
    echo "║                                                                              ║"
    echo "║    ██╗   ██╗ █████╗ ██╗     ██╗██████╗  █████╗ ███████╗                      ║"
    echo "║    ╚██╗ ██╔╝██╔══██╗██║     ██║██╔══██╗██╔══██╗██╔════╝                      ║"
    echo "║     ╚████╔╝ ███████║██║     ██║██║  ██║███████║███████╗                      ║"
    echo "║      ╚██╔╝  ██╔══██║██║     ██║██║  ██║██╔══██║╚════██║                      ║"
    echo "║       ██║   ██║  ██║███████╗██║██████╔╝██║  ██║███████║                      ║"
    echo "║       ╚═╝   ╚═╝  ╚═╝╚══════╝╚═╝╚═════╝ ╚═╝  ╚═╝╚══════╝                      ║"
    echo "║                                                                              ║"
    echo "║              ${WHITE}The Master Script Directory${GREEN}                           ║"
    echo "║                                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    show_yoda_wisdom
}

# Extract description from script file
extract_description() {
    local file="$1"
    local desc=""
    
    # Try to get the first comment line after shebang
    desc=$(grep -m1 "^# " "$file" 2>/dev/null | sed 's/^# //' | head -c 80)
    
    # If no description found, use filename
    if [[ -z "$desc" ]]; then
        desc="No description available"
    fi
    
    echo "$desc"
}

# Get script category based on path/name
get_category() {
    local file="$1"
    local path="$file"
    
    if [[ "$path" == *"bin"* ]]; then
        echo "🔧 BIN"
    elif [[ "$path" == *".qwen"* ]]; then
        echo "🤖 QWEN"
    elif [[ "$path" == *"DEATHSTAR"* ]]; then
        echo "💀 DEATHSTAR"
    elif [[ "$path" == *"gemini"* ]]; then
        echo "💎 GEMINI"
    elif [[ "$path" == *"npm"* ]]; then
        echo "📦 NPM"
    elif [[ "$path" == *"react-native"* ]]; then
        echo "📱 REACT-NATIVE"
    else
        echo "📜 OTHER"
    fi
}

# Display script entry
display_script_entry() {
    local num="$1"
    local file="$2"
    local desc="$3"
    local category="$4"
    
    local basename=$(basename "$file")
    local relpath="${file#$SCRIPTS_DIR/}"
    
    echo -e "${WHITE}${BOLD}  [$num]${NC} ${CYAN}$basename${NC}"
    echo -e "      ${DIM}$relpath${NC}"
    echo -e "      ${YELLOW}$desc${NC}"
    echo -e "      ${DIM}$category${NC}"
    echo ""
}

# Paginated display of scripts
display_scripts_paginated() {
    local -n scripts_array=$1
    local total=${#scripts_array[@]}
    local start=0
    local page=0
    local pages=$(( (total + MAX_DISPLAY - 1) / MAX_DISPLAY ))
    
    while true; do
        clear
        show_header
        echo -e "${BOLD}${GREEN}📜 SCRIPT CATALOG${NC}"
        echo -e "${DIM}Total scripts: $total | Page $((page + 1)) of $pages${NC}"
        echo -e "${DIM}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo ""
        
        local end=$((start + MAX_DISPLAY))
        [[ $end -gt $total ]] && end=$total
        
        for ((i=start; i<end; i++)); do
            local file="${scripts_array[$i]}"
            local desc=$(extract_description "$file")
            local category=$(get_category "$file")
            display_script_entry $((i + 1)) "$file" "$desc" "$category"
        done
        
        echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "${WHITE}Navigation:${NC}"
        echo -e "  ${GREEN}[N]${NC} Next page  ${GREEN}[P]${NC} Previous page  ${GREEN}[G]${NC} Go to page  ${GREEN}[R]${NC} Refresh"
        echo -e "  ${GREEN}[F]${NC} Filter  ${GREEN}[S]${NC} Search  ${GREEN}[V]${NC} View script  ${GREEN}[Q]${NC} Quit"
        echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo ""
        
        read -p "Master Yoda says: " choice
        
        case "$choice" in
            [Nn])
                if [[ $page -lt $((pages - 1)) ]]; then
                    ((page++))
                    start=$((page * MAX_DISPLAY))
                fi
                ;;
            [Pp])
                if [[ $page -gt 0 ]]; then
                    ((page--))
                    start=$((page * MAX_DISPLAY))
                fi
                ;;
            [Gg])
                read -p "Enter page number (1-$pages): " page_num
                if [[ "$page_num" =~ ^[0-9]+$ ]] && [[ $page_num -ge 1 ]] && [[ $page_num -le $pages ]]; then
                    page=$((page_num - 1))
                    start=$((page * MAX_DISPLAY))
                fi
                ;;
            [Rr])
                page=0
                start=0
                ;;
            [Ff])
                filter_scripts
                return
                ;;
            [Ss])
                search_scripts
                return
                ;;
            [Vv])
                read -p "Enter script number to view: " script_num
                if [[ "$script_num" =~ ^[0-9]+$ ]] && [[ $script_num -ge 1 ]] && [[ $script_num -le $total ]]; then
                    view_script "${scripts_array[$((script_num - 1))]}"
                fi
                ;;
            [Qq])
                echo -e "${GREEN}May the Force be with you!${NC}"
                exit 0
                ;;
        esac
    done
}

# Filter scripts by category
filter_scripts() {
    clear
    show_header
    echo -e "${BOLD}${YELLOW}🔍 FILTER BY CATEGORY${NC}"
    echo ""
    echo "  1) 🔧 BIN - Binary/Utility scripts"
    echo "  2) 💀 DEATHSTAR - Death Star tools"
    echo "  3) 💎 GEMINI - Gemini CLI scripts"
    echo "  4) 🤖 QWEN - Qwen persona scripts"
    echo "  5) 📦 NPM - NPM package scripts"
    echo "  6) 📱 REACT-NATIVE - React Native scripts"
    echo "  7) 📜 OTHER - Other scripts"
    echo "  0) Back to main menu"
    echo ""
    
    read -p "Choose category: " cat_choice
    
    case "$cat_choice" in
        1) filter_by_pattern "bin" ;;
        2) filter_by_pattern "DEATHSTAR" ;;
        3) filter_by_pattern "gemini" ;;
        4) filter_by_pattern ".qwen" ;;
        5) filter_by_pattern "npm" ;;
        6) filter_by_pattern "react-native" ;;
        7) filter_by_pattern "" ;;  # Show all
        0) return ;;
        *) echo "Invalid choice"; sleep 1 ;;
    esac
}

# Filter by pattern and display results
filter_by_pattern() {
    local pattern="$1"
    local -a filtered=()
    
    while IFS= read -r file; do
        [[ -n "$file" ]] && filtered+=("$file")
    done < <(find "$SCRIPTS_DIR" -name "*.sh" -type f 2>/dev/null | grep -i "$pattern" | head -100)
    
    if [[ ${#filtered[@]} -eq 0 ]]; then
        echo -e "${RED}No scripts found matching this category.${NC}"
        sleep 2
        return
    fi
    
    display_scripts_paginated filtered
}

# Search scripts by content
search_scripts() {
    clear
    show_header
    echo -e "${BOLD}${YELLOW}🔍 SEARCH SCRIPTS${NC}"
    echo ""
    
    read -p "Enter search term: " search_term
    [[ -z "$search_term" ]] && return
    
    echo -e "${DIM}Searching...${NC}"
    echo ""
    
    local -a results=()
    while IFS= read -r line; do
        [[ -n "$line" ]] && results+=("$line")
    done < <(grep -rl "$search_term" "$SCRIPTS_DIR" --include="*.sh" 2>/dev/null | head -50)
    
    if [[ ${#results[@]} -eq 0 ]]; then
        echo -e "${RED}No scripts found containing '$search_term'${NC}"
        sleep 2
        return
    fi
    
    echo -e "${GREEN}Found ${#results[@]} script(s):${NC}"
    echo ""
    
    for i in "${!results[@]}"; do
        local file="${results[$i]}"
        local desc=$(extract_description "$file")
        echo -e "${WHITE}[$((i + 1))]${NC} ${CYAN}$(basename "$file")${NC}"
        echo -e "    ${YELLOW}$desc${NC}"
        echo ""
    done
    
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    read -p "Enter number to view script (or 0 to go back): " view_choice
    
    if [[ "$view_choice" =~ ^[0-9]+$ ]] && [[ $view_choice -gt 0 ]] && [[ $view_choice -le ${#results[@]} ]]; then
        view_script "${results[$((view_choice - 1))]}"
    fi
}

# View a single script
view_script() {
    local file="$1"
    
    clear
    show_header
    echo -e "${BOLD}${GREEN}📄 VIEWING SCRIPT${NC}"
    echo -e "${DIM}$file${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    # Show first 50 lines
    head -50 "$file" 2>/dev/null | cat -n
    
    echo ""
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${WHITE}Actions:${NC}"
    echo -e "  ${GREEN}[E]${NC} Execute  ${GREEN}[F]${NC} View full (less)  ${GREEN}[C]${NC} Copy path  ${GREEN}[B]${NC} Back"
    echo ""
    
    read -p "Choose action: " action
    
    case "$action" in
        [Ee])
            read -p "Execute this script? (y/n): " confirm
            if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                echo -e "${YELLOW}Executing...${NC}"
                bash "$file"
            fi
            ;;
        [Ff])
            less "$file"
            ;;
        [Cc])
            echo -e "${GREEN}Path copied to clipboard: $file${NC}"
            echo "$file" | termux-clipboard-set 2>/dev/null || echo "$file"
            sleep 1
            ;;
        [Bb])
            return
            ;;
    esac
}

# Quick stats display
show_stats() {
    clear
    show_header
    echo -e "${BOLD}${GREEN}📊 SCRIPT STATISTICS${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    local total=$(find "$SCRIPTS_DIR" -name "*.sh" -type f 2>/dev/null | wc -l)
    local bin_count=$(find "$SCRIPTS_DIR" -path "*/bin/*.sh" -type f 2>/dev/null | wc -l)
    local deathstar_count=$(find "$SCRIPTS_DIR" -path "*DEATHSTAR*.sh" -type f 2>/dev/null | wc -l)
    local qwen_count=$(find "$SCRIPTS_DIR" -path "*.qwen*.sh" -type f 2>/dev/null | wc -l)
    local npm_count=$(find "$SCRIPTS_DIR" -path "*npm*.sh" -type f 2>/dev/null | wc -l)
    
    echo -e "  ${WHITE}Total Scripts:${NC}        ${GREEN}$total${NC}"
    echo -e "  ${WHITE}BIN Scripts:${NC}         ${CYAN}$bin_count${NC}"
    echo -e "  ${WHITE}DEATHSTAR Scripts:${NC}   ${RED}$deathstar_count${NC}"
    echo -e "  ${WHITE}QWEN Scripts:${NC}        ${MAGENTA}$qwen_count${NC}"
    echo -e "  ${WHITE}NPM Scripts:${NC}         ${YELLOW}$npm_count${NC}"
    echo ""
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    read -p "Press Enter to continue..."
}

# ───────────────────────────────────────────────────────────────────────────────
# Main Menu
# ───────────────────────────────────────────────────────────────────────────────
main_menu() {
    while true; do
        clear
        show_header
        echo -e "${BOLD}${WHITE}MAIN MENU${NC}"
        echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo ""
        echo -e "  ${GREEN}[1]${NC} Browse All Scripts"
        echo -e "  ${GREEN}[2]${NC} Filter by Category"
        echo -e "  ${GREEN}[3]${NC} Search Scripts"
        echo -e "  ${GREEN}[4]${NC} View Statistics"
        echo -e "  ${GREEN}[5]${NC} Quick Launch (by name)"
        echo -e "  ${GREEN}[6]${NC} Recent Scripts"
        echo -e "  ${GREEN}[Q]${NC} Quit"
        echo ""
        echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo ""
        
        read -p "Choose your path, young Padawan: " choice
        
        case "$choice" in
            [1])
                # Load all scripts
                local -a all_scripts=()
                while IFS= read -r file; do
                    [[ -n "$file" ]] && all_scripts+=("$file")
                done < <(find "$SCRIPTS_DIR" -name "*.sh" -type f 2>/dev/null | sort)
                
                if [[ ${#all_scripts[@]} -eq 0 ]]; then
                    echo -e "${RED}No scripts found in $SCRIPTS_DIR${NC}"
                    sleep 2
                else
                    display_scripts_paginated all_scripts
                fi
                ;;
            [2])
                filter_scripts
                ;;
            [3])
                search_scripts
                ;;
            [4])
                show_stats
                ;;
            [5])
                read -p "Enter script name (partial match ok): " script_name
                local found=$(find "$SCRIPTS_DIR" -name "*$script_name*.sh" -type f 2>/dev/null | head -1)
                if [[ -n "$found" ]]; then
                    echo -e "${GREEN}Found: $found${NC}"
                    read -p "Execute? (y/n): " exec_choice
                    if [[ "$exec_choice" == "y" || "$exec_choice" == "Y" ]]; then
                        bash "$found"
                    fi
                else
                    echo -e "${RED}No script found matching '$script_name'${NC}"
                    sleep 1
                fi
                ;;
            [6])
                # Show recently modified scripts
                local -a recent=()
                while IFS= read -r file; do
                    [[ -n "$file" ]] && recent+=("$file")
                done < <(find "$SCRIPTS_DIR" -name "*.sh" -type f -printf '%T@ %p\n' 2>/dev/null | sort -rn | head -20 | cut -d' ' -f2-)
                
                if [[ ${#recent[@]} -gt 0 ]]; then
                    display_scripts_paginated recent
                else
                    echo -e "${RED}No recent scripts found${NC}"
                    sleep 1
                fi
                ;;
            [Qq])
                echo -e "${GREEN}${BOLD}May the Force be with you, always!${NC}"
                echo -e "${DIM}~ Yoda${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}Invalid choice, young Padawan.${NC}"
                sleep 1
                ;;
        esac
    done
}

# ───────────────────────────────────────────────────────────────────────────────
# Entry Point
# ───────────────────────────────────────────────────────────────────────────────
main() {
    # Check if scripts directory exists
    if [[ ! -d "$SCRIPTS_DIR" ]]; then
        echo -e "${RED}Error: Scripts directory not found: $SCRIPTS_DIR${NC}"
        exit 1
    fi
    
    # Make script executable
    chmod +x "$0" 2>/dev/null || true
    
    # Start the main menu
    main_menu
}

# Run main function
main "$@"
