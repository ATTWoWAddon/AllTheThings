# Wowhead ObjectDB

## Source

On December 2, 2026 (Taipei time), an LLM scanned Wowhead's public object
listings for IDs 1 through 8,999,999 in 11 locales across the seven editions
linked below. Classic uses Wowhead's shared catalogue, which does not
distinguish Classic Era from Season of Discovery for each object.
The scan excluded PTR listings.

Two object pages supplement the listings.

- The English Retail listing omitted [Syndicate Documents (1740)](https://www.wowhead.com/object=1740/syndicate-documents).
    Its object page supplies the English name.
- The [Wrath page for object 181011](https://www.wowhead.com/wotlk/it/object=181011/magister-duskwithers-journal)
    shows the English name. The Italian translation remains unconfirmed, so
    the `it` field is empty.

## Collection workflow

The LLM used Safari to open the public object listings by locale and ID range.
It kept batches below 1,000 results and saved each page as HTML using Safari's
Page Source format.

A local Python script read the IDs and names from the object list's embedded
JSON. It checked the locale and ID filters and matched the number of unique IDs
against the result total shown in Safari. The audit kept the raw HTML, verified
JSON, and a log of completed ranges.

Each export joins names by object ID within one edition. Missing translations
stay empty even when another edition has a name for the same ID.

## Formats and sizes

Each edition has two UTF-8 files without a BOM. The TSV uses tabs and LF.
The CSV uses commas and CRLF. Both contain the same records in ascending
ID order. The byte counts link to the files.

| Wowhead listing | IDs | TSV (bytes) | TSV (bits) | CSV (bytes) | CSV (bits) |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Retail](https://www.wowhead.com/objects) | 29,662 | [6,527,998](Retail%20-%20ObjectDB.tsv) | 52,223,984 | [6,559,587](Retail%20-%20ObjectDB.csv) | 52,476,696 |
| [Classic](https://www.wowhead.com/classic/objects) | 2,013 | [395,290](Classic%20-%20ObjectDB.tsv) | 3,162,320 | [397,598](Classic%20-%20ObjectDB.csv) | 3,180,784 |
| [Burning Crusade](https://www.wowhead.com/tbc/objects) | 2,431 | [530,194](Burning%20Crusade%20-%20ObjectDB.tsv) | 4,241,552 | [532,974](Burning%20Crusade%20-%20ObjectDB.csv) | 4,263,792 |
| [Wrath](https://www.wowhead.com/wotlk/objects) | 3,263 | [700,970](Wrath%20-%20ObjectDB.tsv) | 5,607,760 | [704,664](Wrath%20-%20ObjectDB.csv) | 5,637,312 |
| [Cataclysm](https://www.wowhead.com/cata/objects) | 4,366 | [938,488](Cataclysm%20-%20ObjectDB.tsv) | 7,507,904 | [943,279](Cataclysm%20-%20ObjectDB.csv) | 7,546,232 |
| [Mists](https://www.wowhead.com/mop-classic/objects) | 6,117 | [1,287,714](Mists%20-%20ObjectDB.tsv) | 10,301,712 | [1,294,318](Mists%20-%20ObjectDB.csv) | 10,354,544 |
| [Forever](https://www.wowhead.com/forever/objects) | 5,309 | [942,551](Forever%20-%20ObjectDB.tsv) | 7,540,408 | [948,197](Forever%20-%20ObjectDB.csv) | 7,585,576 |
| **Total** | **53,161** | **11,323,205** | **90,585,640** | **11,380,617** | **91,044,936** |

The 53,161 records cover 33,971 distinct IDs. An ID counts once per edition,
regardless of file format. Across all seven editions, CSV uses 57,412 more
bytes (459,296 bits) than TSV. CRLF accounts for 53,168 extra bytes,
one per line including the headers. Quoting names that contain commas
accounts for the rest.

All files share the following header.

`id`, `en`, `de`, `es`, `mx`, `fr`, `it`, `ko`, `pt`, `ru`, `cn`, `tw`

Empty language fields indicate unavailable or unconfirmed names, including
Wowhead's bracketed English fallbacks. Keep all 12 fields on each row,
including the separators for trailing empty fields.

## Escaping object names

Keep each object on one physical line. In all 11 language fields, escape
literal backslashes first, then tabs and line breaks. Leave empty fields empty.

| Original name or character | Stored text in CSV and TSV |
| --- | --- |
| One backslash | `\\` |
| One tab | `\t` |
| A backslash followed by the letter `t` | `\\t` |
| Line feed (LF) | `\n` |
| Carriage return (CR) | `\r` |
| CR followed by LF | `\r\n` |

Apply CSV or TSV quoting after escaping. Enclose a field containing the
delimiter or a double quote in double quotes. Double each literal quote
inside the field.

On import, parse the delimited record first and require exactly 12 fields,
including trailing empty fields. Decode each name once, from left to right.
Consume both characters of each escape and never decode the output again.
For example, `\\t` decodes to the two-character name `\t` because `\\`
produces one backslash and the `t` remains literal.

Reject unknown escapes, a lone trailing backslash, and unescaped tabs or
line breaks inside names. Before publishing an export, read it back and
compare all 12 fields with the original values. Stop on any error or mismatch
and report the object ID and affected locale, or the row number if the
record cannot be parsed.
