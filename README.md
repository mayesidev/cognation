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
A file can pass with warnings or unverified checks.

Use the reported locations to correct errors, then validate again. Some
checks need a readable record or an unambiguous reference before they
can run.

Passing Cognation’s
[GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
checks doesn’t guarantee full conformance or historical accuracy. For
newer minor releases, Cognation applies the rules it knows and flags the
version as unverified.

### Troubleshoot a GEDZIP archive

You can check a [GEDZIP archive](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip)
without unpacking it.

```sh
blood run -- validate --details family.gdz
```

Line numbers refer to `gedcom.ged` at the archive root. For missing media,
compare the reported path with the name inside the archive, including
capitalization. For example, `FILE media/Jo%20Lee.jpg` requires an entry
named `media/Jo Lee.jpg`.

If the whole archive is unverified, validation didn’t finish. Export a
copy with encryption or unsupported compression turned off, then try
again. If the archive exceeded a size or entry limit, try a smaller export.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
