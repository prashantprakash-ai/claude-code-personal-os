#!/bin/zsh
source "$(dirname "${(%):-%x}")/_lib.sh"
[[ -z "$1" ]] && { echo "usage: pos add [home|money|build|self|now] \"text\""; exit 1; }
HDR="$(domain_header "$1" 2>/dev/null)" && shift || HDR=""
TEXT="$*"
[[ -z "$TEXT" ]] && { echo "nothing to add"; exit 1; }
ensure_task_file
# a task with no block goes under Self and is flagged, so /add can route it later
if [[ -z "$HDR" ]]; then HDR="## ◆ Self"; UNROUTED=" <!-- unrouted -->"; fi
LINE="- [ ] $TEXT$UNROUTED" /usr/bin/awk -v hdr="$HDR" '
  $0 == hdr { print; print ENVIRON["LINE"]; found=1; next } { print }
  END { if (!found) { print ""; print hdr; print ENVIRON["LINE"] } }
' "$TASK_FILE" > "$TASK_FILE.tmp" && mv "$TASK_FILE.tmp" "$TASK_FILE"
touch_stamp
echo "+ ${HDR#\#\# } · $TEXT"
