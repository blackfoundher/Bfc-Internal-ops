#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

# Block real env files. .env.example is the only allowed env filename.
blocked="$(
  {
    git ls-files
    git ls-files --others --exclude-standard
    find . -path ./.git -prune -o \( -name '.env' -o -name '.env.*' \) -print
  } | sed 's|^\./||' | sort -u
)"

while IFS= read -r file; do
  [[ -z "$file" ]] && continue
  base="$(basename "$file")"
  if [[ "$base" == ".env" || "$base" == .env.* ]]; then
    if [[ "$base" != ".env.example" ]]; then
      fail "blocked env file: $file"
    fi
  fi
done <<< "$blocked"

if git ls-files | grep -E '(^|/)\.env$' >/dev/null; then
  fail "tracked .env file is not allowed"
fi

echo "PASS: env files blocked except .env.example"
