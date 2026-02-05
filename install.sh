#!/bin/bash
# Installation script for claude-bypass-root

set -e

echo "Installing claude-bypass-root..."

# Determine installation directory
if [ -d "$HOME/.local/bin" ]; then
    INSTALL_DIR="$HOME/.local/bin"
elif [ -d "/usr/local/bin" ] && [ -w "/usr/local/bin" ]; then
    INSTALL_DIR="/usr/local/bin"
else
    echo "Creating ~/.local/bin directory..."
    mkdir -p "$HOME/.local/bin"
    INSTALL_DIR="$HOME/.local/bin"
fi

# Copy the script
echo "Installing to $INSTALL_DIR/claude-bypass-root..."
cp claude-bypass-root "$INSTALL_DIR/claude-bypass-root"
chmod +x "$INSTALL_DIR/claude-bypass-root"

# Check if directory is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo "WARNING: $INSTALL_DIR is not in your PATH"
    echo "Add this to your ~/.bashrc or ~/.zshrc:"
    echo "  export PATH=\"\$PATH:$INSTALL_DIR\""
    echo ""
fi

echo "✓ Installation complete!"
echo ""
echo "Usage: claude-bypass-root [claude options]"
echo ""
echo "WARNING: This tool bypasses important security checks."
echo "Only use on systems where you understand the security implications."
