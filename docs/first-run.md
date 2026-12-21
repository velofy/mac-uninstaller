# First run and permissions

What to expect when you first open Uninstaller, and the one optional macOS permission that gives a deeper scan.

## First launch

The app opens a single window titled Uninstaller (default 940 by 640 points, minimum 820 by 560) and immediately scans the app folders. The list appears first and sizes fill in as they are calculated.

## Permissions

Uninstaller does not declare any permission usage strings in its `Info.plist` and does not show a permission prompt of its own.

- No Accessibility, Automation, or network permission is used.
- Full Disk Access is optional. Files in your own `~/Library` can be moved to the Trash without it. The README notes that a few protected folders (Safari, Mail and Messages data) need Full Disk Access to scan, and that granting it in System Settings, Privacy & Security, Full Disk Access gives a deeper sweep. The app has no code that detects a missing grant or opens that settings pane, so if a folder is unreadable it is simply not listed.
- Removing an app from `/Applications` or an item you do not own can fail with a permission error. The app reports those as items that "could not be removed (permission)". It does not request administrator rights.

## The app is not sandboxed or notarized

An uninstaller cannot work in the App Sandbox, and the build is ad-hoc signed. See [Installation](installation.md).

## Next

Read [Using Uninstaller](using-uninstaller.md) and [Safety and limitations](safety-and-limitations.md).
