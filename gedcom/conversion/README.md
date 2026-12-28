# Reviewing a GEDCOM 7 conversion

Cognation follows the [FamilySearch migration guide](https://gedcom.io/migrate/).
Some examples use spellings outside strict GEDCOM 5.5.1 or leave a choice
to the exporter. Check the original lines identified in the review report.
Other applications may ignore extensions whose tags start with `_`.

## When validation and conversion differ

`convert` runs the same input checks as `validate`. It accepts these
exceptions with a review message. Other violations prevent output.

| Input | What to check in the copy |
| --- | --- |
| `SEX` beyond `M`, `F` and `U` | For nonblank values of 1–7 characters, an initial M, F or X in either case gives that code. Everything else becomes `U`. Check unfamiliar terms. |
| An individual's `WAC` | The ordinance becomes `INIL`. Its details must follow the 5.5.1 individual endowment rules. |
| Media `FORM jpeg` or `tiff` | These give the same `image/jpeg` and `image/tiff` as `jpg` and `tif`. |
| Dual years such as `1648/9` | The short suffix must match the following year, as in `1648/49`. Invalid days and inconsistent years still fail. |
| `@#ROMAN@` or `@#UNKNOWN@` | These work like `@#DROMAN@` and `@#DUNKNOWN@`. Keep the D for other calendars. |

The guide's shared-note example needs two corrections. Use `NAME Gordon`
when the surname is unknown and put `DATE 5 JAN 2021` one level below
`CHAN`. The shared note and its pointers become `SNOTE`. Its text citation
becomes a link to a new `SOUR` record.

## Dates

- For dual dates, check the selected year against the source calendar.
  Cognation selects the later Gregorian year unless that loses a leap day.
  Then it uses the earlier Julian year, or the earlier Gregorian year where
  an exact Gregorian date is required. The original stays in `PHRASE`, or
  in `_ORIGINAL_DATE` for header, change and ordinance status dates.
- Check `_ROMAN` and `_UNKNOWN` against the exporting application. If the
  date cannot fit GEDCOM 7 syntax, the original goes in `PHRASE` alone.
- Cognation reorders clearly reversed `BET` bounds after selecting dates.
  It flags overlapping or incomparable bounds and partial `BEF` or `AFT`
  dates for review. Correct reversed `FROM` and `TO` periods before retrying.

## Names, events and links

- Check comma-separated name pieces. Cognation uses separate tags if a
  piece contains spaces or exactly one whole piece appears in the name.
  This keeps `Marinova`, `Marinov` and `Marinovi` separate and uses the
  guide's compound form for `Hernandez Martinez`.
- `kana` gives `ja-Hrkt`. Specify a narrower script only if known. Pinyin
  gives `und-Latn-pinyin` with a reminder to supply the language if known.
  Age words and expanded roles retain their original wording in `PHRASE`.
- For `AGE STILLBORN`, check every birth type and death age. Cognation
  adds missing `TYPE Stillborn` and `AGE 0y`, flags conflicts and leaves
  a note on the event. A spouse's required age keeps the word in `PHRASE`.
  Only a linked spouse receives inferred details. Verify that link.
- Review submission instructions preserved in `_SUBN`. Inline sources and
  media receive new local identifiers, which may differ from the examples.
  Check absolute paths such as `file:///d:/Media/photo.jpg` on the receiving
  computer. The drive colon is preserved.
- For WAV and OLE, the guide's `audio/wav` and `application/ole` fail the
  [GEDCOM 7 media type rules](https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#media-type).
  Cognation uses `audio/x-wav` and `application/x-ole`. Confirm the receiving
  application can open these formats.
