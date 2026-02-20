# Usage Guide

## Main Menu

When you run `./yoda_master.sh`, you'll see the main menu:

```
MAIN MENU
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  [1] Browse All Scripts
  [2] Filter by Category
  [3] Search Scripts
  [4] View Statistics
  [5] Quick Launch (by name)
  [6] Recent Scripts
  [Q] Quit

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Choose your path, young Padawan:
```

## Option 1: Browse All Scripts

Displays all discovered scripts with:
- Script name
- Relative path
- Description (from first comment line)
- Category

**Navigation:**
- `N` - Next page
- `P` - Previous page
- `G` - Go to specific page
- `R` - Refresh
- `F` - Filter
- `S` - Search
- `V` - View a script
- `Q` - Quit

## Option 2: Filter by Category

Choose from predefined categories:
1. 🔧 BIN - Binary/Utility scripts
2. 💀 DEATHSTAR - Death Star tools
3. 💎 GEMINI - Gemini CLI scripts
4. 🤖 QWEN - Qwen persona scripts
5. 📦 NPM - NPM package scripts
6. 📱 REACT-NATIVE - React Native scripts
7. 📜 OTHER - Other scripts

## Option 3: Search Scripts

Search by:
- Filename
- Content within scripts

Enter a search term and browse results.

## Option 4: View Statistics

See script counts:
- Total scripts
- BIN scripts
- DEATHSTAR scripts
- QWEN scripts
- NPM scripts

## Option 5: Quick Launch

Enter a script name (partial match works) to quickly find and execute a script.

## Option 6: Recent Scripts

View the 20 most recently modified scripts.

## Script Viewer

When viewing a script, you can:
- `E` - Execute the script
- `F` - View full script in `less`
- `C` - Copy path to clipboard
- `B` - Go back

## Tips

### Adding Descriptions

Add a comment on the first line after the shebang:

```bash
#!/bin/bash
# This is the description that will be displayed
```

### Best Practices

1. Keep script descriptions under 80 characters
2. Use meaningful filenames
3. Organize scripts in categorized directories
4. Regularly clean up old scripts

## Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `N/n` | Next page |
| `P/p` | Previous page |
| `G/g` | Go to page |
| `R/r` | Refresh |
| `F/f` | Filter |
| `S/s` | Search |
| `V/v` | View script |
| `Q/q` | Quit |
| `0-9` | Select option |
