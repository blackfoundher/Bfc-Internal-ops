# Branch model

Policy: BFC-ENG-POL-003 GIT-07 and GIT-13. §03 naming is proposed, not adopted as a rename order.

## Observed branches

| Branch | Role in this setup | Protection observed at setup start |
|---|---|---|
| feature / setup branches | Development | Not applicable |
| `uat` | Staging and current pull-request base | `protected: false` |
| `main` | Default branch. Stays README-only until one reviewed `uat` to `main` pull request | `protected: false` |

At setup start, `main` and `uat` were the same commit `8b5db73` and each contained only `README.md`.

## Intended flow

1. Change on a non-default branch built from `uat`.
2. Open a pull request into `uat`.
3. Claude validates. Cursor does not self-validate.
4. An authorized identity merges. Cursor does not merge.
5. `main` stays README-only until one reviewed pull request from `uat` to `main`.
6. After that path opens, `main` changes only through an approved pull request. Direct pushes to `main` are not authorized.
7. Release and deploy stay founder-gated. This setup does not release or deploy.

## Public repository

This repository is public. GitHub can enforce branch protection and required reviews at $0. Live protection settings belong in the external setup report. Documentation is not protection.
