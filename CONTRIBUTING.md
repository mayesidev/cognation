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

## Releases

Use Conventional Commits. A `fix:` or `perf:` triggers a patch release,
`feat:` triggers a minor release, and `!` before the colon or a
`BREAKING CHANGE:` footer triggers a major release. The largest change
since the last stable tag wins. Documentation, tests and CI changes
alone skip publication.

Review the proposed version and notes in the **Checks and releases**
run summary. To publish, run that workflow on `main` with **Publish the
release from main** selected. Leave it unchecked for a dry run.

The first release is `v0.1.0`. After that, CI computes the next version
from the latest reachable `vX.Y.Z` tag. It sets the version in the build
copy of `package.blood` and tags the tested commit when it publishes the
archive to GitHub Releases. Source builds are unversioned.
