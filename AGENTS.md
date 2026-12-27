# ATT Agent Guidelines (Draft)

**These rules are in effect during review.** They cover all AllTheThings (ATT)
contributions, including code, data, documentation, pull requests (PRs), and issues.

## Where to Start

| Task | Where to work | Checks and references |
| --- | --- | --- |
| Addon code | `AllTheThings.lua`, `src/`, `lib/` | [Find the Lua 5.1 suite](docs/tests/README.md#find-a-suite) for the behavior you change. |
| ATT data | `.contrib/.db/` ([style guide](.contrib/Standard.md), [ObjectDB guide](docs/objectdb.md)) | [Collect evidence](#sources-for-data-changes) for each change. The Parser generates `db/`. Never edit it by hand. |
| Parser | `.contrib/src/Parser/` and its `tests/` directory | Rebuild `.contrib/.tools/Parser.exe` for the database build scripts to use your C# changes. |
| Documentation | `README.md`, `AGENTS.md`, `docs/`, `.contrib/` | From the repository root, check Markdown formatting with `pwsh -File .github/scripts/Check-EditorConfig.ps1 -Group documentation` (requires `editorconfig-checker`). |

After a database build, compare the generated diff in `db/` with the source
changes before committing it.

## Editing and Testing

### Comments for Maintainers

Add or update comments whenever you change code, scripts, tests, workflows, or
configuration. Even for simple changes, maintainers should understand the purpose
and expected behavior from the comments alone.

- Give each file or module a short overview. Document functions, jobs, and major
  sections where they appear. Explain when they run, their inputs, outputs or
  side effects, and when they skip work or fail, as applicable.
- For tests, describe the scenario and expected result. Include usage or
  maintenance guidance where helpful.
- Follow the project's style. Keep comments concise and current. Avoid narrating
  individual lines.

### Lua Testing

Use **Lua 5.1 only** when writing or running Lua tests to match WoW's embedded
interpreter. From the repository root, run one suite with a command such as
`lua5.1 tests/player-names.lua .`. When running [multiple suites](docs/tests/README.md#run-all-suites),
give each a fresh process because some tests change global state.

## Sources for Data Changes

Every ATT data addition, correction, or removal needs evidence. If evidence is
missing, mark the affected changes **unverified** in the draft and obtain the
evidence before presenting them as ready for review.

**Prefer Wago DB2 over Wowhead** for the target WoW flavour and build. If the
sources disagree, use the matching Wago record. Use Wowhead for details Wago
does not cover.

| Standard source | What to provide |
| --- | --- |
| In-game screenshot or ATT Contribute export (`Contributor Report`) | Attach the screenshot or report, or link to an accessible copy. |
| Wago DB2 (`wago.tools`) | Link directly to the record. Give the DB2 table, record ID, and client build in the link or accompanying text. Include the locale for localized data. |
| Wowhead | Link directly to the relevant page. |

An **official website** may verify only a brand name, collaboration event name,
or title of a creative work. Link directly to the page showing the name or title
in the relevant language. All other details, including event dates, rewards, and
game mechanics, require a standard source.

### Where to Post Evidence

- **Direct push** — After pushing, post the evidence in a GitHub comment on
  the specific commit that changed the data.
- **Pull request** — Open a dedicated PR for the database change. Put the
  evidence in the PR description or a comment on that PR. One copy is enough.

If an issue already contains the evidence, link to it from the chosen location
and identify the relevant attachment or report.

### Evidence Details

- List the affected item, quest, achievement, NPC, object, or other record IDs.
  Explain which evidence supports each change or group of changes.
- Give the WoW flavour, client build, ATT version, and any region, event,
  location, or observation date needed to interpret the evidence.
- Never substitute AI explanations or inferred values for evidence. Never
  fabricate screenshots, exports, or observations.

### Data Sources Template

```markdown
## Data Sources
- [Affected IDs and changes] — [supporting evidence and what it verifies]
  [WoW flavour and build, ATT version, and relevant context]
```

## Git

### Commit Messages and Attribution

Describe the changes and their effects in the subject and body. Omit user
instructions and agent workflow details.

- Write the **subject** as `[<Category>] <summary>.` Capitalize the first letter
  of the category and end with a period, as in `[Docs] Clarify data sources.`
- Aim for **50 characters or fewer** and never exceed **72**. Count the brackets,
  category, spaces, punctuation, and any PR reference.
- Leave a blank line before the **body**. Describe the changes in detail. For
  multiple points, use `*` or `-` bullets. Limit each bullet to **80 characters**,
  including the marker and spaces.
- For **database maintenance**, identify the affected quests, NPCs, objects, items,
  or other records. Exact field values such as coordinates or costs are optional.
  Keep source citations, evidence links, and supporting material out of the
  commit body. [Post the evidence on GitHub](#where-to-post-evidence).

For every AI-assisted commit, obtain the actual names of all contributing models
before committing. Preserve all applicable attribution when amending or squashing.
End the message with **exactly one** of these trailer formats. Replace `MODEL`
and `EMAIL` with the actual values.

- `Assisted-by: MODEL.` Use one line for all models, separated by a comma and a
  space. End with an ASCII period.
- `Co-Authored-By: MODEL <EMAIL>` Use one line per model with its corresponding
  co-author email address in angle brackets.

### Git Branch Protection

`master` is protected. Never force-push it, even with `--force-with-lease`.
If `upstream/master` advances, fetch and rebase local commits onto it, then
push normally.

### Merging a PR

Include the PR number in the merge or squash commit subject. For a custom
squash title, enter `[<Category>] <summary> (#<PR number>).` with the number
included. Do not rely on GitHub to append it. Before merging, check the exact
final subject against the [commit limits](#commit-messages-and-attribution)
and shorten the summary if needed. Remove any `Data Sources` section or other
evidence copied from the PR into the merge or squash commit body. Verify the
published subject afterward.

## Pull Requests, Issues, and Comments

### AI Assistance Disclosure

Disclose AI assistance with the work itself or with drafting the PR or issue.
Wrap each actual model name in backticks and describe its contribution. Report
only the human review, tests, and source checks that actually occurred.

- **PRs** always need an `AI Assistance` section. If no AI was used, write
  `No AI assistance was used for this contribution.`
- For **issues**, include `AI Assistance` in the description whenever AI helped.
  On issue forms, use `Additional Context` or the equivalent free-text field.
  All data issues need [supporting evidence](#sources-for-data-changes).
- **Existing GitHub comments** must retain the user's original wording. Separate
  any AI-written addition with a Markdown horizontal rule (`---`) and include
  an `AI Assistance` section naming each model and its contribution.

### PR Descriptions

Keep the PR title to **45 characters or fewer**, including spaces and punctuation.
Every PR description needs `Summary` and `AI Assistance`.

- New features require `Feature Introduction`.
- For ATT data changes, include [`Data Sources`](#data-sources-template) in
  the description unless you post it in a PR comment.

#### PR Description Template

```markdown
## Summary
- [Purpose and changes]

## Feature Introduction
- [What the feature does and the problem it solves]
- [How to enable or use it, including commands or settings]
- [Expected behavior, relevant limitations, and compatibility constraints]

## AI Assistance
`[model name]` helped with [specific tasks].
```

### AI-Assisted Issue Disclosure Template

```markdown
## AI Assistance
`[model name]` helped with [specific tasks].
```
