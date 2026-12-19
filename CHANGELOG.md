# CHANGELOG.md

All notable changes to this repository are recorded here. Versions follow `vMAJOR.MINOR.PATCH` when a release is authorized. No release has been published.

## Unreleased

### Setup baseline — BFC-ENG-POL-003

- Added public governance files, CODEOWNERS, ignore rules, and placeholder env example.
- Recorded the GIT-04 public exception safeguards: no internal docs, keys, or client data; secret scanning; `.env` block check; review on 2027-03-19.
- Added Professor X Code Gate workflow (tests, secret-pattern scan, `.env` block, policy lint). No deploy job.
- Documented branch model, recovery, retirement, access, evidence, and handoff.
- Added a weekly drift report script and workflow. The Monday schedule cannot run until that workflow is on `main`.

The initial commit `8b5db73` remains the repository root. History was not rewritten.
