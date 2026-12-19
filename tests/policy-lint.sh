#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

work_item="${REQUIRE_WORK_ITEM:-BFC-ENG-POL-003}"

grep -q 'BFC-ENG-POL-003' README.md || fail "README.md must name BFC-ENG-POL-003"
grep -q 'Public' README.md || fail "README.md must state public visibility"
grep -q 'Internal' README.md || fail "README.md must state internal classification"
grep -q 'Neno D. Gaspard' README.md || fail "README.md must name the business owner"
grep -q 'Cursor' README.md || fail "README.md must name the technical owner"
grep -qi 'no internal docs, keys, or client data' README.md || fail "README.md must state the public-content rule"
grep -qi 'no internal docs, keys, or client data' AGENTS.md || fail "AGENTS.md must state the public-content rule"
grep -q '2027-03-19' README.md || fail "README.md must name the 90-day review date"
grep -q '2027-03-19' docs/decisions/2026-12-19-git-04-public-exception.md || fail "GIT-04 record must name the 90-day review date"

if grep -R --exclude-dir=.git -nE 'huggingface\.co|hf\.co/' . >/dev/null; then
  fail "Hugging Face references are not allowed"
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  range="HEAD"
  if git rev-parse --verify origin/uat >/dev/null 2>&1; then
    range="origin/uat..HEAD"
  elif git rev-parse --verify origin/main >/dev/null 2>&1; then
    range="origin/main..HEAD"
  fi
  commits="$(git rev-list --no-merges $range || true)"
  if [[ -n "$commits" ]]; then
    while IFS= read -r sha; do
      [[ -z "$sha" ]] && continue
      message="$(git log -1 --format=%B "$sha")"
      echo "$message" | grep -q "$work_item" || fail "commit $sha is missing $work_item"
      echo "$message" | grep -q '^Agent: ' || fail "commit $sha is missing Agent trailer"
    done <<< "$commits"
  fi
fi

echo "PASS: policy lint"
