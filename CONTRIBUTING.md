# Contributing to Cognation

## Test against the GEDCOM specification

**The specification determines the expected result.** Run Cognation to
observe the actual result. Before submitting a test, ask whether it would
still catch the defect if Cognation omitted a rule or interpreted it
incorrectly.

Identify the rule in the test name, a comment or the failure report so
another contributor can verify the expectation.

- For rules published as machine-readable declarations, use the declarations
  from the GEDCOM release pinned by the project. Choosing cases solely from
  Cognation’s own tables would hide missing entries.
- For rules expressed in prose, cite the relevant section of the
  [specification](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html).
  Use small examples that differ only in the condition under test.

For example, if a declaration requires one or more child structures,
an otherwise valid record must fail with none and pass with one or two.
The expected results stay the same even if Cognation mistakenly treats
the child as optional.

## Keep failures independent

- Group variations of the same rule together. Add a separate test when it
  covers a distinct requirement, such as helping a user locate an error.
- Check that invalid input fails for the intended reason. A malformed
  header could otherwise make a test for a broken reference pass.
- Exercise every variation even when an earlier case fails. Report the
  affected rule once and retain enough detail to reproduce each failure.
- If a shared problem blocks several checks, report it once and exercise
  the affected rules in isolation where possible. A successful isolated
  check must leave the original failure visible.

## Run the checks

Use the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). Run both checks from the repository root.

```sh
blood check
blood test
```

To work offline, run the tests once with internet access and `curl`
available. This caches verified GEDCOM declarations locally. For another
offline checkout of the same revision, copy the `testdata` directory
unchanged. Keep downloaded declarations out of version control.

If the tests cannot verify the declarations, restore a trusted copy or
rerun with internet access. A failure to obtain the reference data leaves
the affected rules untested.

## Keep documentation useful

Explain what readers can accomplish, how to interpret the result and what
to do next. Link to the source of a version or setting when readers need
it. Leave exact messages, test counts and implementation details in the
code and tests that define them.
