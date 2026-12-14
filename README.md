# ReSpotMusic

A Spotify-inspired native iOS music-player interface built with SwiftUI.

## Included
- Dark, green-accented Home, Search, and Your Library screens
- Search across bundled demo track metadata
- Liked Songs with save/unsave controls
- Mini-player and expanded Now Playing screen
- Interactive demo playback controls, shuffle, repeat, and progress slider
- Artwork generated locally with SwiftUI gradients and SF Symbols

## Project scope
ReSpotMusic is a separate native iOS implementation. The Android source code from ReChord is not copied into this SwiftUI project because Android/Kotlin application code cannot run as a native iOS app. ReChord remains the inspiration/reference project; see the original [ReChord repository](https://github.com/dabestakoh/ReChord) and its [GPL-3.0 license](https://github.com/dabestakoh/ReChord/blob/main/LICENSE) for its own source and attribution.

This repository currently contains a UI prototype. It does not stream commercial music, connect to Spotify, or provide actual audio playback. Demo track names and playback controls are for interface demonstration only.

## Build
This project uses XcodeGen. On a Mac with Xcode and XcodeGen installed:

```bash
brew install xcodegen
xcodegen generate
open ReSpotMusic.xcodeproj
```

Select an iPhone simulator and press Run.

## GitHub Actions
Open **Actions → ReSpotMusic iOS Build → Run workflow** to build the unsigned iOS app with GitHub-hosted macOS runners. Installing a signed app on a physical iPhone requires Apple signing and distribution setup.
