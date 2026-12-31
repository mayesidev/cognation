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

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/#examples)
with the [lowercase types below](#releases). Match the PR title to the
largest change, using `!` for breaking changes. Keep the title when squashing.

Check incoming non-merge commits and the PR title locally with
`blood run tools/release -- check origin/main..HEAD "<PR title>"`.

## Releases

Cognation follows [Semantic Versioning](https://semver.org/), starting
at `v0.1.0`. The largest change since the highest published stable
version on this branch determines the next release.

| Commit | Version change |
| --- | --- |
| Breaking change of any type | Minor before 1.0, major thereafter |
| `feat` | Minor |
| `fix`, `perf`, `revert` | Patch |
| `build`, `chore`, `ci`, `docs`, `refactor`, `style`, `test` | None |

Run [Checks and releases](https://github.com/mayesidev/cognation/actions/workflows/checks.yml)
on `main` to preview the version and notes. Select **Publish the release
from main** to publish. If publication stops midway, retry the original
run at the same commit.
