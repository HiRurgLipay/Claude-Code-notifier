#!/bin/bash

set -e

VERSION="1.0.0"

if [[ "$1" == "--help" || "$1" == "-h" ]]; then
    echo "Claude Code Notifier v$VERSION"
    echo "Native macOS notifications for Claude Code with Claude icon"
    echo ""
    echo "Usage: $0 [--help] [--no-interactive]"
    echo ""
    echo "Options:"
    echo "  --help, -h         Show this help message"
    echo "  --no-interactive   Skip interactive prompts"
    exit 0
fi

NO_INTERACTIVE=false
if [[ "$1" == "--no-interactive" ]]; then
    NO_INTERACTIVE=true
fi

echo "Installing Claude Code Notify v$VERSION..."

# Check dependencies
if ! command -v terminal-notifier &> /dev/null; then
    echo "Installing terminal-notifier..."
    brew install terminal-notifier
fi

if [ ! -d "/Applications/Claude.app" ]; then
    echo "Error: Claude.app not found. Please install Claude Desktop first."
    echo "Download from: https://claude.ai/download"
    exit 1
fi

# Create ClaudeNotify.app
APP_DIR="$HOME/.claude/ClaudeNotify.app"
NOTIFIER_PATH=$(brew --prefix terminal-notifier)/terminal-notifier.app

echo "Creating ClaudeNotify.app..."
rm -rf "$APP_DIR"
cp -R "$NOTIFIER_PATH" "$APP_DIR"

# Replace icon with Claude icon
cp /Applications/Claude.app/Contents/Resources/electron.icns "$APP_DIR/Contents/Resources/Terminal.icns"

# Update bundle identifier
/usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier com.anthropic.claude-notify" "$APP_DIR/Contents/Info.plist"
/usr/libexec/PlistBuddy -c "Set :CFBundleName Claude Notify" "$APP_DIR/Contents/Info.plist"

# Register app
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP_DIR"

echo ""
echo "ClaudeNotify.app installed to: $APP_DIR"
echo ""
echo "Next steps:"
echo "1. Run: open $APP_DIR"
echo "2. Go to System Settings → Notifications → Claude Notify"
echo "3. Enable notifications"
echo ""

if [[ "$NO_INTERACTIVE" == false ]]; then
    read -p "Open System Settings now? [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        open "$APP_DIR"
        sleep 2
        open "x-apple.systempreferences:com.apple.Notifications-Settings"
    fi
fi

echo ""
echo "Done! Test with:"
echo "  ~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier -title 'Test' -message 'Hello!'"
echo ""
echo "To configure Claude Code hooks, run:"
echo "  claude-code-notifier-hooks (if installed via brew)"
echo "  or ./setup-hooks.sh (if cloned from git)"
