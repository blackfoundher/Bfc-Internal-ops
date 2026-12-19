# Restore runbook

Policy: BFC-ENG-POL-003 GIT-18. This runbook is a procedure. It is not a Pass grade.

## Scope

Restore `blackfoundher/Bfc-Internal-ops` from GitHub, which is the code remote.

## Restore from GitHub

```bash
git clone https://github.com/blackfoundher/Bfc-Internal-ops.git
cd Bfc-Internal-ops
git fetch --all --tags
git checkout main
git log -1 --oneline
```

To restore a known good commit without rewriting published history:

```bash
git checkout -b restore/BFC-ENG-POL-003-<short-sha> <good-sha>
```

Open a pull request from that branch. Do not force-push `main`.

## If a secret was committed

1. Stop using the exposed credential.
2. Rotate it in the system that issued it.
3. Remove the file in a new commit on a branch.
4. Ask the founder before any history rewrite.

## What this runbook does not authorize

Deploy, release, visibility change, or parent-task closure.
