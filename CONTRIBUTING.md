# Contributing to Cognation

## Organization

Group code by responsibility. Share helpers only when they work
independently of the component that defines them.

Put tests beside the code they exercise in separate files that
production builds can omit.

## Documentation

Make intent clear through names and structure. Comment only when the
code cannot express why a decision is necessary.

Write for the reader’s task. Document each topic once and link to it
wherever else it’s needed.

## Testing

Group test cases by requirement. For example, test error detection
separately from error reporting.

### Derive tests from the GEDCOM specification

Use the [specification for the version under test](README.md#supported-gedcom-versions)
to choose test cases and determine expected results. Tests based on
Cognation’s implementation can repeat its mistakes.

Generate cases directly from machine-readable declarations when available.
For rules expressed in prose, cite the relevant section and vary only
the condition under test.

Identify the rule in the test name or failure report.

### Verify what the test catches

Exercise the entry point responsible for enforcing the rule. A helper
can work correctly even when the validator never calls it.

Check that invalid input fails for the intended reason. A test for a
broken reference should fail if the only error is a malformed header.

If in doubt, temporarily disable the rule. Confirm that the intended
test fails and unrelated tests still pass, then undo the change.

### Report failures

Run every variation even if an earlier case fails. Report each failed
rule once and include enough detail to reproduce each failing case.

If a shared problem blocks several tests, report it once and exercise
the affected rules in isolation where possible. Preserve the original
failure even if the isolated tests pass.

### Test offline

Before going offline, run the GEDCOM tests once with internet access and
`curl` to cache verified reference data in `gedcom/testdata/`. You can
copy that directory from another checkout of the same revision. If
verification fails, restore a trusted copy or rerun online. The affected
rules remain untested until verification succeeds.

## Commits and releases

Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/#examples)
with lowercase types. Match the PR title to the largest [SemVer](https://semver.org/)
change in the PR and keep it when squashing.

- Breaking changes (`!` in the title) bump the minor version before 1.0 and the major version thereafter.
- `feat` bumps the minor version. `fix`, `perf` and `revert` bump the patch version.
- Nonbreaking `build`, `chore`, `ci`, `docs`, `refactor`, `style` and `test` commits leave the version unchanged.

Check locally with `blood run tools/release -- check origin/main..HEAD "<PR title>"`.

[Preview or publish](https://github.com/mayesidev/cognation/actions/workflows/checks.yml)
from `main`. If interrupted, retry the original run.
