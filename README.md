**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Getting started

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). Run project commands from the repository root.

## Validate a GEDCOM file

Use Cognation to find problems in a family tree before sharing it or
importing it into another application. Validation leaves your file unchanged.

Replace `family.ged` with the path to your file.

```sh
blood run -- validate family.ged
```

Keep linked images alongside the file in their original folders so
Cognation can check crop boundaries. Validation works offline and
doesn’t fetch remote media.

Use `validate --details family.ged` to see recommendations and any checks
that need more evidence, such as a crop whose image is unavailable.
Neither a warning nor an unverified check makes a file invalid.

If Cognation finds a problem, use the reported location and explanation
to correct it, then run validation again. For example, if a family refers
to a missing individual, check whether the reference is wrong or the
individual was left out of the export.

A successful result means your file passed Cognation’s
[GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
checks. It cannot guarantee full conformance or the historical accuracy
of the family tree.

## Contributing

If you’re changing Cognation, the [contributor guide](CONTRIBUTING.md)
explains how to run the project’s test suite and write tests against the
GEDCOM specification.
