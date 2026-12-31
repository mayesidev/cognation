# Cognation <img src="assets/logo.svg" width="40" height="40" align="top" alt="">

A noun meaning kinship by blood or common descent.

It is also a toolkit for maintaining genealogical trees, written in
[Blood](https://blood-lang.org/).

## Getting started

Download the archive for your computer. Until the first release is
published, [build from source](#building-from-source).

| Platform | Download |
| --- | --- |
| Linux x86-64 with glibc 2.34+ | [Linux x86-64](https://github.com/mayesidev/cognation/releases/latest/download/cognation-linux-x86_64.tar.gz) |
| Linux ARM64 with glibc 2.34+ | [Linux ARM64](https://github.com/mayesidev/cognation/releases/latest/download/cognation-linux-arm64.tar.gz) |
| macOS 15+ on Apple silicon | [macOS ARM64](https://github.com/mayesidev/cognation/releases/latest/download/cognation-macos-arm64.tar.gz) |
| Windows 10 or 11 on x86-64 (experimental) | [Windows ZIP](https://github.com/mayesidev/cognation/releases/latest/download/cognation-windows-x86_64.zip) |

<details>
<summary>Verify your download (optional)</summary>

Use the [GitHub CLI](https://cli.github.com/) to check that Cognation’s
release workflow built the archive from `main`. Replace the filename
with the one you downloaded.

```sh
gh attestation verify cognation-linux-x86_64.tar.gz --repo mayesidev/cognation --signer-workflow mayesidev/cognation/.github/workflows/checks.yml --source-ref refs/heads/main
```

</details>

Extract the archive and open a terminal in the extracted folder.
Replace `family.ged` with the path to your file. On Windows, use
`.\cognation.exe` in PowerShell where the examples use `./cognation`.
If Windows reports a missing `VCRUNTIME140.dll`, install Microsoft's
[x64 Visual C++ Redistributable](https://aka.ms/vc14/vc_redist.x64.exe).

```sh
./cognation validate family.ged
```

Run `./cognation --version` to identify a release. Local source builds
report `dev`.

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

## Validate a GEDCOM file or GEDZIP archive

Cognation checks a file’s structure against the specification for its
[declared GEDCOM version](#supported-gedcom-versions).
For [GEDZIP archives](#gedzip-validation), it also checks the archive
layout and media references.

Validation runs offline and leaves your file unchanged.
Cognation doesn’t verify the historical accuracy of the genealogical data.

The [validation command](#getting-started) accepts both `.ged` and `.gdz` files.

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
