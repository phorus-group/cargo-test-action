#!/bin/bash
set -uo pipefail

summary="${SUMMARY:-/dev/null}"
read -r -a command <<< "${CARGO_COMMAND:-test}"
read -r -a arguments <<< "${CARGO_ARGUMENTS:-}"
log="$(mktemp)"
trap 'rm -f "$log"' EXIT

cargo "${command[@]}" ${arguments[@]+"${arguments[@]}"} --no-fail-fast 2>&1 | tee "$log"
status=${PIPESTATUS[0]}

passed=0
failed=0
ignored=0
while IFS= read -r line; do
  read -r _ _ _ p _ f _ i _ <<< "$line"
  passed=$((passed + p))
  failed=$((failed + f))
  ignored=$((ignored + i))
done < <(grep -E '^test result: ' "$log" | sed 's/;//g')

{
  echo "## Cargo tests"
  echo "| Passed | Failed | Ignored | Exit code |"
  echo "| --- | --- | --- | --- |"
  echo "| $passed | $failed | $ignored | $status |"
} >> "$summary"

exit "$status"
