# Development

Repository layout, build and run commands, and the corecheck assertion runner for Uninstaller's matching and scanning logic.

## Commands

```sh
swift build            # compile the app
swift run corecheck    # run the core matching and scanning assertions
swift run Uninstaller  # run the app from the terminal
```

`corecheck` is a standalone executable that runs under plain Command Line Tools, without XCTest. It builds throwaway `~/Library`-shaped fixtures in a temporary folder and checks the matcher, leftover finder and cleanup scanner. At the time of writing it prints `29/29 checks passed`.

## Layout

```text
Sources/
  UninstallerCore/   AppScanner, LeftoverFinder, CleanupScanner,
                     BundleMatcher, LibraryLocations, SizeCalculator, Remover
  Uninstaller/       SwiftUI app: RootView, AppsView, CleanupView, view models
  corecheck/         assertion runner for the core
Resources/           icon.svg, AppIcon.icns, Info.plist
Scripts/make-app.sh  assemble and install the .app bundle
docs/superpowers/    design spec
```

The core has no SwiftUI dependency so its correctness logic can be tested in isolation. The Swift package defines an `Uninstaller` executable, an `UninstallerCore` library and the `corecheck` executable, for macOS 14.

## Design spec

The original design document is in the repository at `docs/superpowers/specs/2026-07-23-uninstaller-design.md`. It records goals and intent, and it describes some behavior (an in-app Full Disk Access hint, read-only display of `/Library` launch items) that the current code does not implement. Where they differ, the code and this documentation are the reference.

Source and issues: https://github.com/velofy/mac-uninstaller
