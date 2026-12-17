# Release workflow and Parser checks

**A Release run on a pull request (PR) never publishes the addon.** [Release.yml](../.github/workflows/Release.yml) also handles alphas and tagged releases. Only publishing builds enable **Simplify**, which lets the generated Lua reuse repeated data structures.

## Run a check without publishing

1. Open **Actions → Release → Run workflow** and choose a branch that contains this version of the workflow.
2. Leave **Publish a release (tag) or alpha (branch) after parsing** unchecked. This sets `release=false`.
3. Click **Run workflow**. Once all eight flavors pass, download `db` from **Artifacts** on the run summary.

**If the checkbox is missing, inspect the workflow before running it.** Older versions can publish on a manual run. [Manual dispatch](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/manually-run-a-workflow) requires write access and a workflow on the default branch.

## Which runs can publish?

| Trigger | Flavors | Simplify | Result after a successful build |
| --- | --- | --- | --- |
| Branch push or PR, only Forever matches | Forever | Off | Upload `db` |
| Branch push or PR, any match outside Forever | All eight | Off | Upload `db` |
| Manual run with `release` unchecked, even on a tag | All eight | Off | Upload `db` |
| Schedule or manual branch run with `release` checked | All eight if files differ from the last tag | On | Publish an alpha using `db-output` |
| Push a `*.*.*` tag or run on a tag with `release` checked | All eight | On | Publish a tagged release using `db-output` |

The eight flavors are Retail, Classic Era, Season of Discovery, The Burning Crusade, Wrath of the Lich King, Cataclysm, Mists of Pandaria, and Forever.

### Which files count?

The [path filters](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#onpushpull_requestpull_request_targetpathspaths-ignore) watch `.contrib/.db/**` and `.github/workflows/Release.yml`. GitHub checks the changes in a branch push or the full diff of a PR.

- A push changing only `docs/release.md` skips the workflow. The same commit can rerun all eight checks on a PR that already changes `Release.yml`.
- A change under `.contrib/.db/forever/` plus a documentation edit runs only Forever.
- Editing shared data under `.contrib/.db/shared/` or the workflow runs all eight.

### Publishing triggers

- [Scheduled runs](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#onschedule) check the default branch for an alpha at **06:00 UTC every day** and again at **16:00 UTC on Sundays**.
- **Tag pushes** bypass path filters. The `*.*.*` glob matches both `5.5.6` and `5.5.6-beta`. Deleting a tag or branch never publishes.
- **Manual runs** with `release` checked request a real publication. With the [GitHub CLI](https://cli.github.com/manual/gh_workflow_run), `--ref` selects a branch for an alpha or a tag for a tagged release. Only tag pushes use the `*.*.*` pattern.

## How to read the three jobs

On a PR, `check-changes` is **skipped** and Windows still runs Parser. An unchanged alpha returns **`publish=false`** and stops. Deleted refs and cancelled runs cannot start a build.

```mermaid
flowchart TD
  Gate{"check-changes"}
  Gate -->|Skipped| Check["build-windows<br/>Simplify off"]
  Gate -->|publish=false| Stop["No build or upload"]
  Gate -->|publish=true| Build["build-windows<br/>Simplify on"]
  Check -->|Success| DB["Upload db and stop"]
  Build -->|Success| Output["Upload db-output"]
  Output --> Package["release-linux<br/>Package and publish"]
```

### 1. `check-changes` decides whether to publish

A tagged release sets `publish=true` directly because comparing a tag with itself would always skip the build. For an alpha, the workflow compares the **entire repository** at the triggering commit with the closest reachable tag selected by [git describe](https://git-scm.com/docs/git-describe).

```sh
last_tag=$(git describe --tags --abbrev=0)
git diff --name-only "$last_tag" HEAD
```

- An **empty diff** skips the alpha, including after a full revert.
- **Any file difference** sets `publish=true`, including changes to `docs/` that the package excludes. Two schedules can build the same commit because both compare against the same tag.
- If **no tag is reachable** with `fetch-depth: 300`, the job fails and publication stops. Both annotated and lightweight tags qualify, even if their names do not match `*.*.*`.

The workflow gives `git fetch` a temporary local destination, `refs/att/release`, so [Git follows tags](https://git-scm.com/docs/git-fetch) in the shallow history. Fetching the SHA alone misses those tags. The name is arbitrary. No later step reads it or pushes it to GitHub.

### 2. `build-windows` builds and verifies the database

The selected flavors run in parallel with a five-minute timeout per flavor. `continue-on-error` lets the other flavors finish. **Full Success Check** reads the original outcomes. A failure, timeout, or unexpected skip blocks the upload.

Each step runs `Parser.exe` directly. When `publish=true`, the workflow sets `RELEASE_BUILD=true` and passes one extra argument, `SIMPLIFY_ARG`. Parser loads the files in this order.

1. [root.config](../.contrib/.db/shared/.config/root.config) supplies shared defaults, including validation rules.
2. Only publishing builds pass [simplify.config](../.contrib/.db/standard/.config/options/simplify.config) as `baseconfig=`. Checks omit it, so `SimplifyStructures` stays unset.
3. Each flavor supplies its own `config=`, such as [Retail](../.contrib/.db/standard/.config/retail/retail.config) or [Forever](../.contrib/.db/forever/.config/forever.config). This selects the data patch, preprocessor tags, and output directory.

For example, these two commands build Forever from `.contrib/.tools`. Both write the database locally. Neither publishes the addon.

```powershell
# Parser check
.\Parser.exe auto 'config=../.db/forever/.config/forever.config'

# Release settings
.\Parser.exe auto baseconfig=../.db/standard/.config/options/simplify.config 'config=../.db/forever/.config/forever.config'
```

Parser keeps only the last `config=` argument. Passing Simplify as a second `config=` would discard the flavor settings. A `NOSIMPLIFY` tag in a flavor would disable Simplify even on releases.

Check a flavor's log for `Simplification is SKIPPED` on a Parser check or `Simplification with SimplifyStructures` on a release build.

### 3. `release-linux` packages and publishes the addon

This job requires both `publish=true` and a successful Windows build. It downloads `db-output` into `db/` and runs [BigWigsMods/packager](https://github.com/BigWigsMods/packager) with the repository's [packaging settings](../.pkgmeta). Only this job gets write access and publishing credentials.

**Seeing `db-output` confirms the build finished.** Check the **Package and release** log for uploads to CurseForge and Wago. [The packager requires a tag](https://github.com/BigWigsMods/packager/blob/8b152ed271e91433e57db540a0a333c818b18402/release.sh#L3291-L3294) to publish on GitHub, so an untagged alpha has no GitHub Release.

Publishing runs share the [concurrency group](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency) `release-publishing`. A new run leaves the active run alone but can replace a pending one. Parser checks run independently.

GitHub keeps `db` and `db-output` for seven days. Neither includes the per-commit checksums required by [db-sync](../.contrib/db-sync/README.md).
