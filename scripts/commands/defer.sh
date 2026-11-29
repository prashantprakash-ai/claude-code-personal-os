#!/bin/zsh
source "$(dirname "${(%):-%x}")/_lib.sh"
[[ -z "$1" ]] && { echo "usage: pos defer \"partial text\""; exit 1; }
[[ -f "$TASK_FILE" ]] || { echo "no task file for $TODAY"; exit 1; }
PAT="$*"
MATCH=$(grep -n -F -- "$PAT" "$TASK_FILE" | grep -- "- \[ \]" | head -1)
[[ -z "$MATCH" ]] && { echo "no open task matching: $PAT"; exit 1; }
LN="${MATCH%%:*}"
TEXT=$(sed -n "${LN}p" "$TASK_FILE")
# the block it sits in: the nearest "## " header above it
BLOCK=$(/usr/bin/awk -v ln="$LN" 'NR<=ln && /^## /{h=$0} END{print h}' "$TASK_FILE")
[[ -z "$BLOCK" ]] && BLOCK="## ◆ Self"

TOM=$(date -v+1d +%Y-%m-%d)
TOM_FILE="$LC_DIR/tasks/$TOM.md"
if [[ ! -f "$TOM_FILE" ]]; then
  _save_tf="$TASK_FILE"; _save_td="$TODAY"
  TASK_FILE="$TOM_FILE"; TODAY="$TOM"; ensure_task_file
  TASK_FILE="$_save_tf"; TODAY="$_save_td"
fi

LINE="$TEXT  <!-- deferred from $TODAY -->" /usr/bin/awk -v hdr="$BLOCK" '
  $0 == hdr { print; print ENVIRON["LINE"]; found=1; next } { print }
  END { if (!found) { print ""; print hdr; print ENVIRON["LINE"] } }
' "$TOM_FILE" > "$TOM_FILE.tmp" && mv "$TOM_FILE.tmp" "$TOM_FILE"

/usr/bin/sed -i '' "${LN}d" "$TASK_FILE"
touch_stamp
echo "→ $TOM ${BLOCK#\#\# } · $(echo "$TEXT" | sed 's/^- \[ \] *//')"
