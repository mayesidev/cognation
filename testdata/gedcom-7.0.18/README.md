# FamilySearch GEDCOM 7.0.18 test inputs

The tests read five TSV assets from the [FamilySearch GEDCOM v7.0.18 release](https://github.com/FamilySearch/GEDCOM/releases/tag/v7.0.18).
The [test helper](../../fixtures_tests.blood) pins the release and the
SHA-256 digest of each asset. Git ignores the downloaded files in this directory.

Run `blood test -k 7.0.18` once with `curl` and internet access to populate
the cache. Each suite verifies its inputs before reading the declarations.
Missing or damaged files are downloaded again. A failed download or checksum
mismatch fails the suite and leaves the previous cache entry untouched.

For an offline checkout, copy the five cached TSV files into this directory
without changing line endings or empty columns. See [NOTICE](../../NOTICE)
and the [Apache 2.0 license](../../LICENSES/Apache-2.0.txt).

## Reading the test results

Blood counts the four suites below as four named tests. On failure each
suite also reports how many distinct specification rules it evaluated,
passed and failed.

| Suite | Unit counted in the report |
| --- | --- |
| Payload types | One structure type |
| Structure mappings | One root tag or parent and tag pair |
| Cardinality | One parent and child pair, covering zero, one and two occurrences |
| Enumerations | One structure’s set of permitted values, including rejection of unknown standard tokens |

The parser folds `CONT` lines into their preceding value, so parser tests
own continuation behavior. The full `blood test` run also covers prose
requirements, payload syntax, references, CLI output and the report itself.

The cardinality suite builds complete documents from the TSVs using one
reachable path per parent type. It always runs all three cases. For example,
`{1:M}` requires rejection of zero and acceptance of both one and two.
The enumeration suite exercises records directly so header errors cannot
prevent it from checking a value.

Each suite collects discrepancies before failing. When an unrelated error
prevents the validator from reaching a rule, the suite reports the shared
error and retries the rule in isolation using the production checks. The
shared error still fails the suite even if every isolated rule passes.
An end-to-end CLI test may also expose the same defect. Counts are per suite.
One software defect can violate several rules.
