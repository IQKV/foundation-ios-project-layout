## 📜 Deployment Guide

### Build

Requires macOS with Xcode 26.

```bash
make generate   # xcodegen generate
make build      # xcodebuild build for the iOS Simulator
```

Select a signing team (or set `DEVELOPMENT_TEAM`) before building for a device or
archiving.

### Configuration

Build settings live in `project.yml`; edit them there and re-run `make generate`.
There is no committed `Info.plist` — Xcode generates it from the `INFOPLIST_KEY_*`
build settings in `project.yml`.

### Distribution

Sign and distribute through Xcode's Organizer (TestFlight / App Store). Archive
the `AppName Staging` scheme for staging builds (`com.iqkv.AppName.staging`);
`com.iqkv.AppName` stays the production identifier. Drop a 1024×1024 PNG into the
empty `AppIcon` set in `AppName/Resources/Assets.xcassets` and add a
`PrivacyInfo.xcprivacy` before submitting.

### CI/CD

- `swiftlint.yml` — SwiftLint (strict) on pull requests.
- `swiftformat.yml` — SwiftFormat `--lint` on macOS.
- `build-ios-project.yml` — generates the project with XcodeGen and builds it for the iOS Simulator.
- `check-commit-message.yml`, `check-pr-title.yml` — Conventional Commits and PR titles.
- `build-nodejs-project.yml` — checks the repository's Node tooling.
