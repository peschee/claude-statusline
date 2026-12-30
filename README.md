# claude-statusline

Custom status line for [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

Displays model, working directory, context usage, lines changed in the session, session duration, cost, and the logged-in account.

```
[Opus 5.5] …/Projects/private/claude-statusline
[■■■■■■■□□□□□□□□□□□□□□□□□□□□□□□] 25% | 750k free | ✎ +5473/-1424 | 31h0m | $193.34 | you@example.com
```

See the [official status line documentation](https://docs.anthropic.com/en/docs/claude-code/statusline) for details on the feature and available data fields.

## Requirements

- [jq](https://jqlang.github.io/jq/) (`brew install jq` on macOS, `sudo apt-get install jq` on Ubuntu)

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/peschee/claude-statusline/main/install.sh | sh
```

Or install a specific version:

```sh
curl -fsSL https://raw.githubusercontent.com/peschee/claude-statusline/main/install.sh | sh -s v1.0.0
```

To install into a custom Claude config directory (e.g. a global agent config):

```sh
curl -fsSL https://raw.githubusercontent.com/peschee/claude-statusline/main/install.sh | CLAUDE_DIR=~/.asylum/agents/claude sh
```

## What it does

1. Downloads `statusline-command.sh` to `~/.claude/`
2. Adds the `statusLine` config to `~/.claude/settings.json`

## Uninstall

```sh
rm ~/.claude/statusline-command.sh
```

Then remove the `"statusLine"` key from `~/.claude/settings.json`:

```sh
jq 'del(.statusLine)' ~/.claude/settings.json > /tmp/settings.json && mv /tmp/settings.json ~/.claude/settings.json
```
