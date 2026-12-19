#!/usr/bin/env bash
set -euo pipefail

# Detects whether a push to main is associated with a merged pull request.
# This does not enable branch protection.

ref="${GITHUB_REF:-}"
sha="${GITHUB_SHA:-}"
repo="${GITHUB_REPOSITORY:-blackfoundher/Bfc-Internal-ops}"

if [[ "$ref" != "refs/heads/main" ]]; then
  echo "PASS: main approved-PR check skipped; ref is ${ref:-local}"
  exit 0
fi

if [[ -z "$sha" ]]; then
  echo "FAIL: GITHUB_SHA is required for a main push check" >&2
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "FAIL: gh is required to verify a merged pull request for main" >&2
  exit 1
fi

matches="$(gh api "repos/${repo}/commits/${sha}/pulls" --jq '[.[] | select(.base.ref == "main" and .merged_at != null)] | length')"

if [[ "$matches" == "0" ]]; then
  echo "FAIL: main commit $sha is not associated with a merged pull request into main" >&2
  exit 1
fi

echo "PASS: main commit $sha is associated with a merged pull request into main"
