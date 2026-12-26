**Cognation** is a toolkit for validating and visualizing GEDCOM files. Written in Blood.

The name comes from *cognation*, kinship through a common ancestor.
See [*cognation* in the American Heritage Dictionary](https://www.ahdictionary.com/word/search.html?q=cognation).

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
