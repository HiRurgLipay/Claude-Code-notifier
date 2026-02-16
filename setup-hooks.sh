#!/bin/bash

set -e

SETTINGS_FILE="$HOME/.claude/settings.json"
NOTIFIER="$HOME/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier"

if [ ! -f "$NOTIFIER" ]; then
    echo "Error: ClaudeNotify.app not found. Run install.sh first."
    exit 1
fi

echo "Setting up Claude Code notification hooks..."

# Create settings file if it doesn't exist
if [ ! -f "$SETTINGS_FILE" ]; then
    echo '{}' > "$SETTINGS_FILE"
fi

# Create backup
cp "$SETTINGS_FILE" "$SETTINGS_FILE.backup"

# Check if jq is available
if ! command -v jq &> /dev/null; then
    echo "Installing jq..."
    brew install jq
fi

# Define hooks
HOOKS='{
  "Notification": [
    {
      "matcher": "permission_prompt",
      "hooks": [
        {
          "type": "command",
          "command": "~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier -title '\''PERMISSION REQUIRED'\'' -message '\''Claude Code needs your permission!'\'' -sound Glass",
          "timeout": 5
        }
      ]
    },
    {
      "matcher": "idle_prompt",
      "hooks": [
        {
          "type": "command",
          "command": "~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier -title '\''Claude Code'\'' -message '\''Claude Code is waiting for your input'\'' -sound Submarine",
          "timeout": 5
        }
      ]
    }
  ]
}'

# Merge hooks into settings
jq --argjson hooks "$HOOKS" '.hooks = $hooks' "$SETTINGS_FILE" > "$SETTINGS_FILE.tmp" && mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"

echo "Hooks configured in $SETTINGS_FILE"
echo ""
echo "Notifications will trigger when:"
echo "  - Claude Code needs permission (permission_prompt)"
echo "  - Claude Code is waiting for input (idle_prompt)"
echo ""
echo "Backup saved to: $SETTINGS_FILE.backup"
