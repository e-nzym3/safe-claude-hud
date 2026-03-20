# safe-claude-hud

A minimal, dependency-free HUD for [Claude Code](https://claude.ai/claude-code) that displays context window usage and token counts directly in the status line beneath the input area.

```
ctx [████░░░░░░] 42%  ·  in:84,231 out:12,847  ·  5h:18%  ·  7d:6%
```

## What it shows

| Field | Description |
|---|---|
| `ctx [bar] N%` | Context window fill — how much of the 200k window is used |
| `in:N` | Cumulative input tokens sent to the model this session |
| `out:N` | Cumulative output tokens generated this session |
| `5h:N%` | 5-hour rate limit usage (when available) |
| `7d:N%` | 7-day rate limit usage (when available) |

Urgency indicators appear automatically: `▲` at 75%, `⚠` at 90%.

## Install

```bash
bash install.sh
```

Then restart Claude Code.

The installer copies `statusline.py` to `~/.claude/` and merges the `statusLine` config into your existing `~/.claude/settings.json` — it will not overwrite other settings.

## Why no npm?

`statusline.py` uses only Python's standard library. No package manager, no `node_modules`, no supply chain risk.

## Files

- `statusline.py` — reads Claude Code's stdin JSON payload and outputs the status line text
- `install.sh` — copies files and patches `~/.claude/settings.json`

## Uninstall

Remove the `statusLine` key from `~/.claude/settings.json` and delete `~/.claude/statusline.py`.
