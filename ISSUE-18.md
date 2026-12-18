# Restore CI Health

## Problem

SonarCloud fails during authentication before analysing the source. A queued macOS build holds later branch runs behind it. Workflow badges do not explicitly select pushes to main, and Sonar reports two redundant closures in maze parsing.

## Expected result

Authenticate with the current repository secret, run all native build jobs, cancel superseded branch work while preserving tagged releases, and report the current main checks in the README.
