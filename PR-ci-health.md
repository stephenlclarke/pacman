# Pull Request

## Summary

Refresh the existing SonarCloud repository secret from the validated credential. Add an early authentication check and exact-commit scan versions. Use the macOS 26 ARM64 runner and cancel superseded branch runs without cancelling tags. Scope workflow badges to main pushes and replace two redundant closures with method references.

## Type Of Change

- [x] Bug fix
- [x] Documentation update
- [x] Maintenance or workflow update

## Motivation And Context

See ISSUE-ci-health.md. Fix the failed checks rather than hiding their badges.

## Testing

- [x] Four focused maze tests pass.
- [x] Workflow, Markdown and whitespace checks pass.
- [x] SonarCloud authentication and JRE metadata access validated with the refreshed credential.
- [x] Previous version new-code baseline verified.

Native workflow and scan results are verified on GitHub before completion. Credential values are never written to source or logs.

## Contributor Checklist

- [x] Focused change with Conventional Commits.
- [x] Signed commit.
- [x] No secrets included.
