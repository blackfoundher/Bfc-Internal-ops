# GIT-04 public exception

Policy: BFC-ENG-POL-003 GIT-04.  
Recorded: 2026-12-19.  
Grade: none. This record is not a Pass.

## Decision used

The founder directed that `blackfoundher/Bfc-Internal-ops` is public and that this repository replaces `bfc-Internal-main` for the build. Visibility is not changed by this setup.

Policy GIT-04 is private by default. Public visibility needs the safeguards below.

## Required safeguards

1. Written rule: no internal docs, keys, or client data go in this repository.
2. Secret scanning.
3. A check that blocks `.env` files.
4. A review in 90 days.

## Review

- Opened: 2026-12-19
- Review date: **2027-03-19**
- Reviewer: founder, with Claude validation after Cursor reports setup complete

## Limits

This record does not authorize merge, release, deploy, spend, or a visibility change. Cursor does not self-validate.
