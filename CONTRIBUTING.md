# Contributing to Cognation

## Development

Use Blood’s built-in guides for the version you have installed.

- `blood guide` introduces the language and its core rules.
- `blood guide std` shows function signatures for common standard library APIs.
- `blood guide list` lists all available topics.

### Where code belongs

Group code by the behavior it implements. For example, `gedcom/` determines
whether a reference is valid. `cli/` decides how to display the result and
which exit code to return.

## Testing

### Organize tests

Put test cases in `*_tests.blood` files beside the code they exercise.
Keep helpers in their own files, with their tests alongside them.

Choose a helper’s home by what it needs to know. A helper that builds
GEDCOM records belongs in `gedcom/test-utils/`, even when CLI tests use it.
Helpers that work across components, such as a checksum verifier, belong
in the root `test-utils/` directory.

When adding or moving a helper directory, check that
[package.blood](package.blood) marks it as test-only. Run `blood build`
to verify the CLI builds without test code.

### Run the tests

Complete the [setup](README.md#getting-started). After edits, run both commands.

1. `blood check` checks Cognation’s source code for compiler errors.
2. `blood test` runs Cognation’s automated tests to verify its behavior.

### Work offline

To work offline, run the tests once with internet access and `curl`
available. This caches verified GEDCOM declarations locally. For another
offline checkout of the same revision, copy `gedcom/testdata/` to the
same location. Keep downloaded declarations out of version control.

If the tests cannot verify the declarations, restore a trusted copy or
rerun with internet access. A failure to obtain the reference data leaves
the affected rules untested.

### Test against the GEDCOM specification

**The specification determines the expected result.** Run Cognation to
observe the actual result. Before submitting a test, ask whether it would
still catch the defect if Cognation omitted a rule or interpreted it
incorrectly.

Use the [GEDCOM release pinned by the tests](gedcom/test-utils/fixtures.blood).
Identify the rule in the test name, a comment or the failure report so
another contributor can verify the expectation.

- When a machine-readable declaration exists, derive cases directly from
  it. Choosing cases solely from Cognation’s own tables would hide missing
  entries.
- For rules expressed in prose, cite the relevant section. Use small
  examples that differ only in the condition under test.

For example, if a declaration requires one or more child structures,
an otherwise valid record must fail with none and pass with one or two.
The expected results stay the same even if Cognation mistakenly treats
the child as optional.

### Keep failures independent

- Group variations of the same rule together. Add a separate test when it
  covers a distinct requirement, such as helping a user locate an error.
- Check that invalid input fails for the intended reason. A malformed
  header could otherwise make a test for a broken reference pass.
- Exercise every variation even when an earlier case fails. Report the
  affected rule once and retain enough detail to reproduce each failure.
- If a shared problem blocks several tests, report it once and exercise
  the affected rules in isolation where possible. Keep the original
  failure visible even if the isolated tests pass.

## Documentation

### Describe outcomes

Explain what readers can accomplish, how to interpret the result and what
to do next.

### Keep one source of truth

Document each topic in one place and link to it from other guides. When
code or configuration already defines a value, link to its source. Leave
exact messages, test counts and implementation details in the code and
tests that define them.
