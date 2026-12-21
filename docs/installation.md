# Installation

Build and install Uninstaller from source with Scripts/make-app.sh. There are no releases or Homebrew cask yet.

## Routes

- Release download: not available. The repository has no tags or releases yet.
- Homebrew: not available. The `velofy/homebrew-tap` repository has no cask for Uninstaller.
- Build from source: the supported route, below.

## Requirements

- macOS 14 or later.
- A Swift toolchain: Xcode or the Command Line Tools (`xcode-select --install`). Full Xcode is not needed.
- `codesign` (ships with macOS) for the ad-hoc signing step.

## Build and install

```sh
git clone https://github.com/velofy/mac-uninstaller.git
cd mac-uninstaller

# build build/Uninstaller.app
Scripts/make-app.sh

# build, copy to /Applications, and launch
Scripts/make-app.sh --install
```

The script does this, in order:

1. Runs `swift build -c release --product Uninstaller`.
2. Assembles `build/Uninstaller.app` from the binary, `Resources/Info.plist` and `Resources/AppIcon.icns`.
3. Ad-hoc signs the bundle with `codesign --force --deep --sign -`. If signing fails, it says so and continues; the app still runs locally.
4. With `--install`: replaces `/Applications/Uninstaller.app`, removes the quarantine attribute from it, and opens it.

Because you build the app yourself and the script clears quarantine, macOS does not show the "unidentified developer" prompt for the installed copy. If you copy `build/Uninstaller.app` somewhere else or move it to another Mac, Gatekeeper may prompt, because the signature is ad hoc and the app is not notarized.

## Run without installing

```sh
swift run Uninstaller
```

This starts the app from the terminal using a debug build.

## Uninstall Uninstaller

Delete `/Applications/Uninstaller.app`. The app writes no settings or data of its own.
