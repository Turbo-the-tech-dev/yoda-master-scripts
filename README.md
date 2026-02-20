# 🧙 Yoda Master Scripts

> *"Much to learn, you still have. But this script, a good start it is."*

An interactive bash script directory that catalogs and displays all your shell scripts with descriptions, powered by the wisdom of Master Yoda.

![License](https://img.shields.io/badge/license-MIT-green.svg)
![Bash](https://img.shields.io/badge/bash-4.0+-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20Termux-lightgrey.svg)

## ✨ Features

- 🧙 **Yoda Wisdom** - Random inspirational quotes on every screen
- 📜 **Script Catalog** - Auto-discovers all `.sh` files with descriptions
- 🔍 **Smart Search** - Filter by category or search by content
- 📊 **Statistics Dashboard** - View script counts by category
- 📄 **Script Viewer** - Preview before executing
- 🚀 **Quick Launch** - Run scripts directly from the menu
- 📱 **Termux Compatible** - Works on Android, Linux, and macOS

## 📦 Installation

### Quick Install

```bash
# Clone the repository
git clone https://github.com/yourusername/yoda-master-scripts.git
cd yoda-master-scripts

# Make executable
chmod +x yoda_master.sh
```

### One-Liner Install

```bash
git clone https://github.com/yourusername/yoda-master-scripts.git && chmod +x yoda-master-scripts/yoda_master.sh
```

## 🚀 Usage

```bash
./yoda_master.sh
```

### Main Menu Options

| Key | Action |
|-----|--------|
| `1` | Browse All Scripts |
| `2` | Filter by Category |
| `3` | Search Scripts |
| `4` | View Statistics |
| `5` | Quick Launch (by name) |
| `6` | Recent Scripts |
| `Q` | Quit |

### Navigation (in script browser)

| Key | Action |
|-----|--------|
| `N` | Next page |
| `P` | Previous page |
| `G` | Go to page |
| `R` | Refresh |
| `F` | Filter |
| `S` | Search |
| `V` | View script |
| `Q` | Quit |

## 📁 Categories

Scripts are automatically categorized based on their path:

| Category | Description |
|----------|-------------|
| 🔧 BIN | Binary/Utility scripts |
| 💀 DEATHSTAR | Death Star tools |
| 💎 GEMINI | Gemini CLI scripts |
| 🤖 QWEN | Qwen persona scripts |
| 📦 NPM | NPM package scripts |
| 📱 REACT-NATIVE | React Native scripts |
| 📜 OTHER | Other scripts |

## ⚙️ Configuration

Edit the top of `yoda_master.sh` to customize:

```bash
# Change scripts directory
SCRIPTS_DIR="$HOME/__The_Galaxy__/__files__"

# Adjust pagination
MAX_DISPLAY=50

# Add custom Yoda quotes
YODA_QUOTES=(
    "Your custom quote here."
)
```

## 📸 Screenshots

```
╔══════════════════════════════════════════════════════════════════════════════╗
║    ██╗   ██╗ █████╗ ██╗     ██╗██████╗  █████╗ ███████╗                      ║
║    ╚██╗ ██╔╝██╔══██╗██║     ██║██╔══██╗██╔══██╗██╔════╝                      ║
║     ╚████╔╝ ███████║██║     ██║██║  ██║███████║███████╗                      ║
║      ╚██╔╝  ██╔══██║██║     ██║██║  ██║██╔══██║╚════██║                      ║
║       ██║   ██║  ██║███████╗██║██████╔╝██║  ██║███████║                      ║
║       ╚═╝   ╚═╝  ╚═╝╚══════╝╚═╝╚═════╝ ╚═╝  ╚═╝╚══════╝                      ║
║              The Master Script Directory                                     ║
╚══════════════════════════════════════════════════════════════════════════════╝

🧙 YODA'S WISDOM:
  "Do or do not. There is no try."
```

## 🎯 Requirements

- **Bash** 4.0+
- **ANSI-compatible terminal** (for colors)
- **Standard Unix tools**: `find`, `grep`, `head`, `less`

### Optional (Termux)
- `termux-clipboard-set` for clipboard support

## 📂 Project Structure

```
yoda-master-scripts/
├── yoda_master.sh          # Main script
├── README.md               # This file
├── LICENSE                 # MIT License
├── bin/                    # Utility scripts
├── docs/                   # Documentation
└── examples/               # Example configurations
```

## 🧙 Yoda Quotes Included

> "Do or do not. There is no try."

> "Size matters not. Look at me. Judge me by my size, do you?"

> "The Force is strong with this one."

> "Patience you must have, my young Padawan."

> "In a dark place we find ourselves, and a little more knowledge lights our way."

> "Much to learn, you still have."

> "Train yourself to let go of everything you fear to lose."

> "The greatest teacher, failure is."

> "When you look at the dark side, careful you must be. For the dark side looks back."

> "Adventure. Heh. Excitement. Heh. A Jedi craves not these things."

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by the wisdom of Master Yoda
- Built for the Termux community
- May the Force be with your scripts!

---

*"Share knowledge, you must. Hoard it, the dark side does."* ~ Yoda
