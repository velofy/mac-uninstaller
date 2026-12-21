# Troubleshooting

Fixes for common Uninstaller issues: an app that is not listed, items that could not be removed, and build errors.

## An app is not in the list

The list covers the top level of `/Applications`, `~/Applications` and `/Applications/Utilities`, and hides apps with `com.apple.*` identifiers. For anything else, drag the `.app` onto the right-hand pane.

## "could not be removed (permission)"

Some items failed to move to the Trash. This usually means the file is owned by another user or protected by macOS. The app does not ask for administrator rights. Move the item to the Trash from Finder, which can ask for authentication, or check the app's location and ownership.

## Leftovers I expected are missing

Only bundle-id matches in the 13 listed `~/Library` folders and same-name folders in Application Support, Caches and Logs are found. Files in system-wide `/Library`, or under names that do not include the bundle id, are not. Data in protected folders may need Full Disk Access to be seen.

## Cleanup lists something that belongs to an installed app

See the orphan notes in [Safety and limitations](safety-and-limitations.md). Uncheck those items. If it was already moved, restore it from the Trash with Put Back.

## The app looks frozen at "Scanning"

Size calculation walks each folder in full, so large directories take time. Sizes stream in as they complete.

## Build fails

- Confirm the toolchain: `swift --version`. The package uses swift-tools-version 6.0 (Swift language mode 5) and macOS 14.
- Install the Command Line Tools with `xcode-select --install` if `swift` is missing.
- Use `swift build` first to see compile errors, then `Scripts/make-app.sh`.
