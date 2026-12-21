# Using Uninstaller

How to uninstall an app and its leftovers on the Apps tab, and how to review and clean space on the Cleanup tab.

## Apps tab

1. Choose an app from the list on the left, or use the Search apps field. Each row shows the icon, name, bundle identifier and size. You can also drag a `.app` from Finder onto the right-hand pane.
2. The right pane lists what was found, grouped by category (Application, Application Support, Caches, Preferences and so on), each with a checkbox and a size.
3. Review the selection.
   - Items matched by bundle identifier are pre-checked, including the app bundle itself.
   - Items marked "name match, verify before removing" are unchecked. They are folders whose name equals the app's name. Check them only if you are sure.
4. Use Select all or None if you want to change the whole selection.
5. Click Uninstall. A dialog asks "Move N items to the Trash?" and shows the size. Choose Move to Trash.
6. The result line reads "Moved N items to the Trash." If some items failed it reads "Moved N to the Trash, M could not be removed (permission)." The app list then refreshes.

Because everything goes to the Trash, you can put items back from there until you empty it.

## Cleanup tab

Opening the tab runs a scan. The Rescan button repeats it. Results are in three groups, each with a total size, and items are sorted largest first:

- **Orphaned leftovers**: support files whose app is no longer installed. Pre-checked.
- **Caches**: regenerable data in `~/Library/Caches`. Unchecked.
- **Logs and crash reports**: files in `~/Library/Logs`, `~/Library/Logs/DiagnosticReports` and `~/Library/Application Support/CrashReporter`. Unchecked.

Each group has All and None buttons. Click Clean Up, confirm, and the selected items go to the Trash. The tab then rescans.

Orphan detection has caveats, described in [Safety and limitations](safety-and-limitations.md). Review the pre-checked orphans before you confirm.
