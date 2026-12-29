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

Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).
Start with a lowercase type, an optional scope in parentheses, then a
colon, a space and a description.

```text
feat(cli): convert GEDCOM 5.5.1 files to GEDCOM 7
fix: reject duplicate ZIP entries
feat(cli)!: require an output path for conversion
```

Use `!` before the colon for a breaking change or explain the change in
a `BREAKING CHANGE:` footer after a blank line. Keep the same format
when editing a squash commit.

The release build checks incoming non-merge commits only. To check your
branch locally from the repository root, run
`blood run tools/release -- check origin/main..HEAD`.

## Releases

The largest change since the last stable tag determines the release.

| Commit | Version change |
| --- | --- |
| Breaking change of any type | Major |
| `feat` | Minor |
| `fix`, `perf`, `revert` | Patch |
| `build`, `chore`, `ci`, `docs`, `refactor`, `style`, `test` | None |

Review the proposed version and notes in the **Checks and releases**
run summary. To publish, run that workflow on `main` with **Publish the
release from main** selected. Leave it unchecked for a dry run.

The first release is `v0.1.0`. After that, CI computes the next version
from the latest reachable `vX.Y.Z` tag. It sets the version in the build
copy of `package.blood` and tags the tested commit when it publishes the
archive to GitHub Releases. Source builds are unversioned.
