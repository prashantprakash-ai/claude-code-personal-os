#!/bin/zsh
source "$(dirname "${(%):-%x}")/_lib.sh"
[[ -f "$TASK_FILE" ]] || { echo "No task file for $TODAY. Run /morning or 'pos add'."; exit 0; }
echo "── $TODAY ──"
/usr/bin/awk '
  /^## / { blk=$0; sub(/^## /,"",blk); next }
  /^- \[ \]/ { open[blk]++; tot_o++ }
  /^- \[x\]/ { done[blk]++; tot_d++ }
  END {
    n=split("Start Here,◆ Home,◆ Money,◆ Build,◆ Self",order,",")
    for(i=1;i<=n;i++){ b=order[i]; if(open[b]||done[b]) printf "%-12s %d open · %d done\n", b, open[b]+0, done[b]+0 }
    printf "────────────\n%d open · %d done\n", tot_o+0, tot_d+0
  }' "$TASK_FILE"
S=$(/usr/bin/awk '/^## Start Here/{f=1;next} /^## /{f=0} f&&/^- \[ \]/{c++} END{print c+0}' "$TASK_FILE")
[[ $S -gt 3 ]] && echo "⚠ Start Here has $S items (cap 3)"
exit 0
