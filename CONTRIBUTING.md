# CONTRIBUTING.md

Policy: BFC-ENG-POL-003.

## Before you change anything

1. Confirm the work item ID. Current setup work uses `BFC-ENG-POL-003`.
2. Branch from `uat`.
3. Open the pull request into `uat`. Keep `main` README-only until one reviewed `uat` to `main` pull request.
4. Confirm the change contains no internal docs, keys, or client data. This repository is public.

## Branch names

Policy §03 is marked proposed. Until the founder adopts it, use a descriptive branch and keep the work item ID in commits.

Proposed names from the policy filing:

- `feature/[task-id]-[description]`
- `fix/[task-id]-[description]`
- `hotfix/[task-id]-[description]`
- `docs/[task-id]-[description]`
- `release/vMAJOR.MINOR.PATCH`

## Commits

- Include the original work item ID, for this work `BFC-ENG-POL-003`.
- Record the agent with trailer `Agent: Cursor` when Cursor is the executor.
- Sign the commit when signing is available.

## Pull requests

- Open a pull request. Do not merge your own work as a substitute for review.
- Fill in `.github/pull_request_template.md`.
- Claude validates completed engineering work. Authors do not self-validate.
- Do not buy paid GitHub features. Do not change visibility.

## Checks

Run `bash tests/run.sh` before opening a pull request.

## Forbidden

- Internal docs, keys, client data, real `.env` files
- Hugging Face
- Direct pushes to `main`. `main` changes only through an approved pull request.
- Deploys, releases, paid features, visibility changes
