**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Getting started

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood).

## Validate a GEDCOM file

Use Cognation to find problems in a family tree before sharing it or
importing it into another application. Validation leaves your file unchanged.

Run this command from the repository root, replacing `family.ged` with
the path to your file.

```sh
blood run -- validate family.ged
```

Validation works offline and doesn’t fetch remote media. Add `--details`
before the filename to see warnings and checks that need more evidence.
Neither makes the file invalid.

If Cognation finds a problem, use the reported location and explanation
to correct it, then run validation again. For example, if a family refers
to a missing individual, check whether the reference is wrong or the
individual was left out of the export.

Passing Cognation’s
[GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
checks doesn’t guarantee full conformance or historical accuracy. For
newer minor releases, Cognation applies the rules it knows and flags the
version as unverified.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
