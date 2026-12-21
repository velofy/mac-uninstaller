# Safety and limitations

What Uninstaller protects, what it never touches, and the real limits of its app list, orphan detection and Trash-only removal.

## Safety design

- **Trash only.** Removal uses `FileManager.trashItem`. Nothing is erased outright, so items can be restored until you empty the Trash.
- **Explicit confirmation.** A dialog shows the item count and total size before anything moves.
- **Bundle id matching.** Files are matched on exact bundle ids or dot-bounded forms, never on a bare substring. See [How matching works](how-matching-works.md).
- **Name matches are opt-in.** Folders named after the app are unchecked by default.
- **Apple and shared identifiers are protected.** `com.apple.*`, `CloudKit`, `GeoServices` and `Google` are never offered.
- **Scoped to your Library.** Searches and removals use `~/Library` folders on a fixed list, plus the `.app` bundle itself.
- **Per-item results.** One failure does not abort the batch.

## What it never touches

- System-wide `/Library`, including `/Library/LaunchDaemons` and `/Library/LaunchAgents`.
- `/System/Applications` (not scanned).
- Library folders outside the fixed list, such as `Keychains`, `Mail`, `Messages` and `Safari`, and your Documents, Downloads or Desktop folders.
- The Trash itself: it never empties it.

## Limitations

### Removal is limited to what the scanners list

The list of folders is enforced by what the scanners return. The removal step itself trashes whatever paths it is given and does not check them against the list again.

### The app list is shallow

Only the top level of `/Applications`, `~/Applications` and `/Applications/Utilities` is scanned. Apps inside a subfolder (for example a vendor folder in `/Applications`) or in other places such as Downloads are not listed. Drop them onto the window instead. Since they are not listed, their bundle ids are also missing from the installed set that Cleanup uses to find orphans (see below).

### Orphan detection can over-report

An entry is an orphan when its bundle-id-shaped name does not exactly equal an installed app's bundle id. That means:

- An app installed outside the three scanned folders looks uninstalled, and its support files can be listed as orphans, pre-checked.
- A folder for a helper, extension or plug-in whose id extends the main app's id (for example `com.foo.bar.helper` while `com.foo.bar` is installed) is not tied back to the installed app, and can be listed as an orphan, pre-checked.

Review the Orphaned leftovers group before you confirm, and uncheck anything that belongs to an app you still use. Because removal goes to the Trash, a mistake can be undone until you empty it, but the app may need its data to be restored.

### Caches and logs are broad

Every entry in `~/Library/Caches` and the log folders is listed, except protected names. They are unchecked by default. Caches are regenerable, but an app can be slow on its next launch.

### Dropped apps are not guarded

When you drop a `.app` onto the window, the bundle is added to the selection without the protected-identifier check (that check applies to library files). The code does not add its own guard here. If macOS refuses to move a protected system app, it appears as a failed item.

### Running apps and launch items

The app does not check whether the target is running and does not unload launch agents. Quit the app first. Moving a LaunchAgent property list to the Trash does not by itself stop a job that is already loaded.

### Not covered

- System-wide locations in `/Library`, receipts, kernel or system extensions, and login items registered elsewhere.
- Package manager installs, such as Homebrew casks, are not tracked.
- Apps installed outside `/Applications`, `~/Applications` and `/Applications/Utilities` unless dropped in.

### Permissions

Some protected folders need Full Disk Access to be scanned. The app does not detect or explain a missing grant. See [First run and permissions](first-run.md).

### Distribution

The build is ad-hoc signed, not notarized, and not sandboxed. There is no Mac App Store version.
