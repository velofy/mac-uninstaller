# How matching works

Exactly which folders Uninstaller scans, how it matches files to an app by bundle id, and what it never offers.

This page is taken from the `UninstallerCore` source at the current main branch.

## Which apps are listed

The app list scans these folders, one level deep and skipping hidden files, for items ending in `.app`:

- `/Applications`
- `~/Applications`
- `/Applications/Utilities`

`/System/Applications` is not scanned. Apps whose bundle identifier is protected (see below) are hidden. The bundle identifier is read from `Contents/Info.plist`.

## Where leftovers are searched

For a chosen app, the finder looks inside these 13 folders of your `~/Library` (never system-wide `/Library`):

- Application Support
- Caches
- Preferences
- Logs
- Saved Application State
- Containers
- Group Containers
- HTTPStorages
- WebKit
- Cookies
- Application Scripts
- LaunchAgents
- Internet Plug-Ins

Only direct children of those folders are considered. The `.app` bundle itself is always the first item.

## Matching by bundle id

A child of those folders matches an app with bundle id `com.foo.bar` when its name, after removing a trailing `.plist`, `.savedState` or `.binarycookies`, is one of:

- exactly `com.foo.bar`
- `com.foo.bar.` followed by anything (for example `com.foo.bar.helper`)
- anything followed by `.com.foo.bar` (for example `group.com.foo.bar` or `TEAMID.com.foo.bar`)
- containing `.com.foo.bar.` in the middle

A bare substring never matches, so `com.foo.barbecue` is not swept up with `com.foo.bar`. These matches are pre-selected.

## Matching by name

If a child of Application Support, Caches or Logs has a name equal to the app's display name (case-insensitive, for example `Spotify`), it is listed as a name match. Name matches are unchecked and labelled "name match, verify before removing". Other folders are never name-matched.

If two rules hit the same path, the bundle id match wins.

## Cleanup scan

- **Orphaned leftovers** look at Application Support, Preferences, Containers, Saved Application State, HTTPStorages, WebKit and Application Scripts. An entry counts when its name, after removing the known suffixes, looks like a bundle id (at least three dot-separated labels made of letters, digits and hyphens), is not protected, and does not exactly equal the bundle id of an installed app. Matches are pre-selected.
- **Caches** list every child of `~/Library/Caches`, except protected names. Unchecked.
- **Logs and crash reports** list every child of `~/Library/Logs`, `~/Library/Logs/DiagnosticReports` and `~/Library/Application Support/CrashReporter`, except protected names. Unchecked.

## Protected identifiers

These are never offered as leftovers or cleanup items:

- any name starting with `com.apple.`
- the exact names `com.apple`, `CloudKit`, `GeoServices` and `Google`

## Removal

`Remover` calls `FileManager.trashItem(at:resultingItemURL:)` on each selected path, one at a time. A failure on one item does not stop the others, and each failure is counted and reported. Nothing in the code calls `removeItem` or runs `rm`.
