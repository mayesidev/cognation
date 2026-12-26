# GEDCOM validation coverage

This audit covers standalone `.ged` documents against the [published specification][spec]
and [pinned release](test-utils/release.sha256). A pass means no enforced rule
failed. The evidence below groups rules that share the same test strategy.
It does not establish correctness for every possible input.

## Mandatory rules

The release declarations supply the expected result for each standard
parent and tag, payload type, cardinality and enumeration binding. The
[declaration tests](schema_tests.blood) compare the vocabulary in both
directions where possible. The [conformance tests](conformance_tests.blood)
exercise absence, a single occurrence and repetition, and test the vocabulary
of each enumeration set, including documented aliases. The following checks
also depend on the grammar or prose.

| Requirement | What validation establishes | Evidence |
| --- | --- | --- |
| [§1.1 Characters][chars] | UTF-8 input and the banned code points in the ABNF, including C1 controls. An initial BOM is optional. | [Input](../cli/main_tests.blood), [lines](parser_tests.blood) |
| [§§1.2–1.3 Structures and lines][lines] | Levels, delimiters, tag spelling, reserved tags, line endings, escaped `@`, continuation placement, whitespace preservation and nonempty structures. | [Parsing](parser_tests.blood), [structure content](validation_tests.blood) |
| [§§1.3, 3.1 References][syntax] | Only records may have identifiers. Identifiers are unique. Nonvoid pointers resolve to the appropriate record type where known. | [References](references_tests.blood), [pseudo-structures](validation_tests.blood) |
| [§1.4 Header and trailer][header], [§3.2.1 Document][head] | A single leading header, required GEDCOM version and final empty trailer. The singular header note is a choice of NOTE or SNOTE. | [Document](validation_tests.blood), [version](payload_tests.blood) |
| [§1.5 Extensions][extensions] | Standard terms retain their defined constraints when relocated. Record relocation and relocation to an existing standard placement fail. Extension-defined children can have their own meanings. | [Extensions](extensions_tests.blood), [enumerations](conformance_tests.blood) |
| [§§1.5.1–2 Tag definitions][tags] | Reject repeated definitions and demonstrably conflicting standard aliases. Follow the explicit exception for disjoint uses in §1.5.1 when interpreting §1.5.2. | [Definitions](extensions_tests.blood), [URI syntax](locations_tests.blood) |
| [§§2.1–3 Text, integers and enumerations][text] | Text preserves permitted characters. Integers use ASCII digits. Enumerations admit defined values and extension tags. Standard values cannot cross sets. | [Lines](parser_tests.blood), [payloads](payload_tests.blood), [sets](conformance_tests.blood) |
| [§2.4 Dates][dates], [Appendix A][calendars] | Exact dates, ranges, approximations, periods, empty forms, independent calendars, months, epochs and calendar-specific day limits. Dual-date transcriptions belong in PHRASE. | [Dates](dates_tests.blood), [month boundaries](calendars_tests.blood) |
| [§§2.5–6 Time and age][time] | Clock fields, fractions and UTC syntax. Age units are ordered and may express unusual quantities. | [Times and ages](dates_tests.blood) |
| [§§2.7–8 Lists and personal names][lists] | Delimiter spaces, empty text items, enum items, surname delimiters and permitted name characters. | [Payloads](payload_tests.blood) |
| [§§2.9–10 Language and media][language] | Language tag and media type syntax, including private use, extensions, parameters and quoted values. [MIME][mime] describes text. External file formats can describe binary media. | [Languages](language_tests.blood), [media](media_type_tests.blood) |
| [§2.11 Special][special], [§3.3.4 Structure types][types] | GEDC.VERS accepts 7.0 with an optional patch. Structured address fields cannot replace the formatted address. A UID cannot identify different structures within the document. | [Payloads](payload_tests.blood), [UIDs](references_tests.blood) |
| [§§2.12–14 Paths, URIs and tag definitions][paths] | Supported schemes, local path restrictions, percent escapes, URI references and extension tag plus URI syntax. | [Locations](locations_tests.blood) |
| [§§2.15–16 Coordinates][latitude] | Direction, decimal syntax and inclusive latitude and longitude bounds. | [Coordinates](payload_tests.blood) |
| [§§3.1–3.3 Structure organization and meaning][syntax] | Context selects a structure type. Required children include TYPE on generic events, facts and IDNO. Payloads distinguish pointers, text, optional Y and absence. | [Declarations](schema_tests.blood), [cardinality](conformance_tests.blood), [placement](validation_tests.blood) |
| [§3.2.2 Family records][family] | A family’s spouse and child links require corresponding direct links on the individual. A nested event link cannot substitute. | [Family links](references_tests.blood) |
| [§3.2.2 Source records][sources] | Sources, shared notes and multimedia cannot form cycles through their mutual pointers, including nested citations. | [Cycles](source_cycles_tests.blood) |
| [§3.2.3 Places][places] | A place matches its local jurisdiction count or the inherited header format, when present. Empty jurisdictions count. | [Places](places_tests.blood) |
| [§§3.2.3, 3.3.4 Translations][tran] | Required metadata, note inheritance, and differences from the original and sibling translations by language or media type. | [Metadata](validation_tests.blood), [identity](translations_tests.blood) |
| [§3.3.4 Cropping][crop] | The target exists and at least one declared file could have pixels. A void target or exclusively audio, text or font files cannot satisfy CROP. | [Crops](crops_tests.blood) |
| [§3.4 Enumerations][values] | Set membership depends on the containing structure. Identical spellings can represent different URIs. | [Vocabulary and aliases](conformance_tests.blood) |

## Recommendations and permitted choices

The [detailed report](../README.md#validate-a-gedcom-file) distinguishes
advice from missing evidence. A warning leaves the file valid. Optional
structures, void pointers and undocumented extensions are permitted where
the grammar allows them.

| Guidance | Warnings and evidence |
| --- | --- |
| [§§1.1–1.5][chars], [HEADER][head] | [Filename](../cli/main_tests.blood), [BOM, mixed endings, missing or late extension declarations and repeated URIs](notices_tests.blood), [GEDC order and deprecated header data](recommendations_tests.blood). |
| [Chapter 2][text], [Appendix A][calendars] | [Leading zeros in integer fields, list separators, repeated name spaces, local timestamps and local media paths](recommendations_tests.blood). [Calendar spelling](dates_tests.blood). |
| [§§3.2–3.3][types] | [Repeated family links, self aliases, deprecated address fields, untyped external IDs, period times, translation consistency, extended text formats, multiple crop files and event context](recommendations_tests.blood). [Ordinance dates and sort dates](dates_tests.blood). |
| [§3.4][values] | [OTHER without a phrase, ambiguous privacy restrictions, sealing links and ordinance status recommendations](recommendations_tests.blood). |

## Limits and open requirements

- **External definitions.** [Extension use](notices_tests.blood) can need
  documentation to determine the allowed contexts, epochs, month lengths
  or equivalence to standard data. §1.5.3 synchronization requires knowledge
  of the extension. The validator does not retrieve URLs supplied by a file.
- **Registries and authorities.** [Detailed notices](recommendations_tests.blood)
  identify language and media registry checks, contact standards and identifier
  scope. Syntax cannot establish registration, EXID ownership, global UID
  uniqueness or which records share a subject for the [REFN rule][refn].
  Authority-specific IDNO, SSN and product identifiers remain text.
- **External media.** [CROP][crop] also requires actual pixel units and bounds
  on the first applicable image. Neither media contents nor dimensions are
  read. URL and internationalized host tests cover selected cases of the
  referenced standards.
- **Dates.** Common-year Hebrew ADR follows the [recommended ADS reading][hebrew].
  French Republican complementary days use historical leap years through
  year XIII. Later years allow up to six days without resolving competing
  leap conventions. The validator does not infer historical chronology.
- **Meaning and preferences.** Jurisdiction order, translation fidelity,
  familial roles, birth order, possible self-ancestry, citation quality,
  regional address formatting and the intent of negative assertions need
  further review. Recommendations about presentation, wording, choice of
  evidence, sharing context and preferred representations are not exhaustive
  in the report.
- **Other operations.** [Version guidance][versions] on importing later minor
  versions, [removal and redaction][removal], HTML display and export rules,
  preserving identifiers across edits, and [GEDZIP packaging][zip] are
  outside standalone 7.0 validation.

The [drift workflow](../.github/workflows/gedcom.yml) compares the latest
stable release and checks the published page and declarations against the
pin. A page formatting change can trigger a review. Check the affected
rules and evidence before accepting a new baseline.

[spec]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html
[chars]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#characters
[lines]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#lines
[syntax]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#a-metasyntax-for-structure-organization
[header]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#the-header
[head]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#HEADER
[extensions]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#extensions
[tags]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#extension-tags
[text]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#text
[dates]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#date
[calendars]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#A-calendars
[time]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#time
[lists]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#list
[language]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#language
[mime]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#MIME
[special]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#special
[types]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#structure-types
[paths]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#file-path
[latitude]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#latitude
[family]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#FAMILY_RECORD
[sources]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#SOURCE_RECORD
[places]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#PLACE_STRUCTURE
[tran]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#TRAN
[crop]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#CROP
[values]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#enumeration-values
[refn]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#REFN
[hebrew]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#HEBREW
[versions]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#a-guide-to-version-numbers
[removal]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#removing-data
[zip]: https://gedcom.io/specifications/FamilySearchGEDCOMv7.html#gedzip
