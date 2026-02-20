#!/bin/bash
# Example: Custom configuration for yoda_master.sh
# Copy this to config.local.sh and edit as needed

# Custom scripts directory
SCRIPTS_DIR="$HOME/my-scripts"

# Show more scripts per page
MAX_DISPLAY=100

# Custom Yoda quotes
YODA_QUOTES=(
    "Do or do not. There is no try."
    "The Force is strong with this one."
    "Your custom quote here."
    "Another wise saying from Master Yoda."
)

# Custom categories (modify get_category function in main script)
# Example category mappings:
#   "my-tools" → "🛠️ MY TOOLS"
#   "automation" → "🤖 AUTOMATION"
#   "backup" → "💾 BACKUP"
