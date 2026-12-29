**Cognation** is kinship by blood.

It’s also a toolkit for validating and visualizing family tree data in GEDCOM format. Written in [Blood](https://blood-lang.org/).

## Running from source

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

A file passes when Cognation finds no violations of the applicable rules.
Cognation doesn’t verify the historical accuracy of the family tree.

Validation works offline and doesn’t fetch remote media. Add `--details`
before the filename to see warnings and checks that need more evidence.
Neither makes the file invalid.

Use the reported locations to correct errors, then validate again. Some
checks need a readable record or an unambiguous reference before they
can run.

### Supported GEDCOM versions

Cognation uses the version declared in a `.ged` file to select the
[GEDCOM 5.5.1](https://gedcom.io/specifications/ged551-with-inline-errata.html)
or [GEDCOM 7](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html)
rules. For newer 7.x minor releases, it applies the rules from the
[reviewed release](gedcom/v7/release.blood) and flags the version as
unverified.

Cognation’s [specification drift workflow](.github/workflows/gedcom.yml)
checks for changes to GEDCOM 7 and IANA registrations. Even when a run
passes, its summary can list GEDCOM changes still awaiting review.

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

See the [contributor guide](CONTRIBUTING.md).
