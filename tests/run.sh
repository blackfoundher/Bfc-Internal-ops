#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

required_files=(
  README.md
  AGENTS.md
  LOCKS.md
  ROUTING.md
  SECURITY.md
  CONTRIBUTING.md
  CHANGELOG.md
  CODEOWNERS
  .gitignore
  .env.example
  .github/workflows/professor-x-code-gate.yml
  .github/pull_request_template.md
  docs/architecture/README.md
  docs/workflows/branch-model.md
  docs/workflows/git-04-public-safeguards.md
  docs/decisions/README.md
  docs/decisions/2026-12-19-git-04-public-exception.md
  docs/handoffs/README.md
  docs/recovery/restore-runbook.md
  src/README.md
  tests/run.sh
  tests/secret-scan.sh
  tests/block-env.sh
  tests/policy-lint.sh
  tests/main-approved-pr.sh
  scripts/weekly-drift-report.sh
  docs/workflows/main-approved-pr-only.md
  docs/workflows/drift-check.md
  .github/workflows/weekly-drift-report.yml
)

for path in "${required_files[@]}"; do
  [[ -f "$path" ]] || fail "missing required file: $path"
done

[[ -d docs/architecture ]] || fail "missing docs/architecture"
[[ -d docs/workflows ]] || fail "missing docs/workflows"
[[ -d docs/decisions ]] || fail "missing docs/decisions"
[[ -d docs/handoffs ]] || fail "missing docs/handoffs"
[[ -d docs/recovery ]] || fail "missing docs/recovery"
[[ -d src ]] || fail "missing src"
[[ -d tests ]] || fail "missing tests"

bash tests/block-env.sh
bash tests/secret-scan.sh
bash tests/policy-lint.sh
bash tests/main-approved-pr.sh

echo "PASS: governance tests"
