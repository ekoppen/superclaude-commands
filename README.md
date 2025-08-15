# SuperClaude Custom Commands

[![Validate Commands](https://github.com/ekoppen/superclaude-commands/actions/workflows/validate.yml/badge.svg)](https://github.com/ekoppen/superclaude-commands/actions/workflows/validate.yml)

Custom commands voor Claude Code SuperClaude framework.

## Installation

### Quick Install
```bash
# Clone the repository
git clone https://github.com/ekoppen/superclaude-commands.git
cd superclaude-commands

# Run the install script
./install.sh
```

### Manual Install
```bash
# Copy commands to Claude directory
cp -r commands/* ~/.claude/commands/
```

## Commands

### /cloudbox
CloudBox SDK integration en project setup command. Zie `commands/cloudbox.md` voor details.

## Structure

```
commands/
├── cloudbox.md          # CloudBox integration command
└── ...                  # Future custom commands

COMMANDS-additions.md    # Additions to main COMMANDS.md
```

## Usage

Na installatie kun je de commands gebruiken in Claude Code:

```bash
/cloudbox setup --framework react --docker
/cloudbox validate --fix
/cloudbox migrate --from firebase
```