# Uninstaller overview

A native macOS app that removes an app and its leftover files in one step and reclaims space, always through the Trash.

Uninstaller is a native macOS app, built with SwiftUI, that removes an application together with the files it scatters across your Library, and that reclaims space from orphaned support files, caches and logs. Everything it removes goes to the Trash, so you can restore it until you empty the Trash.

It has two tabs:

- **Apps**: pick an installed app, or drop a `.app` onto the window. Uninstaller lists the bundle plus every associated file it finds, with sizes, and moves the ones you select to the Trash.
- **Cleanup**: scans for orphaned leftovers (support files whose app is no longer installed), caches, and logs with crash reports.

## Quick start

```sh
git clone https://github.com/velofy/mac-uninstaller.git
cd mac-uninstaller
Scripts/make-app.sh --install
```

This builds the app, copies it to `/Applications/Uninstaller.app` and opens it. There are no releases yet, so building from source is the only install route. See [Installation](installation.md).

## What it does

- Lists apps found in `/Applications`, `~/Applications` and `/Applications/Utilities`.
- Finds leftovers in 13 areas of `~/Library`, matched by bundle identifier. See [How matching works](how-matching-works.md).
- Shows folders that merely share the app's name as unchecked suggestions.
- Asks for confirmation with the item count and total size before anything moves.
- Uses `FileManager.trashItem` for every removal. It never uses `rm`.

## What it does not do

- It does not delete permanently and does not empty the Trash.
- It does not touch system-wide `/Library`, only your `~/Library`, and it never offers Apple identifiers (`com.apple.*`).
- It does not stop a running app or unload launch agents before removal.
- It does not uninstall Apple's system apps from `/System/Applications`.

Read [Safety and limitations](safety-and-limitations.md) before you clean up, in particular the notes on Cleanup and orphan detection.

## Requirements

macOS 14 or later (`LSMinimumSystemVersion` and `Package.swift`). The README says it runs on Apple silicon. Building needs a Swift toolchain (Xcode or the Command Line Tools); no Xcode project is required.

## Where to go next

- [Installation](installation.md)
- [First run and permissions](first-run.md)
- [Using Uninstaller](using-uninstaller.md)
- [How matching works](how-matching-works.md)
- [Safety and limitations](safety-and-limitations.md)
- [Troubleshooting](troubleshooting.md)
- [Development](development.md)
- [Changelog and status](changelog.md)

## Pages

- [Installation](installation.md) — Build and install Uninstaller from source with Scripts/make-app.sh. There are no releases or Homebrew cask yet.
- [First run and permissions](first-run.md) — What to expect when you first open Uninstaller, and the one optional macOS permission that gives a deeper scan.
- [Using Uninstaller](using-uninstaller.md) — How to uninstall an app and its leftovers on the Apps tab, and how to review and clean space on the Cleanup tab.
- [How matching works](how-matching-works.md) — Exactly which folders Uninstaller scans, how it matches files to an app by bundle id, and what it never offers.
- [Safety and limitations](safety-and-limitations.md) — What Uninstaller protects, what it never touches, and the real limits of its app list, orphan detection and Trash-only removal.
- [Troubleshooting](troubleshooting.md) — Fixes for common Uninstaller issues: an app that is not listed, items that could not be removed, and build errors.
- [Development](development.md) — Repository layout, build and run commands, and the corecheck assertion runner for Uninstaller's matching and scanning logic.
- [Changelog and status](changelog.md) — Project status for Uninstaller: no releases yet, the history of the main branch, and what is planned in the design spec.
