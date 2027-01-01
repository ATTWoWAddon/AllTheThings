# Repository text hygiene

The checker validates tracked worktree files and, with `--index`, their staged
Git blobs. It is read-only: it does not rewrite files, Git settings, or the index.

It resolves `charset`, `end_of_line`, `trim_trailing_whitespace`, and
`insert_final_newline` with the official EditorConfig Python resolver. Only
effective values are checked; an unset or unspecified property does not acquire
an implicit UTF-8, LF, or no-BOM rule. `utf-8-bom` requires the BOM and `utf-8`
forbids it, based on the resolved property rather than a path list. The checker
honors configured trailing-whitespace and final-newline rules. For nonempty
files, `insert_final_newline = true` requires at least one line ending.
For Lua files, the checker requires a single LF or CRLF after the last line
of content. It allows blank lines inside the file and rejects them at the end.

Worktree EOL follows effective EditorConfig `end_of_line` and Git `eol`
attributes. If both specify an EOL they must agree; if only one specifies it,
that value is checked. When neither specifies an EOL, the checker imposes no
global newline style. The index check uses cached attributes and staged
EditorConfig policies, but text blobs must always use canonical LF regardless
of the worktree EOL. Explicit Git binary attributes (including `-text`) always
skip text checks. For `text=auto` or unspecified Git text attributes, an
effective EditorConfig charset classifies the file as text before the NUL-byte
heuristic, so declared UTF-16 files are decoded according to that charset. The
worktree and index checks reject different effective EditorConfig normalization
policies for the same text path.

Use Python 3.9 or newer to install the pinned resolver and run the checks from
the repository root:

```sh
python -m pip install -r .contrib/file-hygiene/requirements.txt
python .contrib/file-hygiene/check_file_hygiene.py --index
python -m unittest discover -s .contrib/file-hygiene -p 'test_*.py' -v
```

The local pre-commit hook is check-only and checks the selected worktree files
and staged blobs. It does not run general-purpose formatters or whitespace
fixers.

Git stores CSV files with CRLF intact because the repository sets
`-text` for them. File Hygiene skips these files. The `database-csv` group in
EditorConfig Check validates their UTF-8 encoding and CRLF endings. Spaces
inside multiline Wago translations are part of the field. Markdown uses a
backslash for a hard break and trims trailing spaces.

The File Hygiene workflow keeps the existing Linux, Windows, and macOS matrix
with `core.autocrlf=false`, `true`, and `input`. A separate three-platform job
runs generator fixtures. It installs the .NET 10 SDK and constrains SDK
selection in a temporary runner directory with a `10.0.100` minimum and
`latestMinor` roll-forward, then checks that the selected SDK is 10.x. This
allows newer .NET 10 minor releases without pinning one. The C# fixture project
targets `net10.0`.

The Release and ParserRetailObjectives workflows build Parser from source
in `$RUNNER_TEMP/parser/`. They run it from `.contrib/.tools` so relative
configuration paths resolve correctly. Full Parser generation still
requires Windows and its native Lua dependency.

The historical Windows tests cover only the original implementation and commit.
See [windows-validation.md](windows-validation.md) for the test date and results.
The `audit-before.txt` snapshot records the policy at that time.
