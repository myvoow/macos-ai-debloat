#!/bin/bash
# Runs every command of "1. Measure" in AGENTS.md, in bash and in zsh. They only read. Use it on each new macOS.
cd "$(dirname "$0")" || exit 1
dir=$(mktemp -d) || exit 1
awk -v dir="$dir" '/^## /{on = /^## 1\. /} /^```$/{file = ""} file{print > file} on && /^```bash/{file = dir "/block" ++n}' AGENTS.md
for block in "$dir"/block*; do
  for shell in bash zsh; do
    (
      out=$($shell "$block" 2>"$block.$shell.errors"); code=$?
      if [ $code = 0 ] && [ -n "$out" ] && [ ! -s "$block.$shell.errors" ]; then result=ok; else result=FAIL; touch "$dir/failed"; fi
      echo "$result $shell ${block##*/}, $(echo "$out" | wc -l | tr -d ' ') lines"; cat "$block.$shell.errors"
    ) &
  done
done
wait
[ ! -e "$dir/failed" ]; code=$?
rm -r "$dir"; exit $code
