# AGENTS.md

Pointer file for `blackfoundher/Bfc-Internal-ops`. This is not canonical memory.

## Authority

- Human owner: Neno D. Gaspard
- Technical owner: Cursor
- Independent validator: Claude
- Policy: BFC-ENG-POL-003

## Public-content rule

This repository is public. No internal docs, keys, or client data go in this repository.

Canonical operating files stay outside this repository. If they are needed, read them from the approved private store. Do not paste their bodies here.

## Agent rules for this repository

- Put `BFC-ENG-POL-003` in every commit.
- Add trailer `Agent: Cursor` when Cursor is the executor.
- Sign commits when the environment can. Do not fake a signature.
- Work on a branch and open a pull request into `uat`. Do not push to `main`.
- Keep `main` README-only until one reviewed `uat` to `main` pull request.
- `main` changes only through an approved pull request.
- Do not self-validate. Claude validates later.
- Do not mark a GIT control Pass in this repository.
- Do not commit internal docs, keys, client data, or real `.env` files.
- Do not add Hugging Face dependencies, models, or remotes.
- Do not deploy, release, buy paid GitHub features, or change visibility.
- GIT-04 public exception review date: 2027-03-19.
