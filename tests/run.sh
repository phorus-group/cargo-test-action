#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d "$here/work.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fail=0

check() {
  local name="$1"
  shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; fail=1; fi
}

cd "$here/fixture"
SUMMARY="$work/green.md" "$here/../scripts/test.sh" > /dev/null 2>&1
check "the summary counts passed, failed and ignored tests" grep -q "| 3 | 0 | 1 | 0 |" "$work/green.md"

if FIXTURE_FAIL=1 SUMMARY="$work/red.md" "$here/../scripts/test.sh" > /dev/null 2>&1; then
  check "a failing test fails the script" false
else
  check "a failing test fails the script" true
fi
check "the summary counts the failed test" grep -q "| 2 | 1 | 1 | 101 |" "$work/red.md"

exit "$fail"
