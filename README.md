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

Choose a new filename for the converted tree. Keep it in the same directory
as the original so relative links to photos and other media still work.

```sh
blood run -- convert family.ged family-7.ged
```

Cognation validates the input, applies the [FamilySearch migration
guide](https://gedcom.io/migrate/) and checks the generated GEDCOM 7.0
file before saving it as UTF-8. It leaves the original untouched and
refuses to overwrite an existing file. It doesn't copy or fetch media.

Review messages on standard error refer to **lines in the original file**.
They explain what changed and what to check, such as a dual year or a
name with several possible interpretations. Some information, including
obsolete submission instructions, can only be carried over as extensions.
Other applications may ignore those extensions.

If either validation fails or a link cannot be preserved, Cognation
reports the problem and writes no file. Correct the source or export a
new copy, then retry. A successful conversion can still have items to
review before sharing the result.

## Contributing

See the [contributor guide](CONTRIBUTING.md).
