#!/bin/bash
# dockit - Global installation script
# Installs dockit as a globally available command

set -e

echo "Installing dockit globally..."

# Check if pip is available
if ! command -v pip3 &> /dev/null; then
    echo "Error: pip3 is not installed"
    echo "Please install Python 3.9+ and pip3 first"
    exit 1
fi

# Install from PyPI (when available) or from current directory
if [ -z "$1" ]; then
    echo "Installing latest version from PyPI..."
    pip3 install --user dockit
else
    echo "Installing from current directory..."
    cd "$1"
    pip3 install --user .
fi

# Verify installation
if command -v dockit &> /dev/null; then
    echo "✅ dockit installed successfully!"
    echo ""
    echo "Usage: dockit --help"
    exit 0
else
    echo "❌ Installation completed but dockit command not found"
    echo ""
    echo "Add ~/.local/bin to your PATH:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo ""
    echo "Then add it to your shell profile (~/.bashrc, ~/.zshrc, etc)"
    exit 1
fi
