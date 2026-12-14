# iOS App Starter Kit 🚀

Minimal, current SwiftUI starter for new iOS apps on the iQ Key Value platform. A bare-minimum app, an XcodeGen project spec, current Swift linting and formatting, and runbooks — with nothing to delete before you start building.

## About

- **SwiftUI only**, iOS 26, Swift 6 language mode (Xcode 26 / Swift 6.2 toolchain)
- **Bare-minimum app** — an `@main` entry point, a `RootView` navigation root, and a single `HomeView`
- **XcodeGen** — `AppName.xcodeproj` is generated from [project.yml](project.yml) and never committed
- **SwiftLint + SwiftFormat** with a [Makefile](Makefile) and GitHub Actions CI
- **Repository hygiene** — docs skeleton, community health files, git hooks, dev container, release tooling
- **Agent guidance** — [AGENTS.md](AGENTS.md) describing the working agreement and quality gates

## Template Usage

1. Click **[Use this template](https://github.com/IQKV/foundation-ios-project-layout/generate)** to create your repository
2. Run through [scaffolding.md](scaffolding.md) to replace the `foundation-ios-project-layout` and `AppName` tokens
3. Rewrite this `README.md` — use [README.template.md](README.template.md) as the target structure
4. Delete `scaffolding.md` when you are done

## Requirements

- macOS with **Xcode 26** (Swift 6.2 toolchain)
- `brew install xcodegen swiftlint swiftformat`
- Node.js >= 24.11.0 & pnpm (repository tooling: git hooks, commitlint, release)

## Quick Start

```bash
# Clone the repository (or create one from the template)
git clone https://github.com/IQKV/foundation-ios-project-layout.git my-ios-app
cd my-ios-app

# Install repository tooling (git hooks, commitlint, release)
pnpm install

# Generate the Xcode project from project.yml
make generate
open AppName.xcodeproj
```

Build and run with Xcode (Cmd+R), or from the command line.

## Runbook

| Task                   | Command            |
| ---------------------- | ------------------ |
| Generate the project   | `make generate`    |
| Lint (as CI does)      | `make lint`        |
| Auto-format            | `make format`      |
| Build (iOS Simulator)  | `make build`       |
| Run tests              | `make test`        |
| Remove generated files | `make clean`       |
| Git hooks + tooling    | `pnpm install`     |
| Release                | `pnpm run release` |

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
├── .swiftlint.yml            # SwiftLint rules
├── .swiftformat              # SwiftFormat rules
├── .devcontainer/            # Dev container definition
├── .github/                  # Workflows, community health files, issue/PR templates
├── .husky/                   # Git hooks
├── docs/                     # API / architecture / deployment documentation
├── AGENTS.md                 # Working agreement and quality gates
└── scaffolding.md            # Token map for instantiating the template
```

## Documentation

- [Architecture Overview](docs/architecture/README.md)
- [Deployment Guide](docs/deployment/README.md)
- [API](docs/api/README.md)
- [Contributing Guidelines](.github/CONTRIBUTING.md)

## 📜 License

MIT License — see [LICENSE](LICENSE).
