# Cognation <img src="assets/logo.svg" width="40" height="40" align="top" alt="">

A noun meaning kinship by blood or common descent.

It is also a toolkit for maintaining genealogical trees, written in
[Blood](https://blood-lang.org/).

## Getting started

On Linux with an x86-64-v3 CPU and glibc, download the archive from
[GitHub Releases](https://github.com/mayesidev/cognation/releases).
Until the first release is published, [build from source](#building-from-source).

Run these commands in the directory containing `family.ged`.

```sh
curl -fLO https://github.com/mayesidev/cognation/releases/latest/download/cognation-linux-x86_64.tar.gz
tar -xzf cognation-linux-x86_64.tar.gz
./cognation-linux-x86_64/cognation validate family.ged
```

### Building from source

Install and activate [mise](https://mise.jdx.dev/getting-started.html)
in your shell. From the repository root, install the Blood and Clang
versions in [mise.toml](mise.toml) and fetch the [dependencies](package.lock).

```sh
mise trust
mise install
blood pkg fetch
blood build --release
```

For a source build, replace `./cognation-linux-x86_64/cognation` with
`./cognation` in the examples.

## Validate a GEDCOM file or GEDZIP archive

Cognation checks a file’s structure against the specification for its
[declared GEDCOM version](#supported-gedcom-versions).
For [GEDZIP archives](#gedzip-validation), it also checks the archive
layout and media references.

Validation runs offline and leaves your file unchanged.
Cognation doesn’t verify the historical accuracy of the genealogical data.

In the [validation example](#getting-started), replace `family.ged`
with the path to your `.ged` or `.gdz` file.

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

Cognation validates the [GEDCOM 5.5.1](#gedcom-551) input, then converts it
following FamilySearch’s guide, [Migrating v5.5.1 to v7.0](https://gedcom.io/migrate/).
It validates the resulting [GEDCOM 7](#gedcom-7) file before saving it.

### Usage

Replace `family.ged` with the path to your GEDCOM 5.5.1 file.

```sh
./cognation-linux-x86_64/cognation convert family.ged
```

By default, Cognation writes `family-v7.ged` beside `family.ged`.
To choose another name or directory, add an output path after the input
path. Relative media paths resolve from the new file’s directory.

### Results

Cognation won’t overwrite existing files. If validation or conversion
fails, it creates no output file.

Items marked `review` don’t prevent conversion. They identify lines in
the original file that need attention, including some legacy spellings
that `validate` rejects.

GEDCOM 7 source records can’t carry access restrictions. Cognation flags
new source records that may contain restricted information.

## Contributing

See the [contributor guide](CONTRIBUTING.md).
