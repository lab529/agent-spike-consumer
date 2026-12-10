#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/../src/hello.sh"
[[ "$(greet)" == "hello, world" ]] || { echo "FAIL: default greeting"; exit 1; }
[[ "$(greet lex)" == "hello, lex" ]] || { echo "FAIL: named greeting"; exit 1; }
[[ "$(greet --loud lex)" == "HELLO, LEX" ]] || { echo "FAIL: loud greeting"; exit 1; }
[[ "$(greet --loud)" == "HELLO, WORLD" ]] || { echo "FAIL: loud default"; exit 1; }
echo "ok"
