# Weekly drift check

Policy: BFC-ENG-POL-003 GIT-28.

`scripts/weekly-drift-report.sh` reads the live GitHub API and writes a markdown snapshot. `.github/workflows/weekly-drift-report.yml` runs that script.

The Monday schedule runs from the default branch. Until the workflow is on `main`, the schedule cannot fire.

This check does not change visibility, permissions, or branch rules. It is not a Pass grade.
