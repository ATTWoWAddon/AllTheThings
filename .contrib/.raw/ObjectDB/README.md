# Retail ObjectDB

## Source

The data comes from Wowhead's public Retail Objects listings captured on
December 2, 2026 (Taipei time). The lists were scanned for IDs 1 to 8,999,999
in English and ten other locales. [Wowhead Retail Objects](https://www.wowhead.com/objects)

Object 1740 was also observed on its English Retail page.
[Syndicate Documents](https://www.wowhead.com/object=1740/syndicate-documents)

## Collection workflow

An LLM used Safari to open the public object listings by locale and ID range.
It kept batches below 1,000 results and saved each page as HTML using Safari's
Page Source format.

A local Python script read the IDs and names from the object list's embedded
JSON. It checked the locale and ID filters and matched the number of unique IDs
against the result total shown in Safari. The audit kept the raw HTML, verified
JSON, and a log of completed ranges.

The verified Retail records were joined by ID for the TSV and CSV exports.

## Formats and sizes

| File | Delimiter | Line endings | Bytes | Bits |
| --- | --- | --- | ---: | ---: |
| [Retail - ObjectDB.tsv](Retail%20-%20ObjectDB.tsv) | Tab | LF | 6,527,998 | 52,223,984 |
| [Retail - ObjectDB.csv](Retail%20-%20ObjectDB.csv) | Comma | CRLF | 6,559,587 | 52,476,696 |

The CSV is 31,589 bytes (252,712 bits) larger for this snapshot.
CRLF accounts for 29,663 of those bytes, one per line including the header.
Both files use UTF-8 without a BOM. They contain the same
29,662 object IDs in ascending order and share the following header.

`id`, `en`, `de`, `es`, `mx`, `fr`, `it`, `ko`, `pt`, `ru`, `cn`, `tw`

Empty language fields indicate unavailable or unconfirmed names, including
Wowhead's bracketed English fallbacks. Keep all 12 fields on each row,
including the separators for trailing empty fields.

Fields containing the file's delimiter, a line break, or a double quote are
enclosed in double quotes. A literal double quote in a quoted field is
written twice.
