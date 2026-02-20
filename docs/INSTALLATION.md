# Installation Guide

## Quick Start

### Linux/macOS

```bash
git clone https://github.com/yourusername/yoda-master-scripts.git
cd yoda-master-scripts
chmod +x yoda_master.sh
./yoda_master.sh
```

### Termux (Android)

```bash
pkg update && pkg upgrade
pkg install git
git clone https://github.com/yourusername/yoda-master-scripts.git
cd yoda-master-scripts
chmod +x yoda_master.sh
./yoda_master.sh
```

## Configuration

### Step 1: Set Your Scripts Directory

Edit `yoda_master.sh` and change:

```bash
SCRIPTS_DIR="$HOME/__The_Galaxy__/__files__"
```

To your scripts directory:

```bash
SCRIPTS_DIR="$HOME/scripts"
# or
SCRIPTS_DIR="/path/to/your/scripts"
```

### Step 2: Customize Categories (Optional)

Modify the `get_category()` function to match your directory structure:

```bash
get_category() {
    local file="$1"
    local path="$file"
    
    if [[ "$path" == *"bin"* ]]; then
        echo "🔧 BIN"
    elif [[ "$path" == *"your-category"* ]]; then
        echo "🏷️ YOUR CATEGORY"
    # Add more categories...
    fi
}
```

### Step 3: Add Custom Yoda Quotes (Optional)

Edit the `YODA_QUOTES` array:

```bash
YODA_QUOTES=(
    "Your custom quote here."
    "Another wise saying."
)
```

## Verification

Run the script to verify installation:

```bash
./yoda_master.sh
```

You should see the Yoda header and main menu.

## Troubleshooting

### "Permission denied"

```bash
chmod +x yoda_master.sh
```

### "Bash version too old"

Check your bash version:

```bash
bash --version
```

Upgrade if needed (Bash 4.0+ required).

### "Scripts directory not found"

Ensure `SCRIPTS_DIR` points to an existing directory.

### Colors not showing

Your terminal may not support ANSI colors. Try a different terminal emulator.

## Next Steps

- Browse your scripts
- Add descriptions to scripts using `# Comment` format
- Share with the community!
