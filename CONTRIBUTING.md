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
a `BREAKING CHANGE:` footer after a blank line.

CI checks incoming non-merge commits and the PR title. Match the title
to the [largest change](#releases), using `!` for any breaking change.
Keep that title when squashing. To check both locally, run
`blood run tools/release -- check origin/main..HEAD "feat: your title"`.

## Releases

After `v0.1.0`, the largest change since the highest published stable
release on this branch determines the next version.

| Commit | Version change |
| --- | --- |
| Breaking change of any type | Minor before 1.0, major thereafter |
| `feat` | Minor |
| `fix`, `perf`, `revert` | Patch |
| `build`, `chore`, `ci`, `docs`, `refactor`, `style`, `test` | None |

Run [Checks and releases](https://github.com/mayesidev/cognation/actions/workflows/checks.yml)
on `main` to preview the version and notes in the run summary. To publish,
run it again with **Publish the release from main** selected.

If publication stops midway, rerun the original workflow at the same
commit. It can resume its own draft and reuse a matching tag. It refuses
to move a tag or replace a published release.
