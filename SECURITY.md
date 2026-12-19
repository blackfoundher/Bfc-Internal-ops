# SECURITY.md

Policy: BFC-ENG-POL-003, controls GIT-04 and GIT-15.

## Public repository rule

This repository is public. **No internal docs, keys, or client data go in this repository.**

## Rules

- Do not commit credentials, tokens, private keys, client data, internal documents, or real `.env` files.
- Use `.env.example` for placeholder names only.
- Secret values belong in an approved secret store, never in git history.
- If a secret is committed, stop, rotate it, and follow `docs/recovery/restore-runbook.md`. Do not rewrite history unless the founder authorizes that.

## GIT-04 safeguards

| Safeguard | Where it lives |
|---|---|
| Written rule: no internal docs, keys, or client data | this file, `README.md`, `AGENTS.md`, `CONTRIBUTING.md` |
| Secret scanning | GitHub secret scanning when the live setting is readable; `tests/secret-scan.sh` in Professor X Code Gate |
| Check that blocks `.env` files | `tests/block-env.sh` and `.gitignore` |
| Review in 90 days | 2027-03-19, recorded in `docs/decisions/2026-12-19-git-04-public-exception.md` |

A repository check is not the same as GitHub secret scanning. Live GitHub secret-scanning status belongs in the external setup report, not as a Pass grade here.

## Reporting

Report suspected exposure to the founder, Neno D. Gaspard. Do not paste secret values into issues, pull requests, or chat.
