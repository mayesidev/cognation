# Cognation

A noun meaning kinship by blood or common descent.

It is also a toolkit for maintaining genealogical trees, written in
[Blood](https://blood-lang.org/).

## Running from source

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). From the repository root, run
`blood pkg fetch` to download the [pinned dependencies](package.lock).

## Validate a GEDCOM file or GEDZIP archive

Run this command from the repository root, replacing `family.ged` with
the path to your `.ged` or `.gdz` file.

```sh
blood run -- validate family.ged
```

Cognation checks the data against the specification for the
[GEDCOM version declared in the file](#supported-gedcom-versions).
For `.gdz` files, it also checks the [GEDZIP requirements](#gedzip-validation).

A file passes when validation completes without errors.
Cognation doesn’t verify the historical accuracy of the genealogical data.

Validation works offline, leaves your file unchanged and doesn’t fetch
remote media.

Add `--details` before the filename to see warnings and checks that need
more evidence. Neither makes the file invalid.

Cognation reports error locations when available. Some checks need a
readable record or an unambiguous reference before they can run.

### Supported GEDCOM versions

Cognation supports
[GEDCOM 5.5.1](https://gedcom.io/specifications/ged551-with-inline-errata.html)
and [GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html).
For newer 7.x minor releases, it applies the rules from the
[reviewed release](gedcom/v7/release.blood) and flags the version as
unverified.

Cognation’s [specification drift workflow](.github/workflows/gedcom.yml)
checks for changes to GEDCOM 7 and IANA registrations. Even when a run
passes, its summary can list GEDCOM changes still awaiting review.

### GEDZIP validation

[GEDZIP](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip)
requires GEDCOM 7. Line numbers refer to `gedcom.ged` at the archive root.

Media paths inside the archive are case-sensitive.
For example, `FILE media/Jo%20Lee.jpg` refers to `media/Jo Lee.jpg`.

Cognation reports the archive as unverified if it uses an unsupported
ZIP feature or exceeds a size or entry limit.

## Contributing

See the [contributor guide](CONTRIBUTING.md).
