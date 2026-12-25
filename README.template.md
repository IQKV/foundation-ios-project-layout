# Project Name

<!-- Replace the title above with your app name. Optionally add one quiet badge line:
[![License](https://img.shields.io/github/license/ORG/REPO?style=flat-square)](LICENSE) -->

Short description of what this app does and who it is for.

## About

<!-- Describe the problem this app solves and the value it delivers. Up to one short line per bullet. -->

- **Capability** — a short, concrete description.
- **Capability** — a short, concrete description.
- **Who it's for** — the user this app serves.

## Tech Stack

- SwiftUI, iOS 26, Swift 6 language mode
- Xcode 26 / Swift 6.2 toolchain
- XcodeGen for project generation
- SwiftLint + SwiftFormat for linting and formatting
- Node.js & pnpm for repository tooling (git hooks, commitlint, release)

## Prerequisites

- macOS with **Xcode 26** (Swift 6.2 toolchain)
- `brew install xcodegen swiftlint swiftformat`
- Node.js & pnpm (repository tooling: git hooks, commitlint, release)

## Quick Start

```bash
# Install repository tooling and hooks
pnpm install
brew install xcodegen swiftlint swiftformat

# Generate the Xcode project and open it
make generate
open AppName.xcodeproj
```

Build and run with Xcode (Cmd+R).

## Usage

Describe the app's main flows and where the entry point lives
(`AppName/App/AppNameApp.swift` → `RootView.swift` → `Features/Home/HomeView.swift`).

## Configuration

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

## Runbook

| Task                   | Command         |
| ---------------------- | --------------- |
| Generate the project   | `make generate` |
| Lint (as CI does)      | `make lint`     |
| Auto-format            | `make format`   |
| Build (iOS Simulator)  | `make build`    |
| Run tests              | `make test`     |
| Remove generated files | `make clean`    |

## Project Structure

```
.
├── AppName/                  # SwiftUI app source
│   ├── App/                  # @main entry point (AppNameApp) + root navigation (RootView)
│   ├── Core/                 # cross-feature building blocks
│   ├── Features/             # one folder per feature (Home)
│   └── Resources/            # asset catalogs and bundled resources
├── AppNameTests/             # unit tests (XCTest)
├── AppNameUITests/           # UI tests (XCUITest)
├── Config/                   # Debug / Staging / Release xcconfig
├── project.yml               # XcodeGen spec — the .xcodeproj is generated from this
├── Makefile                  # generate / lint / format / build / test
└── docs/                     # API / architecture / deployment documentation
```

## Documentation

- [Architecture Overview](docs/architecture/README.md)
- [Deployment Guide](docs/deployment/README.md)
- [API](docs/api/README.md)
- [Contributing Guidelines](.github/CONTRIBUTING.md)

## Contributing

Please read our [Contributing Guidelines](.github/CONTRIBUTING.md) and [Code of Conduct](.github/CODE_OF_CONDUCT.md).

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
