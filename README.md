**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Getting started

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). From the repository root, run
`blood pkg fetch` to download the [pinned dependencies](package.lock).

## Validate a GEDCOM file or GEDZIP archive

Use Cognation to find problems in a family tree before sharing it or
importing it into another application. Validation leaves your file unchanged.

Run this command from the repository root, replacing `family.ged` with
the path to your `.ged` or `.gdz` file.

```sh
blood run -- validate family.ged
```

Validation works offline and doesn’t fetch remote media. Add `--details`
before the filename to see warnings and checks that need more evidence.
Neither makes the file invalid.

Use the reported locations to correct errors, then validate again. Some
checks need a readable record or an unambiguous reference before they
can run.

Cognation reads `HEAD.GEDC.VERS` to choose the rules for a `.ged` file.
It supports [GEDCOM 5.5.1](https://gedcom.io/specifications/ged551-with-inline-errata.html)
and [GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html).
GEDZIP requires GEDCOM 7. For newer 7.x minor releases, Cognation applies
the rules it knows and flags the version as unverified. Passing these
checks doesn’t guarantee full conformance or historical accuracy.

### Troubleshoot a GEDCOM 5.5.1 file

If you see an encoding error, check that the export’s character set
matches `HEAD.CHAR`. Cognation reads ASCII, ANSEL, UTF-8 and UNICODE
(UTF-16). Line numbers count physical lines, including `CONC` and `CONT`.
For a missing field, look at the enclosing line. For example, if a
multimedia file lacks a format, add `FORM` under the reported `FILE`.

Use `--details` to spot values that may be cut short by software with
fixed-size fields. It also identifies checks that need outside evidence,
such as confirming a registered software identifier or interpreting a
custom tag.

### Troubleshoot a GEDZIP archive

For [GEDZIP](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip),
line numbers refer to `gedcom.ged` at the archive root. If media is missing,
check the path and capitalization inside the archive. For example,
`FILE media/Jo%20Lee.jpg` requires an entry named `media/Jo Lee.jpg`.

If the whole archive is unverified, validation didn’t finish. Export a
copy without the unsupported feature, or try a smaller export if the
archive exceeded a size or entry limit.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
