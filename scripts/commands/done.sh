#!/bin/zsh
source "$(dirname "${(%):-%x}")/_lib.sh"
[[ -z "$1" ]] && { echo "usage: pos done \"partial text\""; exit 1; }
[[ -f "$TASK_FILE" ]] || { echo "no task file for $TODAY"; exit 1; }
PAT="$*"
MATCH=$(grep -n -F -- "$PAT" "$TASK_FILE" | grep -- "- \[ \]" | head -1)
[[ -z "$MATCH" ]] && { echo "no open task matching: $PAT"; exit 1; }
LN="${MATCH%%:*}"
/usr/bin/sed -i '' "${LN}s/- \[ \]/- [x]/" "$TASK_FILE"
touch_stamp
echo "✓ $(sed -n "${LN}p" "$TASK_FILE" | sed 's/^- \[x\] *//')"
