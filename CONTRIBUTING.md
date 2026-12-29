# Contributing to Cognation

## Organization

Group code by responsibility. Put tests in separate files beside the code
they exercise. Production builds should succeed without test code.

Place test helpers with the component they depend on. Share a helper
only when it works independently of that component.

Group variations of the same rule in one test. Use separate tests for
distinct requirements, such as detecting an error and reporting its
location.

## Documentation

Explain what readers can accomplish, how to interpret the result and what
to do next.

Document each topic in one place and link to it from other guides. When
code or configuration already defines a value, link to its source. Leave
exact messages, test counts and implementation details in the code and
tests that define them.

Prefer clearer names and simpler code. Reserve comments for constraints,
decisions or public guarantees that readers cannot infer from the code.

## Testing

### Test GEDCOM rules

Derive expected results from the
[specification for the version under test](README.md#supported-gedcom-versions).
Identify the rule in the test name, a comment or the failure report.

Generate cases from machine-readable declarations when available. This
lets tests catch entries missing from Cognation’s tables. For rules
expressed in prose, cite the relevant section and use small examples
that differ only in the condition under test.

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

### Run the checks

After [setup](README.md#getting-started), run the
[pull request checks](.github/workflows/pull-request.yml) for each
affected package. The workflow lists the commands and working directories.

For offline testing, run the GEDCOM tests once with internet access and
`curl` to cache verified reference data in `gedcom/testdata/`. You can
copy that directory from another checkout of the same revision. If
verification fails, restore a trusted copy or rerun online. The affected
rules remain untested until verification succeeds.

### Review changes to reference data

Cognation’s [GEDCOM specification drift workflow](.github/workflows/gedcom.yml)
checks for changes to GEDCOM 7 and IANA registrations. Read the run
summary before updating the [release pin](gedcom/v7/release.blood).
A passing run can still list previously reported changes that need review.
