# SuperClaude Custom Commands

Custom commands voor Claude Code SuperClaude framework.

## Installation

```bash
# Copy commands to Claude directory
cp -r commands/* ~/.claude/commands/

# Update COMMANDS.md references
cp COMMANDS-additions.md ~/.claude/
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