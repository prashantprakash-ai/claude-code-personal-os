#!/bin/zsh
# pos: a tiny task CLI for the plan files in tasks/. No model calls, ever.
#   pos                 launch Claude Code in this folder
#   pos add [block] TEXT   add a task   (block: home|money|build|self|now)
#   pos done TEXT       mark the first open task matching TEXT done
#   pos defer TEXT      move the first open task matching TEXT to tomorrow
#   pos status          counts per block, and a warning if Start Here is over 3

SCRIPT_PATH="${(%):-%x}"
[[ -L "$SCRIPT_PATH" ]] && SCRIPT_PATH="$(readlink -f "$SCRIPT_PATH")"
export LC_DIR="${LC_DIR:-$(cd "$(dirname "$SCRIPT_PATH")/.." && pwd)}"
CMD_DIR="$LC_DIR/scripts/commands"

case "$1" in
  add)    shift; "$CMD_DIR/add.sh" "$@" ;;
  done)   shift; "$CMD_DIR/done.sh" "$@" ;;
  defer)  shift; "$CMD_DIR/defer.sh" "$@" ;;
  status) "$CMD_DIR/status.sh" ;;
  help|-h|--help)
    print -r -- "pos                   launch Claude Code in this folder
pos add [block] TEXT  add a task (block: home|money|build|self|now)
pos done TEXT         mark the first matching open task done
pos defer TEXT        move the first matching open task to tomorrow
pos status            counts per block" ;;
  "")     cd "$LC_DIR" && exec claude ;;
  *)      echo "Unknown command: $1. Try 'pos help'." ; exit 1 ;;
esac
