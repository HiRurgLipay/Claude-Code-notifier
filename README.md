# Claude Code Notify

Native macOS notifications for [Claude Code](https://claude.ai/code) with the Claude icon.

![Notification Example](screenshot.png)

## Features

- Native macOS notifications with Claude icon
- Notifications when Claude Code needs permission
- Notifications when Claude Code is waiting for input
- Easy one-command installation

## Requirements

- macOS 10.13+
- [Homebrew](https://brew.sh)
- [Claude Desktop](https://claude.ai/download) (for the icon)
- [Claude Code CLI](https://claude.ai/code)

## Installation

### Homebrew (Recommended)

```bash
brew tap HiRurgLipay/claude-code-notifier
brew install claude-code-notifier
```

Then run:

```bash
claude-code-notifier-install
```

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/HiRurgLipay/Claude-Code-notifier/main/install.sh | bash
```

### Manual Install

```bash
git clone https://github.com/HiRurgLipay/Claude-Code-notifier.git
cd Claude-Code-notifier
./install.sh
```

After installation:
1. Open System Settings → Notifications
2. Find "Claude Notify" and enable notifications

## Setup Hooks

To automatically receive notifications from Claude Code:

```bash
# If installed via Homebrew:
claude-code-notifier-hooks

# If installed manually:
./setup-hooks.sh
```

Or manually add to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Notification": [
      {
        "matcher": "permission_prompt",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier -title 'PERMISSION REQUIRED' -message 'Claude Code needs your permission!' -sound Glass",
            "timeout": 5
          }
        ]
      },
      {
        "matcher": "idle_prompt",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier -title 'Claude Code' -message 'Claude Code is waiting for your input' -sound Submarine",
            "timeout": 5
          }
        ]
      }
    ]
  }
}
```

## Usage

Test notification:

```bash
~/.claude/ClaudeNotify.app/Contents/MacOS/terminal-notifier \
  -title "Claude Code" \
  -message "Hello from Claude!" \
  -sound Submarine
```

## How It Works

This tool creates a copy of `terminal-notifier` with the Claude icon, so macOS displays the Claude icon for all notifications sent through it.

## Uninstall

```bash
# Remove the app
rm -rf ~/.claude/ClaudeNotify.app

# If installed via Homebrew:
brew uninstall claude-code-notifier
brew untap HiRurgLipay/claude-code-notifier
```

## License

MIT

## Credits

- [terminal-notifier](https://github.com/julienXX/terminal-notifier) - the notification engine
- [Anthropic](https://anthropic.com) - Claude and Claude Code
