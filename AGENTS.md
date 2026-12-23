# ATT Agent Guidelines (Draft)

Status: Draft; these guidelines are already in effect and must be followed while the document is reviewed and refined.

These guidelines apply to contributions to AllTheThings (ATT), including code, data, documentation, pull requests, and issues. AI-specific requirements apply whenever AI assistance is used.

## Comments for Maintainers

- When writing or changing code, scripts, tests, workflows, or configuration, add or update comments as part of the change. Even for straightforward implementations, a maintainer should be able to understand the purpose and expected behavior from the comments alone.
- Give readers a short overview at the file or module level. Document functions, jobs, and major sections where readers encounter them. As applicable, explain when they run, what they take as input, what they produce or change, and when they skip work or fail.
- Include usage or maintenance guidance where helpful. For tests, describe the scenario and expected result. Follow the project's documentation style and keep comments concise and current. Avoid narrating individual lines.

## Lua Testing

- Use Lua 5.1 exclusively when adding or running Lua tests. Do not use other Lua versions, because WoW's embedded interpreter uses Lua 5.1.

## AI Assistance Disclosure

- PRs and issues must disclose AI assistance whenever AI was used to implement the related work or to prepare their content.
- The disclosure must identify the actual model name(s) and describe what AI helped with, such as implementation, data analysis, documentation, or drafting the report.
- In Markdown PR and issue disclosures, wrap each model name in backticks.
- Every PR must contain an `AI Assistance` section. If no AI was used, state: `No AI assistance was used for this contribution.`
- For AI-assisted issues, add an `AI Assistance` section to the issue description. When using an existing issue form, place it in `Additional Context` or the equivalent free-text field.
- When editing a user's existing GitHub comment, preserve their original wording. Put a Markdown horizontal rule (`---`) between the original text and any AI-written addition. Include an `AI Assistance` section naming each model actually used and what it contributed.
- Describe assistance and verification accurately. Do not claim human review, testing, or source verification that did not occur.

## Git Branch Protection

- `master` is a protected branch. Never force-push it, including with `--force-with-lease`.
- If `upstream/master` advances, fetch and rebase local commits onto it, then push normally.

## Commit Messages and Attribution

- Use the commit subject format `[<Category>] <summary>.`, ending with a period. Capitalize the first letter of the bracketed category. For example: `[Docs] Add draft ATT agent guidelines.`
- Aim for a complete commit subject of 50 characters or fewer; never exceed 72 characters. Count the bracketed category, spaces, any PR reference, and the final period.
- When merging a PR, include its number in the resulting merge or squash commit subject. For custom squash titles, use `[<Category>] <summary> (#<PR number>).`; count the PR reference toward the subject length and shorten the summary if needed. Do not rely on GitHub to append the PR number when supplying a custom title.
- Check the exact final subject, including the PR number, before merging, and verify the published subject afterward.
- Describe the actual content or code changes and their resulting behavior in the subject and body. Omit references to user instructions or the agent's workflow.
- Describe detailed changes in the commit body, separated from the subject by a blank line.
- When the commit body contains multiple points, format them as a bulleted list using `*` or `-`.
- Keep each commit-body bullet item at 80 characters or fewer, including its marker and spaces.
- For database maintenance commits, identify the affected quests, NPCs, objects, items, or other records. Detailed field values, such as exact coordinates or cost quantities, do not need to be listed in the commit message.

Every commit containing AI-assisted work must attribute all contributing models at the end of the commit message. Choose exactly one trailer format for AI attribution per commit:

- `Assisted-by: <model name(s)>.` Use one line, separate model names with a comma and a space, and end the line with an ASCII period. For example, `Assisted-by: claude-opus-5-5.`
- `Co-Authored-By: <model name> <email>` Use one line per model with its corresponding co-author email address. For example, `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

Use the actual model name for each contributor. If a model name is unknown, obtain it before committing. Preserve all applicable model attribution in the chosen format when amending or squashing commits.

## PR Descriptions

Keep the complete PR subject (title) at 45 characters or fewer, including spaces and punctuation.

Every PR must include:

- `Summary`: Explain the purpose of the contribution and summarize the changes.
- `AI Assistance`: Include the disclosure described above, even when no AI was used.

PRs introducing new features must also include a `Feature Introduction` section covering:

- What the feature does and the problem or use case it addresses.
- How users enable or use it, including relevant commands or settings.
- The expected behavior and any relevant limitations or compatibility constraints.

PRs changing ATT data must also include a `Data Sources` section as described below.

## Sources for Data Changes

- Every data addition, correction, or removal requires evidence. The standard sources are an in-game screenshot, an ATT Contribute data export (`Contributor Report`), a Wowhead page, or a Wago DB2 record (`wago.tools`).
- You may also cite an official website solely to verify a brand name, the name of a collaboration event, or the title of a creative work. Link directly to the page showing that name or title in the relevant language. All other details, including event dates, rewards, and game mechanics, still require a standard source.
- When citing Wowhead or Wago, include a direct link to the relevant page or record in the PR or related issue.
- For Wago, identify the DB2 table, record ID, and client build in the link or accompanying text. Include the locale for localized data.
- Attach the evidence directly to the PR or related issue, or link to accessible evidence. If evidence is attached to an issue, link that issue from the PR and identify the relevant attachment or report.
- Identify the affected records, such as item, quest, achievement, NPC, or object IDs, and explain which evidence supports each change or group of changes.
- Include the relevant WoW flavour and client build, ATT version, and any region, event, location, or observation date needed to interpret the evidence.
- AI-generated explanations or inferred values do not replace source evidence. Do not fabricate screenshots, exports, or observations.
- If evidence is missing, identify the affected changes as unverified in the draft and obtain the evidence before presenting them as ready for review.

## PR Description Template

```markdown
## Summary
- [Purpose and changes]

## Feature Introduction
[Required for new features: purpose, usage, expected behavior, and relevant limitations.]
[Omit this section when the PR adds no new feature.]

## Data Sources
- [Affected IDs, relevant version/context, and evidence (screenshot, Contributor Report, direct Wowhead link, or direct Wago DB2 link)]
[Direct links to official websites are also accepted for brand names, collaboration event names, and titles of creative works only.]
[Omit this section when the PR changes no ATT data.]

## AI Assistance
AI assistance was used with `[actual model name(s)]` for [specific tasks].
[If no AI was used, replace the line above with: No AI assistance was used for this contribution.]
```

## AI-Assisted Issue Disclosure Template

```markdown
## AI Assistance
AI assistance was used with `[actual model name(s)]` for [implementation, analysis, or drafting this issue].
```

For data-related issues, include the affected IDs, versions, and context described in [Sources for Data Changes](#sources-for-data-changes). Attach or link to an in-game screenshot or Contributor Report, or link directly to the relevant Wowhead page or Wago DB2 record.
You may also link directly to an official website solely to verify a brand name, the name of a collaboration event, or the title of a creative work.
