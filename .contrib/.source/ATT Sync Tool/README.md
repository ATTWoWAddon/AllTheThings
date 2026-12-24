# ATT Sync Tool

Combines the characters that AllTheThings saved on several World of Warcraft
accounts, so every account shows the progress of all of them. It does the same
as the in-game sync (`/attsync`), without having two characters online.

It needs Windows with .NET Framework 4.8.1, which current Windows 11 versions
include. It is a single file: `.contrib/.tools/ATT Sync Tool.exe`.

## Use

1. Log out of every account and close World of Warcraft. The game writes its
   saved data on logout and would overwrite the result.
2. Open the tool and pick the game version.
3. Untick accounts or characters you don't want to combine. The list shows what
   changes on how many accounts. Nothing is written yet.
4. Click **Combine accounts**, then log in. ATT counts the new characters.

Every account needs a current ATT version, and must have logged in with ATT once.

If an account is on another computer, copy its game version folder structure
(`_retail_\WTF\Account\<name>\SavedVariables\AllTheThings.lua`) and add the copy
with **Add WoW folder...**. Copy the combined file back afterwards.

## Game versions

Each game version folder (`_retail_`, `_classic_`, `_classic_era_`,
`_anniversary_`, `_forever_`, ...) is a separate list. They don't share
completion, and the tool refuses to combine two of them.

- **Forever Hardcore:** it isn't known yet if Hardcore shares collections with
  the other rulesets. Characters that ATT saw on Hardcore are unticked and stay
  on their account. ATT records the ruleset at login, so a character that hasn't
  logged in with a recent version shows none and has to be unticked by hand.
- **Classic Era:** Era, Hardcore and Season of Discovery share one folder, and
  ATT doesn't record which one a character belongs to. Untick by hand.

## Rules

- The copy with the newest `lastPlayed` wins, for each character.
- The Warband Cache, ignored characters, and account-specific fields such as
  custom collections are never copied.
- Only `ATTCharacterData` changes. ATT rebuilds the character-based part of its
  account-wide data at login. Collections the game reports for a whole account,
  such as appearances, are not copied, as in the in-game sync.

## Backups

The old files are copied to `_att_\Backups\<game version>\<date>` in the World of
Warcraft folder before anything is written. **Undo last combine** puts them back.
Old backups are never deleted automatically.

## Tests

See the header of [Sync.Tests.ps1](tests/Sync.Tests.ps1).
