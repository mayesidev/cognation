**Cognation** is a toolkit for validating and visualizing GEDCOM files. Written in Blood.

## Validate a GEDCOM file

With [Blood](https://blood-lang.org/) 0.0.22 installed, run the following from the repository root.

```sh
blood run -- validate family.ged
```

For repeated use, run `blood build` and then `./cognation validate family.ged`.
The validator reads the file without changing it. It stops at the first problem
it detects and writes the filename, line number and explanation to standard
error. Invalid UTF-8 is reported by byte offset.

```text
family.ged:12: unresolved pointer @I5@
```

| Exit code | Meaning |
| --- | --- |
| 0 | All implemented checks passed |
| 1 | Invalid data |
| 2 | Incorrect usage or an I/O failure |

## Current coverage

Cognation targets [FamilySearch GEDCOM 7.0](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
and accepts version declarations of `7.0` or `7.0.x`. It checks line syntax,
nesting, the header and trailer, standard tag placement and cardinality,
record pointers and required links back from individuals to families. It also
checks common values including names, enumerations, dates, ages and coordinates.

Passing these checks does not establish full conformance. Extension meanings,
calendar-specific edge cases, language and media types, URI and file path
rules, and some cross-record constraints still need work. GEDZIP archives
and website generation are not yet supported.

## Tests

Run `blood test` from the repository root. The first run needs `curl` and
internet access to download five declarations from the [GEDCOM v7.0.18 release](https://github.com/FamilySearch/GEDCOM/releases/tag/v7.0.18).
The tests verify each file’s SHA-256 digest and [cache the files locally](testdata/gedcom-7.0.18/README.md)
for offline use. Building and running the validator requires no downloads.

See the [contributor guide](CONTRIBUTING.md) for how to write tests against
the GEDCOM specification.
