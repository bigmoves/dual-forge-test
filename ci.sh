#!/usr/bin/env bash
# The whole CI: every .txt file ends in a newline and says no "BROKEN".
set -euo pipefail
for f in $(git ls-files '*.txt'); do
  [ "$(tail -c1 "$f" | od -An -c | tr -d ' ')" = '\n' ] || { echo "$f: no final newline"; exit 1; }
  ! grep -q BROKEN "$f" || { echo "$f: BROKEN"; exit 1; }
done
echo ci ok
