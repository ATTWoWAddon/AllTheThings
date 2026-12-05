# Authoring ATT settings pages

Use `settings.CreateOptionSections` for a page with several kinds of controls.
Use `settings.CreateCheckList` when a page is organized around groups of
checkboxes that players can collapse or toggle together.

## Register a page

Create the page with `settings:CreateOptionsPage(title, parentTitle)`. Pass
localized titles from `app.L` so the page appears under the same parent in
every locale. For a new page file, add a `<Script>` entry after the builders
and its parent page in [Settings.xml](../src/Settings/Settings.xml).

This excerpt from the Reporting page shows how a parent checkbox controls
whether a second one can be used. Both values use existing tooltip settings.
[Full Reporting page](../src/Settings/Pages/Features%20-%20Reporting.lua)

```lua
local _, app = ...
local L, settings = app.L, app.Settings
local page = settings:CreateOptionsPage(L.REPORTING_LABEL, L.FEATURES_PAGE)

settings.CreateOptionSections(page, {
    {
        title = L.REPORTING_LABEL,
        options = {
            {
                type = "check",
                key = "Report:CompletedQuests",
                text = L.REPORT_COMPLETED_QUESTS_CHECKBOX,
                tooltip = L.REPORT_COMPLETED_QUESTS_CHECKBOX_TOOLTIP,
            },
            {
                type = "check",
                key = "Report:UnsortedQuests",
                text = L.REPORT_UNSORTED_CHECKBOX,
                tooltip = L.REPORT_UNSORTED_CHECKBOX_TOOLTIP,
                indent = 1,
                requires = { "Report:CompletedQuests" },
            },
        },
    },
})
```

## Option sections

Supply an ordered list of sections, each with a `title` and an `options` list.
To include an entry only on certain clients, use `condition and { ... } or false`
in the list. This keeps later entries reachable by `ipairs`. The same pattern
works for check list groups and items. [Option section builder](../src/Settings/Option%20Sections.lua)

| Option type | Fields and behavior |
| --- | --- |
| `check` | `text` labels the checkbox and `tooltip` supplies hover text. The control reads and writes a boolean. Set `wip = true` to show the work-in-progress indicator. |
| `slider` | Supply a unique frame `name`, a numeric tooltip setting `key` and a numeric `format` such as `"%.0f"`. Use `min`, `max` and `step` for its range and increment. Use `text` for a visible label or `search` to make an unlabeled slider searchable. |
| `dropdown` | Supply `text`, a `key` or `setting` for the frame name, and `choices`. Each choice has a stored `value` and a display `text`. Supply an array or a function returning one. `width` sizes the button and `labelWidth` reserves space for its label. |
| `color` | Supply `text`, `get()` returning red, green, blue and optionally alpha, and an `OnClick` handler that opens the picker. |
| `buttons` | Supply a `buttons` array. Each button takes `text`, `OnClick` and optional `tooltip`, `usable()` and `isActive()`. The last callback controls the highlight. `perRow` defaults to three. |
| `text` | The `text` field displays a wrapped explanation. The settings search indexes controls and skips this paragraph. |

For a multi-select dropdown, set `multi = true` and provide
`isSelected(value)`, `toggle(value)` and `getText()`. Selecting a choice calls
`toggle`, keeps the menu open and refreshes the label using `getText`. For a working
example, see the sound pack selector in the [Audio page](../src/Settings/Pages/Features%20-%20Audio.lua).

| Option field | How the builder uses it |
| --- | --- |
| `key`, `setting` | Checks and single-select dropdowns read and write a tooltip setting by `key`, or a general setting by `setting`. For a general boolean setting, `inverse` reverses its meaning in the control. Sliders always store their value under the tooltip setting `key`. |
| `get()`, `set(value)` | Override reading and writing independently on checks and single-select dropdowns. A custom setter receives the displayed value, including when `inverse` is set. |
| `isChanged()`, `reset()` | Built-in settings have default tracking. Supply both callbacks for custom state so the changed indicator and section reset can restore its default. |
| `usable()`, `requires`, `requiresAny` | Checks, sliders, dropdowns and color controls evaluate these together. The predicate must pass, every tooltip key in `requires` must be enabled, and at least one key in `requiresAny` must be enabled when supplied. |
| `indent`, `advanced` | `indent` sets the number of indentation steps. An advanced option appears when Advanced Options is on or its value differs from its default. |
| `OnChanged`, `OnRefresh(frame)` | Checks and single-select dropdowns invoke `OnChanged()` after a write. Sliders invoke their change callback with the slider frame. Checks and dropdowns support `OnRefresh(frame)` after the builder updates their state. |

For a live preview beside the controls, pass `{ preview = title, Update = function(preview) ... end }`
as the third argument and add rows with `preview:AddLine(left, right, options)`.
For explanatory notes, pass `{ notes = { { title = title, text = text } } }`.
The optional fourth argument places the controls in a specific column using
`left`, `right`, `top` and optional `bottom` offsets.
[Tooltip preview example](../src/Settings/Pages/Interface%20-%20Tooltips.lua)

## Grouped check lists

Call `settings.CreateCheckList(page, list)`. Clicking a group title expands or
collapses it. Its checkbox enables usable items in a partially checked group,
and disables usable items when every item is checked. It reads the same
`get()` and `usable()` callbacks as the individual checkboxes.
[Check list builder](../src/Settings/Check%20List.lua) · [Unobtainables page](../src/Settings/Pages/General%20-%20Unobtainables.lua)

| Scope | Fields |
| --- | --- |
| List | `groups` is the ordered group list. Optional `text` introduces the page, `top` reserves space above the groups, and `columns` defaults to one. Items fill each column from top to bottom. `usable()` controls whether the list's items can be toggled. |
| Group | `title` and an ordered `items` list define the group. Optional `text` appears below the heading. Use `collapsed = true` to start with the items hidden. |
| Item | Supply `text`, `get()` for the checked state and `set(checked)` to apply changes. `tooltip` provides hover help. For a single-column layout, use `description` for text beside the checkbox. The first line is shown. |
| Item behavior | `indent` sets indentation. `usable()` can disable an individual item, including during group toggles. `isDefault()` colors the label for an item enabled by default. `isChanged()` reports a difference from the default to the settings UI. |
