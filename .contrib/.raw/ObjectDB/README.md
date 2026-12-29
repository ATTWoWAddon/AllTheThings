# Wowhead ObjectDB

## Source

On December 28, 2026 (Taipei time), an LLM scanned Wowhead's public object
listings for IDs 1 through 8,999,999 in 11 locales across the seven editions
linked below. Classic uses Wowhead's shared catalogue, which does not
distinguish Classic Era from Season of Discovery for each object.
The scan excluded PTR listings.

Within each edition, all 11 locales returned the same set of IDs. Grouping
the 585,717 listing entries by edition and object ID gives 53,247 rows.
Two object pages explain exceptions to the usual export rules.

- [Syndicate Documents (1740)](https://www.wowhead.com/object=1740/syndicate-documents)
  appears on its English Retail page but in none of the Retail listings.
  The export includes this extra row with only the English name.
- The [Wrath page for object 181011](https://www.wowhead.com/wotlk/it/object=181011/magister-duskwithers-journal)
  shows the English name. The Italian translation remains unconfirmed, so
  the `it` field is empty.

## Collection workflow

The LLM used the built-in browser in Orca to scan 799 batches, each covering
one edition, locale and ID range with fewer than 1,000 results. It opened a
fresh tab for each batch, followed the page controls and read the IDs and
display names from the object links. It saved each batch as JSON with its
source URL.

Local Python checks verified the edition, locale, ID filters and page ranges.
The number of unique IDs had to match the total Wowhead displayed for each
batch. Empty batches required an explicit zero-result message.

For 46 names across six Retail objects, Wowhead displayed a quality icon in
place of text. The exports retain the previous quality suffix where the name
and tier matched the archived listing for the same object and locale.

## TSV format and sizes

Each edition has one UTF-8 file without a BOM. Fields are separated by tabs
and lines end with LF. Rows are sorted by numeric object ID. The byte counts
link to the files.

| Wowhead listing | IDs | TSV (bytes) | TSV (bits) |
| --- | ---: | ---: | ---: |
| [Retail](https://www.wowhead.com/objects) | 29,738 | [6,547,819](Retail%20-%20ObjectDB.tsv) | 52,382,552 |
| [Classic](https://www.wowhead.com/classic/objects) | 2,013 | [395,290](Classic%20-%20ObjectDB.tsv) | 3,162,320 |
| [Burning Crusade](https://www.wowhead.com/tbc/objects) | 2,431 | [530,194](Burning%20Crusade%20-%20ObjectDB.tsv) | 4,241,552 |
| [Wrath](https://www.wowhead.com/wotlk/objects) | 3,263 | [700,970](Wrath%20-%20ObjectDB.tsv) | 5,607,760 |
| [Cataclysm](https://www.wowhead.com/cata/objects) | 4,366 | [938,488](Cataclysm%20-%20ObjectDB.tsv) | 7,507,904 |
| [Mists](https://www.wowhead.com/mop-classic/objects) | 6,117 | [1,287,714](Mists%20-%20ObjectDB.tsv) | 10,301,712 |
| [Forever](https://www.wowhead.com/forever/objects) | 5,320 | [942,950](Forever%20-%20ObjectDB.tsv) | 7,543,600 |
| **Total** | **53,248** | **11,343,425** | **90,747,400** |

The 53,248 rows cover 34,058 distinct IDs. Each ID appears at most once
per edition.

All files share the following header.

`id`, `en`, `de`, `es`, `mx`, `fr`, `it`, `ko`, `pt`, `ru`, `cn`, `tw`

Empty fields indicate unavailable or unconfirmed names. In non-English
columns, a name entirely enclosed in square brackets is treated as a
fallback and left blank. A prefix such as `[PH]` alone does not trigger this
rule. Except for the Wrath case above, the exports keep unbracketed names
even when they match English. Names never come from another edition or
locale.

Only Retail supports Italian (`it`). In other editions, English names in
`it` are expected, though some names are localized. Keep these values
under the rules above. Include `it` in translation coverage and quality
checks only for Retail.

Keep all 12 fields on each row, including trailing empty fields.

## Escaping object names

Keep each object on one physical line. In all 11 language fields, escape
literal backslashes first, then tabs and line breaks. Leave empty fields empty.

| Original name or character | Stored text in TSV |
| --- | --- |
| One backslash | `\\` |
| One tab | `\t` |
| A backslash followed by the letter `t` | `\\t` |
| Line feed (LF) | `\n` |
| Carriage return (CR) | `\r` |
| CR followed by LF | `\r\n` |

After escaping, enclose any field that contains a double quote in double
quotes and double each quote inside the field.

On import, parse the TSV record first and require exactly 12 fields,
including trailing empty fields. Decode each name once, from left to right.
Consume both characters of each escape and never decode the output again.
For example, `\\t` decodes to the two-character name `\t` because `\\`
produces one backslash and the `t` remains literal.

Reject unknown escapes, a lone trailing backslash, and unescaped tabs or
line breaks inside names. Before publishing an export, read it back and
compare all 12 fields with the original values. Stop on any error or mismatch
and report the object ID and affected locale, or the row number if the
record cannot be parsed.
