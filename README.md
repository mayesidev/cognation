# Cognation

A noun meaning kinship by blood or common descent.

It is also a toolkit for maintaining genealogical trees, written in
[Blood](https://blood-lang.org/).

## Running from source

Install the [Blood](https://blood-lang.org/) toolchain specified in
[package.blood](package.blood). From the repository root, run
`blood pkg fetch` to download the [pinned dependencies](package.lock).

## Validate a GEDCOM file or GEDZIP archive

Cognation checks a file’s structure against the specification for its
[declared GEDCOM version](#supported-gedcom-versions).
For [GEDZIP archives](#gedzip-validation), it also checks the archive
layout and media references.

Validation runs offline and leaves your file unchanged.
Cognation doesn’t verify the historical accuracy of the genealogical data.

### Usage

Run this command from the repository root, replacing `family.ged` with
the path to your `.ged` or `.gdz` file.

```sh
blood run -- validate family.ged
```

### Results

A file passes when validation completes without structural errors.
Error reports include locations when available.

Add `--details` before the filename to see warnings and unverified checks.
These notices don’t affect the validation result.

### Supported GEDCOM versions

#### GEDCOM 5.5.1

Cognation uses the
[specification with inline errata](https://gedcom.io/specifications/ged551-with-inline-errata.html).

#### GEDCOM 7

Cognation validates files against the
[reviewed release](gedcom/v7/release.blood) of the
[GEDCOM 7 specification](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html).
For newer 7.x minor releases, it applies the same rules and flags the
version as unverified.

An [automated check](.github/workflows/gedcom.yml) flags changes to the
GEDCOM 7 specification for Cognation’s maintainers to review.

##### GEDZIP validation

[GEDZIP](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip)
is the archive format defined by GEDCOM 7. Line numbers refer to
`gedcom.ged` at the archive root.

If an unsupported ZIP feature or an archive limit prevents validation,
Cognation reports the entire archive as unverified.

## Convert GEDCOM 5.5.1 to GEDCOM 7

```sh
blood run -- convert family.ged family-7.ged
```

Cognation creates a validated GEDCOM 7 copy without overwriting existing
files. Keep both files in the same directory so relative media links
continue to work.

Conversion follows the [FamilySearch migration guide](https://gedcom.io/migrate/).
It accepts some legacy spellings that `validate` rejects and flags them
for review. Use the reported line numbers to check the original file.
Before sharing, check flagged sources for private information. GEDCOM 7
source records cannot carry access restrictions.

If validation or conversion fails, Cognation writes no file. Correct the
reported problems and try again.

## Contributing

See the [contributor guide](CONTRIBUTING.md).
