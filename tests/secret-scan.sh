#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

if git ls-files | grep -E '(^|/)\.env(\.|$)' | grep -vE '(^|/)\.env\.example$' >/dev/null; then
  fail "tracked env file other than .env.example"
fi

# Common credential shapes. Placeholders in .env.example are names only.
patterns=(
  'BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY'
  'AKIA[0-9A-Z]{16}'
  'ghp_[A-Za-z0-9]{20,}'
  'github_pat_[A-Za-z0-9_]{20,}'
  'xox[baprs]-'
  'sk_live_[A-Za-z0-9]+'
  'AIza[0-9A-Za-z_-]{20,}'
)

scan_files="$(git ls-files; git ls-files --others --exclude-standard)"
while IFS= read -r file; do
  [[ -z "$file" ]] && continue
  [[ "$file" == "tests/secret-scan.sh" ]] && continue
  for pattern in "${patterns[@]}"; do
    if grep -nE "$pattern" "$file" >/dev/null 2>&1; then
      fail "secret-like pattern in $file"
    fi
  done
done <<< "$scan_files"

echo "PASS: secret-pattern scan"
