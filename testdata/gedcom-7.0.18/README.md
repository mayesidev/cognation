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

Run `blood test -k 7.0.18` from the repository root. The schema tests compare
the production lookups with the TSVs. The conformance tests build complete
GEDCOM documents from the declarations and pass them to `validate`. Each
parent and child pair is exercised with zero, one and two occurrences.
For example, a declared `{1:M}` requires rejection of zero and acceptance
of both one and two. Each enumeration is tested in its declared context.

These cases use one reachable path per parent type. Rules expressed only
in prose, such as the requirement for a language or media type on a note
translation, need separate examples in the ordinary test suite.
