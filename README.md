# Cognation <img src="assets/logo.svg" width="40" height="40" align="top" alt="">

A noun meaning kinship by blood or common descent.

It is also a toolkit for maintaining genealogical trees, written in
[Blood](https://blood-lang.org/).

## Getting started

Download and extract the [latest release](https://github.com/mayesidev/cognation/releases/latest)
or [build from source](#building-from-source). In the Cognation folder,
replace `family.ged` with the path to your `.ged` or `.gdz` file.

```sh
./cognation validate family.ged
```

- Linux x86-64 or ARM64 with glibc 2.34 or later
- macOS 15 or later on Apple silicon
- Windows x86-64 (experimental, tested only on Server 2025). If `VCRUNTIME140.dll`
  is missing, install the [x64 Visual C++ Redistributable](https://aka.ms/vc14/vc_redist.x64.exe).

### Building from source

Activate [mise](https://mise.jdx.dev/getting-started.html). On Linux, install
the build tools and glibc headers (`build-essential` on Debian and Ubuntu).
Run these commands from the repository root.

```sh
mise trust
mise install
blood pkg fetch
blood build --release
```

For a clean checkout of a release tag, replace the last command with
`blood run tools/release -- build` to embed the version.

## Validate a GEDCOM file or GEDZIP archive

Cognation checks a file’s structure against the specification for its
[declared GEDCOM version](#supported-gedcom-versions).
For [GEDZIP archives](#gedzip-validation), it also checks the archive
layout and media references.

Validation runs offline and leaves your file unchanged.
Cognation doesn’t verify the historical accuracy of the genealogical data.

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

```sh
./cognation convert family.ged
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
