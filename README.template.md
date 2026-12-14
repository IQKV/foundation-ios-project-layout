# Project Name 🚀

<!-- TEMPLATE: This README.template.md is a starter template. Copy parts into your real README.md and replace placeholders. -->

<details>
  <summary><strong>How to use this template (click to expand)</strong></summary>

1. Rename the title above to your project name and optionally add a logo below it.
2. Add badges (CI, tests, coverage, license) under the title.
3. Fill each section below with your actual project content.
4. Replace placeholder commands and code blocks with real ones.
5. Remove this guidance block when you are done.

</details>

> **One-line value proposition** — what problem does this solve and who is it for?

[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## 🎯 What Is This?

Two or three sentences describing the project:

- **🎯 Purpose**: what it does (not how)
- **💡 Key benefit**: why someone should care
- **✅ Status**: production-ready, experimental, or in development
- **🔧 Use case**: when to use it

## ⚡ Quick Start

This project is a SwiftUI app built with Xcode 26 (iOS 26, Swift 6 language mode).
The Xcode project is generated from `project.yml`.

```bash
# Install repository tooling and hooks
pnpm install
brew install xcodegen swiftlint swiftformat

# Generate the Xcode project and open it
make generate
open AppName.xcodeproj
```

Build and run with Xcode (Cmd+R).

## 📖 Usage

Describe the app's main flows and where the entry point lives
(`AppName/App/AppNameApp.swift` → `RootView.swift` → `Features/Home/HomeView.swift`).

## 🏗️ Architecture

Briefly describe the components and how they fit together. The starter is a thin
`NavigationStack` root over a single SwiftUI view; add feature folders under
`AppName/Features/` as it grows.

## 🔧 Configuration

Build settings live in `project.yml`; per-configuration values live in
`Config/*.xcconfig`, where `Debug.xcconfig`, `Staging.xcconfig` and
`Release.xcconfig` each `#include "Shared.xcconfig"`. The `configs:` map gives
`Staging` the `release` build type, so it is optimized like Release and differs
only in its API URL. Edit them and re-run `make generate`.

The `AppName` scheme runs and archives Debug and Release; the `AppName Staging`
scheme does the same for Staging. Staging carries a `.staging` bundle-id suffix
and the "AppName Staging" display name, so it installs next to the production
build.

Values reach the app through `INFOPLIST_KEY_*` settings — `API_BASE_URL` becomes
`APIBaseURL` in the generated Info.plist, read with `Bundle.main.apiBaseURL`
(`Core/Extensions/Bundle+APIBaseURL.swift`). There is no committed `Info.plist`;
Xcode generates it. For compile-time branching, use `#if DEBUG` (only the Debug
configuration sets the `DEBUG` compilation condition).

## 🧪 Development

```bash
make lint     # swiftlint --strict + swiftformat --lint
make format   # apply SwiftFormat
make build    # xcodebuild build for the iOS Simulator
make test     # xcodebuild test (unit + UI) on the iOS Simulator
```

## 📜 License

MIT License — see [LICENSE](LICENSE).
