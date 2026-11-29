#!/bin/zsh
# shared helpers for the mechanical commands
LC_DIR="${LC_DIR:-$(cd "$(dirname "${(%):-%x}")/../.." && pwd)}"
TODAY="$(date +%Y-%m-%d)"
TASK_FILE="$LC_DIR/tasks/$TODAY.md"

ensure_task_file() {
  [[ -f "$TASK_FILE" ]] && return 0
  mkdir -p "$(dirname "$TASK_FILE")"
  cat > "$TASK_FILE" <<EOT
# $(date "+%A %b %d, %Y")
*Updated: $(date "+%H:%M")*

## Start Here

## ◆ Home

## ◆ Money

## ◆ Build

## ◆ Self

## ✕ Dropped

## Recurring
EOT
}

touch_stamp() {
  /usr/bin/sed -i '' "s/^\*Updated:.*/\*Updated: $(date "+%H:%M")*/" "$TASK_FILE" 2>/dev/null
}

domain_header() {
  case "$1" in
    home|h)    echo "## ◆ Home" ;;
    money|m)   echo "## ◆ Money" ;;
    build|b)   echo "## ◆ Build" ;;
    self|s)    echo "## ◆ Self" ;;
    now|start) echo "## Start Here" ;;
    *) return 1 ;;
  esac
}
