#!/usr/bin/env bash
set -euo pipefail

# Live drift snapshot for BFC-ENG-POL-003 GIT-28.
# Writes markdown to stdout. Does not change repository settings.

repo="${GITHUB_REPOSITORY:-blackfoundher/Bfc-Internal-ops}"
out_time="$(TZ=America/Chicago date '+%Y-%m-%d %-I:%M %p CT')"

api() {
  gh api "$1" 2>/dev/null || true
}

api_status() {
  gh api "$1" --silent >/dev/null 2>&1 && echo "ok" || echo "error"
}

repo_json="$(api "repos/${repo}")"
visibility="$(printf '%s' "$repo_json" | jq -r '.visibility // "unreadable"')"
private_flag="$(printf '%s' "$repo_json" | jq -r '.private // "unreadable"')"
default_branch="$(printf '%s' "$repo_json" | jq -r '.default_branch // "unreadable"')"

rulesets_status="$(gh api "repos/${repo}/rulesets" --silent >/dev/null 2>&1 && echo "readable" || echo "unreadable")"
protection_status="$(gh api "repos/${repo}/branches/main/protection" --silent >/dev/null 2>&1 && echo "readable" || echo "unreadable")"
required_reviews="unreadable"
if [[ "$protection_status" == "readable" ]]; then
  required_reviews="$(gh api "repos/${repo}/branches/main/protection" --jq '.required_pull_request_reviews.required_approving_review_count // "none"' 2>/dev/null || echo "unreadable")"
fi
main_protected="$(api "repos/${repo}/branches" | jq -r '.[] | select(.name == "main") | .protected')"
if [[ -z "$main_protected" ]]; then
  main_protected="unreadable"
fi

branches="$(api "repos/${repo}/branches")"
main_files="$(api "repos/${repo}/contents?ref=main")"
collabs="$(api "repos/${repo}/collaborators")"
open_prs="$(api "repos/${repo}/pulls?state=open")"

echo "# Weekly drift report"
echo
echo "- Work item: BFC-ENG-POL-003"
echo "- Repository: https://github.com/${repo}"
echo "- Checked: ${out_time}"
echo "- Grade: none. This report is not Pass."
echo
echo "## Repository"
echo
echo "| Check | Observed |"
echo "|---|---|"
echo "| visibility | ${visibility} |"
echo "| private | ${private_flag} |"
echo "| default branch | ${default_branch} |"
echo "| rulesets | ${rulesets_status} |"
echo "| main branch protection | ${protection_status} |"
echo "| main protected flag | ${main_protected} |"
echo "| required approving reviews | ${required_reviews} |"
echo
echo "## Branches"
echo
echo "| Branch | SHA | protected |"
echo "|---|---|---|"
if [[ -n "$branches" ]]; then
  printf '%s' "$branches" | jq -r '.[] | "| \(.name) | \(.commit.sha) | \(.protected) |"'
else
  echo "| unreadable | | |"
fi
echo
echo "## main contents"
echo
if [[ -n "$main_files" ]]; then
  printf '%s' "$main_files" | jq -r '.[] | "- \(.name)"'
else
  echo "- unreadable"
fi
echo
echo "## Collaborators"
echo
if [[ -n "$collabs" ]]; then
  printf '%s' "$collabs" | jq -r '.[] | "- \(.login) (\(.role_name // .permissions.admin))"'
else
  echo "- unreadable"
fi
echo
echo "## Open pull requests"
echo
if [[ -n "$open_prs" ]]; then
  count="$(printf '%s' "$open_prs" | jq 'length')"
  echo "Count: ${count}"
  printf '%s' "$open_prs" | jq -r '.[] | "- #\(.number) \(.title) base=\(.base.ref) head=\(.head.ref) \(.html_url)"'
else
  echo "- unreadable"
fi
echo
echo "## Expected baseline"
echo
echo "- visibility public"
echo "- default branch main"
echo "- main README-only until one reviewed uat to main pull request"
echo "- main changes only through an approved pull request"
echo "- no internal docs, keys, or client data"
echo "- no visibility change"
echo
echo "## Baseline comparison"
echo
echo "| Baseline | Live | Flag |"
echo "|---|---|---|"
echo "| visibility public | ${visibility} | $( [[ "$visibility" == "public" ]] && echo "match" || echo "drift" ) |"
echo "| default branch main | ${default_branch} | $( [[ "$default_branch" == "main" ]] && echo "match" || echo "drift" ) |"
echo "| main protected | ${main_protected} | $( [[ "$main_protected" == "true" ]] && echo "match" || { [[ "$main_protected" == "false" ]] && echo "drift: direct changes to main are not blocked" || echo "unreadable"; } ) |"
echo
echo "An alert or after-the-fact check is not enforcement. This report does not change visibility, permissions, or branch rules."
