**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Getting started

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood), then run `blood pkg fetch` from the repository
root to download the pinned dependencies.

## Validate a GEDCOM file or GEDZIP archive

Use Cognation to find problems in a family tree before sharing it or
importing it into another application. Validation leaves your file unchanged.

From the repository root, run the command for your file type.

```sh
blood run -- validate family.ged
blood run -- validate family.gdz
```

For [GEDZIP](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip),
Cognation checks the archive and its root `gedcom.ged` without extracting
files. Line numbers refer to that dataset. If a local file is missing,
check the spelling and case of its name inside the archive. For example,
`FILE media/Jo%20Lee.jpg` requires an entry named `media/Jo Lee.jpg`.

Use an unencrypted archive with stored or Deflate-compressed entries.
If validation stops at a [ZIP reader limit](https://github.com/anomalyco/blood/tree/v0.0.23/pkg/zip#limits),
try a smaller export.

Validation works offline and doesn’t fetch remote media. Add `--details`
before the filename to see warnings and checks that need more evidence.
Neither makes the file invalid.

Use the reported locations to correct errors, then validate again. Some
checks need a readable record or an unambiguous reference before they
can run.

Passing Cognation’s
[GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
checks doesn’t guarantee full conformance or historical accuracy. For
newer minor releases, Cognation applies the rules it knows and flags the
version as unverified.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
