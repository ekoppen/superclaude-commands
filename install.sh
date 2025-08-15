#!/bin/bash

# SuperClaude Commands Installer
# Installs custom commands to ~/.claude/commands/

set -e

echo "🚀 Installing SuperClaude custom commands..."

# Create commands directory if it doesn't exist
mkdir -p ~/.claude/commands

# Copy all command files
if [ -d "commands" ]; then
    cp -r commands/* ~/.claude/commands/
    echo "✅ Commands copied to ~/.claude/commands/"
else
    echo "❌ Commands directory not found!"
    exit 1
fi

# Show installed commands
echo ""
echo "📋 Installed commands:"
ls -la ~/.claude/commands/

echo ""
echo "🎉 Installation complete!"
echo ""
echo "Usage examples:"
echo "  /cloudbox setup --framework react"
echo "  /cloudbox validate --fix"
echo "  /cloudbox migrate --from firebase"