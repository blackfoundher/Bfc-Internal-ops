# Approved pull requests only for main

Policy: BFC-ENG-POL-003.

## Rule

`main` changes only through an approved pull request. Direct pushes to `main` are not authorized.

Until the founder opens the later `uat` to `main` path, `main` stays README-only. This setup does not open that pull request and does not merge.

## What this repository records

- The rule in this file, `CONTRIBUTING.md`, and `AGENTS.md`.
- `tests/main-approved-pr.sh` in Professor X Code Gate. On a push to `main`, the check fails unless GitHub associates that commit with a merged pull request into `main`.
- Setup work on a branch with a pull request into `uat`.

## Enforcement

A detection check is not branch protection. Live protection settings belong in the external setup report. This record is not a Pass grade.
