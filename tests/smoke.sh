#!/bin/zsh
# Runs pos add / done / defer / status against a throwaway folder.
set -e
HERE="${0:A:h}/.."
T="$(mktemp -d)"; mkdir -p "$T/scripts" "$T/tasks"
cp -R "$HERE/scripts/." "$T/scripts/"
export LC_DIR="$T"
POS="$T/scripts/pos.sh"
fail() { echo "FAIL: $1"; exit 1; }

"$POS" add money "renew car insurance" >/dev/null
"$POS" add build "write the README" >/dev/null
"$POS" add now "call the dentist" >/dev/null
"$POS" add "an unrouted idea" >/dev/null
"$POS" add build 'keep a\nbackslash' >/dev/null
F="$T/tasks/$(date +%Y-%m-%d).md"
grep -q -- '- \[ \] renew car insurance' "$F" || fail "add money"
grep -A1 '^## Start Here' "$F" | grep -q 'call the dentist' || fail "add now goes under Start Here"
grep -q 'unrouted' "$F" || fail "unrouted flag"
grep -qF 'keep a\nbackslash' "$F" || fail "backslash kept literally on one line"

"$POS" done "insurance" >/dev/null
grep -q -- '- \[x\] renew car insurance' "$F" || fail "done"
"$POS" done "insurance" >/dev/null 2>&1 && fail "done on a finished task should fail"

"$POS" defer "README" >/dev/null
TOM="$T/tasks/$(date -v+1d +%Y-%m-%d).md"
grep -q 'write the README' "$TOM" || fail "defer wrote tomorrow"
grep -q 'write the README' "$F" && fail "defer removed from today"

"$POS" status | grep -q '1 done' || fail "status counts"
for i in 1 2 3 4; do "$POS" add now "item $i" >/dev/null; done
"$POS" status | grep -q 'cap 3' || fail "Start Here cap warning"
echo "ok: all checks passed"
rm -rf "$T"
