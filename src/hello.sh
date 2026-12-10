#!/usr/bin/env bash
# Dummy code for the agent to change.
greet() {
  local loud=0
  if [[ "${1:-}" == "--loud" ]]; then loud=1; shift; fi
  local out
  out="$(printf 'hello, %s' "${1:-world}")"
  if (( loud )); then out="${out^^}"; fi
  printf '%s\n' "$out"
}
