**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Getting started

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). From the repository root, run
`blood pkg fetch` to download the [pinned dependencies](package.lock).

## Validate a GEDCOM file or GEDZIP archive

Check a family tree before sharing it or importing it into another
application. Validation works offline, leaves your file unchanged and
doesn’t fetch remote media.

From the repository root, run the command for your file type, replacing
the example filename with the path to your file.

```sh
blood run -- validate family.ged
blood run -- validate family.gdz
```

Use the reported locations to correct errors, then validate again. Fixing
a record or an ambiguous reference can let other checks run. Add
`--details` before the filename to see warnings and checks that need more
evidence. Neither makes the file invalid.

Passing Cognation’s
[GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
checks doesn’t guarantee full conformance or historical accuracy. For
newer minor releases, Cognation applies the rules it knows and flags the
version as unverified.

### Checking a GEDZIP archive

Cognation checks the [GEDZIP archive](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip)
and the `gedcom.ged` file at its root without extracting files. Line
numbers refer to `gedcom.ged`.

If a local file is missing, include it in the archive and match the path
and capitalization in the dataset. For example, `FILE media/Jo%20Lee.jpg`
requires an entry named `media/Jo Lee.jpg`. A file beside the archive
won’t satisfy the reference.

If Cognation can’t read the archive, validation is incomplete. For
encryption or compression errors, export an unencrypted copy using Store
or Deflate. If the archive exceeds a size or entry limit, try a smaller
export.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
