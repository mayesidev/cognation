# Contributing to Cognation

## Write tests from the GEDCOM specification

**Derive expected results from the GEDCOM specification.** Use Cognation’s
parser, schema tables and validator to observe actual behavior. A mistake
in the implementation must be able to make the test fail.

Start with the rule you want to cover. Identify its source in the test
name, a comment or the failure report.

- **Published declarations.** Use the [pinned release assets](testdata/gedcom-7.0.18/README.md)
  to determine which structures, payloads, cardinalities and enumeration
  values to exercise. Read them independently of the production tables,
  as in [the schema tests](schema_tests.blood). Iterating only over
  Cognation’s tables can hide a missing entry.
- **Rules stated in prose.** Cite the relevant section of the
  [GEDCOM specification](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
  and write small examples that distinguish valid from invalid input.
  For example, the [translation tests](validation_tests.blood) cover
  `LANG` alone, `MIME` alone, both together and neither.

The release declares `{1:M}` for `FILE` under `record-OBJE`.
The [cardinality suite](conformance_tests.blood) builds otherwise valid
documents with zero, one and two `FILE` children. The declaration tells us
to reject zero and accept one and two. If Cognation accidentally marks
`FILE` as optional, the case with zero children must still expect rejection.

## Keep failures independent

- Extend the suite that already covers the rule. Add a separate test when
  it checks a distinct requirement, such as how the CLI reports an error.
- For invalid input, check that the intended rule caused the rejection.
  Check the location and reason when available. An unrelated header error
  can make a test that accepts any rejection pass by accident.
- Run every variation of a rule before reporting failures. Use the
  [report helpers](report_tests.blood) to group discrepancies under one
  rule while retaining the inputs that failed.
- If a shared error blocks several checks, report it once per suite and
  exercise the affected rules in isolation where possible. Keep the shared
  error visible even when the isolated checks pass.

## Run the checks

From the repository root, run the following with [Blood](https://blood-lang.org/)
0.0.22 installed.

```sh
blood check
blood test
```

The first run uses `curl` to download and verify the GEDCOM declarations.
Later runs can use the local cache offline. Use `blood test -k 7.0.18` to
run just the four declaration suites while working on those rules.
