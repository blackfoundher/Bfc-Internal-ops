# Bfc-Internal-ops

Public source-control repository for Blackflowcode.ai / SubClear operations work under policy **BFC-ENG-POL-003**.

This README records repository rules and pointers. It is not a Pass/Fail grade. Independent validation belongs to Claude.

## Identity

| Field | Value |
|---|---|
| Repository | `blackfoundher/Bfc-Internal-ops` |
| URL | https://github.com/blackfoundher/Bfc-Internal-ops |
| Visibility | Public (observed; do not change without founder approval) |
| Classification | Internal operations, public GIT-04 exception |
| Business owner | Neno D. Gaspard |
| Technical owner | Cursor |
| Independent validator | Claude |
| Operational coordinator | Bobby |
| Policy | BFC-ENG-POL-003 |
| Incremental budget | $0 unless the founder approves spend |

This repository replaces `blackfoundher/bfc-Internal-main` for the build. `bfc-Internal-main` is left unchanged.

## GIT-04 public exception

Policy GIT-04 is private by default. This repository is public. The founder directed that public state and required these safeguards:

1. **Written rule:** no internal docs, keys, or client data go in this repository.
2. **Secret scanning.**
3. **A check that blocks `.env` files.**
4. **A review in 90 days.** Review date: **2027-03-19**.

See `SECURITY.md`, `docs/decisions/2026-12-19-git-04-public-exception.md`, and `docs/workflows/git-04-public-safeguards.md`.

## Public-content rule

Do not commit:

- internal documents or policy bodies
- keys, tokens, credentials, or private key files
- client data
- real `.env` files

Canonical operating files and the approved policy body stay outside this public repository. This repository does not copy them.

## Branch and environment map

| Environment | Branch | Notes |
|---|---|---|
| Development | feature / docs / fix branches | Work lands here first |
| Staging | `uat` | Setup pull requests target `uat` |
| Production | `main` | README-only until one reviewed `uat` to `main` pull request |

`main` changes only through an approved pull request. Direct pushes to `main` are not authorized.

Because this repository is public, GitHub can enforce branch protection and required reviews at $0. Those settings are founder-gated. This setup does not mark them Pass.

## What this repository will not do without founder approval

- Buy paid GitHub features
- Change visibility
- Deploy or publish a release
- Commit secrets, keys, internal docs, client data, or real `.env` files
- Use Hugging Face packages, models, or Spaces (SC-ENG-POL-001)

## Local checks

```bash
bash tests/run.sh
```

The GitHub Actions workflow `Professor X Code Gate` runs the same checks. It does not deploy.
