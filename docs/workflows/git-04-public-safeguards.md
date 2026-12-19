# GIT-04 public safeguards

Policy: BFC-ENG-POL-003 GIT-04. This repository is public.

## Written rule

No internal docs, keys, or client data go in this repository.

That rule is also in `README.md`, `AGENTS.md`, `SECURITY.md`, and `CONTRIBUTING.md`.

## Secret scanning

- GitHub secret scanning is the platform control for this public repository.
- `tests/secret-scan.sh` fails the Professor X Code Gate if common secret patterns appear in tracked files.
- Live GitHub secret-scanning status is recorded in the external setup report. An unreadable setting is not treated as enabled.

## `.env` block

- `.gitignore` ignores `.env` and `.env.*`, and keeps `.env.example`.
- `tests/block-env.sh` fails if a tracked or untracked `.env` file other than `.env.example` is present.
- Professor X Code Gate runs that check.

## 90-day review

Review date: **2027-03-19**.

The review checks that the public repository still contains no internal docs, keys, or client data, and that secret scanning and the `.env` block still run.

## Limits

These safeguards do not change visibility. They are not a Pass grade.
