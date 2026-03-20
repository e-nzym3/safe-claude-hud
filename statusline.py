#!/usr/bin/env python3
"""Claude Code HUD statusline — context window & token usage."""
import json, sys

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)

cw = data.get('context_window', {})
used_pct = cw.get('used_percentage')

if used_pct is None:
    print('○ awaiting context...')
    sys.exit(0)

used_pct = float(used_pct)

# Visual bar (10 chars)
filled = round(used_pct / 10)
bar = '█' * filled + '░' * (10 - filled)

# Urgency indicator
if used_pct >= 90:
    indicator = '⚠ '
elif used_pct >= 75:
    indicator = '▲ '
else:
    indicator = ''

parts = [f'{indicator}ctx [{bar}] {used_pct:.0f}%']

# Token counts (only show once tokens exist)
total_in  = cw.get('total_input_tokens', 0) or 0
total_out = cw.get('total_output_tokens', 0) or 0
if total_in or total_out:
    parts.append(f'in:{total_in:,} out:{total_out:,}')

# Rate limits (only show if present)
rl = data.get('rate_limits', {}) or {}
fh_pct = (rl.get('five_hour') or {}).get('used_percentage')
sd_pct = (rl.get('seven_day') or {}).get('used_percentage')
if fh_pct is not None:
    parts.append(f'5h:{float(fh_pct):.0f}%')
if sd_pct is not None:
    parts.append(f'7d:{float(sd_pct):.0f}%')

print('  ·  '.join(parts))
