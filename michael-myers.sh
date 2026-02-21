#!/bin/bash

# ==========================================
# Script: Michael Myers (Archive & Purge)
# ==========================================

# 1. Establish the target environments.
# Termux host home is accessible from within proot at /data/data/com.termux/files/home
DIRS_TO_HUNT=("$HOME" "/data/data/com.termux/files/home")

# 2. Create the initial directory structure and README
echo "Setting up Myers Archive structure..."
mkdir -p "$HOME/myers_archive/victims"
cat << 'EOF' > "$HOME/myers_archive/README.md"
# Michael Myers Archive
All directories processed by this script are pushed to private GitHub repositories and subsequently deleted from the local file system. Loose files are spared.
EOF

# 3. Begin the hunt
for target_home in "${DIRS_TO_HUNT[@]}"; do
    if [ -d "$target_home" ]; then
        echo "Stalking directory: $target_home"
        
        # Iterate over directories only, ignoring loose files
        for dir in "$target_home"/*/; do
            
            # Check if it is a valid directory
            if [ -d "$dir" ]; then
                dir_name=$(basename "$dir")
                
                # Exclude critical system directories and the script's own workspace
                if [[ "$dir_name" == "proot-distro" || "$dir_name" == "myers_archive" || "$dir_name" == ".*" ]]; then
                    continue
                fi

                echo "Archiving $dir_name to private GitHub repo..."
                
                cd "$dir" || continue
                
                # Initialize Git if not present
                if [ ! -d ".git" ]; then
                    git init -b main
                fi
                
                git add .
                git commit -m "Michael Myers automated backup"
                
                # Create private repo and push via GitHub CLI
                gh repo create "backup-$dir_name" --private --source=. --remote=origin --push
                
                cd ..
                
                # The Kill: Delete the directory, leaving loose files in the parent intact
                echo "Purging $dir_name..."
                rm -rf "$dir"
            fi
        done
    fi
done

echo "Clean up complete. Loose files remain untouched."
