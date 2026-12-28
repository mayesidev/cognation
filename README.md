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

Cognation checks `.ged` files against
[GEDCOM 5.5.1](https://gedcom.io/specifications/ged551-with-inline-errata.html)
or [GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
based on the version declared in the file. For newer 7.x minor releases,
it applies the rules it knows and flags the version as unverified.

For a missing field, the line number points to the enclosing tag. For
5.5.1 encoding errors, check that `HEAD.CHAR` matches the file’s encoding.
Fix errors and validate again to run any previously blocked checks.

Passing these checks doesn’t guarantee full conformance or historical
accuracy.

### Troubleshoot a GEDZIP archive

[GEDZIP](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip)
requires GEDCOM 7. Line numbers refer to `gedcom.ged` at the archive root.
If media is missing, check the path and capitalization inside the archive.
For example, `FILE media/Jo%20Lee.jpg` requires an entry named
`media/Jo Lee.jpg`.

If the whole archive is unverified, validation didn’t finish. Export a
copy without the unsupported feature, or try a smaller export if the
archive exceeded a size or entry limit.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
