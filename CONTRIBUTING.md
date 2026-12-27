# Contributing to Cognation

## Development

Use Blood’s built-in guides for the version you have installed.

- `blood guide` introduces the language and its core rules.
- `blood guide std` shows function signatures for common standard library APIs.
- `blood guide list` lists all available topics.

### File organization

Group code by responsibility. Keep tests in separate files beside the
code they exercise.

Keep version-specific rules, tests and fixtures in the [GEDCOM 5.5.1](gedcom/v5.5.1/)
or [GEDCOM 7](gedcom/v7/) directory. Put code shared by both versions
directly in [gedcom/](gedcom/).

Keep test helpers with the component they depend on. Share them only
when they work independently of that component. Production builds should
succeed without any test code.

## Testing

### Run the tests

After [setup](README.md#getting-started), run `blood check`, `blood lint`
and `blood test` in each affected package’s directory. If dependencies
are missing, repeat the fetch step in that directory first.

If a [pull request check](.github/workflows/pull-request.yml) fails, open
the job log and rerun the failing command in the affected package. To
verify that Cognation builds without test code, run `blood build --release`
from the repository root.

### Work offline

Before working offline, run the GEDCOM tests once with internet access
and `curl`. This caches verified GEDCOM declarations locally. For another
offline checkout of the same revision, copy `gedcom/testdata/` to the
same location. Keep downloaded declarations out of version control.

If the tests cannot verify the declarations, restore a trusted copy or
rerun with internet access. A failure to obtain the reference data leaves
the affected rules untested.

### Test against the GEDCOM specification

**The specification determines the expected result.** Test each rule
through the entry point responsible for enforcing it. A helper can
apply a rule correctly even when the validator never calls it.

For GEDCOM 7, use the [published specification](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
and the [reviewed release](gedcom/v7/release.blood). For GEDCOM 5.5.1, use
the [standard with inline errata](https://gedcom.io/specifications/ged551-with-inline-errata.html).
Cite the section, printed page or grammar rule in the test name, a
comment or the failure report so another contributor can verify the
expectation.

- When a machine-readable declaration exists, derive cases directly from
  it. Choosing cases solely from Cognation’s own tables would hide missing
  entries.
- For rules expressed in prose, cite the relevant section. Use small
  examples that differ only in the condition under test.

For GEDCOM 5.5.1, take the occurrence limits in the
[structure examples](gedcom/v5.5.1/schema_tests.blood) from chapter 2.
Use Appendix A with the errata to check which tags are forbidden in
each context. Test [field values](gedcom/v5.5.1/test-utils/fixtures.blood)
in complete documents so a missing check is visible.

For example, if a declaration requires one or more child structures,
an otherwise valid record must fail with none and pass with one or two.
The expected results stay the same even if Cognation mistakenly treats
the child as optional.

Treat a mandatory violation as an error. Keep recommendations separate
from errors, and report missing evidence when a check depends on data
that is unavailable.

Use the [upstream workflow](.github/workflows/gedcom.yml) to review GEDCOM 7
changes or refresh IANA registrations. A new GEDCOM change fails the run
once. Later runs can pass while the change still needs review. Read the
run summary before updating the release pin.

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
- If you're unsure whether a test would catch a defect, try temporarily
  skipping or misapplying the rule. Confirm that the intended test fails
  and unrelated tests still pass, then undo the temporary change.

## Documentation

### Code comments

Prefer clearer names and simpler code. Reserve comments for constraints,
decisions or public guarantees that readers cannot infer from the code.

### Describe outcomes

Explain what readers can accomplish, how to interpret the result and what
to do next.

### Keep one source of truth

Document each topic in one place and link to it from other guides. When
code or configuration already defines a value, link to its source. Leave
exact messages, test counts and implementation details in the code and
tests that define them.
