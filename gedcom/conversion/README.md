# Reviewing a GEDCOM 7 conversion

Cognation follows the [FamilySearch migration guide](https://gedcom.io/migrate/).
Use the reported lines to check the original file. Other applications may
ignore extensions such as `_SUBN` (submission instructions).

## When the original fails validation

Only `convert` accepts these [legacy forms](compatibility.blood), with a
review message. Other input errors prevent conversion.

| Input | What to check |
| --- | --- |
| Nonblank `SEX` of 1–7 characters | An initial M, F or X gives that code regardless of case. Other values become U. |
| Individual `WAC` | Verify the `INIL` ordinance. Its details must follow the 5.5.1 endowment rules. |
| Media `FORM jpeg` or `tiff` | These use the [same media types](media.blood) as `jpg` and `tif`. |
| Short dual year such as `1648/9` | The suffix must match the following year, as in `1648/49`. |
| `@#ROMAN@` or `@#UNKNOWN@` | Confirm the meaning of `_ROMAN` or `_UNKNOWN` with the exporter. Nonnumeric dates stay in `PHRASE`. Other calendar escapes require the D prefix. |

For the guide’s [shared note](https://gedcom.io/migrate/#note_record),
replace `NAME Gordon //` with `NAME Gordon` and put `DATE 5 JAN 2021`
one level below `CHAN`. The resulting `SNOTE` links to a new source record.

## Before sharing the copy

- Review the title and text of each flagged source. GEDCOM 7 source records
  cannot carry access restrictions, even if you hide the original event.
- Compare [dual dates](dates.blood) with the original in `PHRASE` or, for
  exact dates, `_ORIGINAL_DATE`. A leap day may require the earlier year.
- Check Hebrew or French Republican dates marked `B.C.` in `PHRASE`.
  GEDCOM 7 allows no era marker for either calendar.
- Check reordered or overlapping `BET` bounds and partial `BEF` or `AFT`
  dates. Correct reversed `FROM` and `TO` periods in the original.
- Check that [alternative names](values.blood) remain separate and compound
  names stay together. Supply the language if pinyin is marked undetermined.
- For stillbirths, verify the spouse link and [inferred event details](ages.blood).
  Resolve conflicts with existing facts. A spouse’s age keeps the wording in `PHRASE`.
- Check absolute paths and Windows drive letters on the receiving computer.
  Confirm it can open [WAV and OLE](media.blood) as `audio/x-wav` and
  `application/x-ole`. The guide’s suggestions fail the
  [GEDCOM 7 media type rules](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#media-type).
