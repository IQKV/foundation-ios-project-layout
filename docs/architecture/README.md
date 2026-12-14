## 🏗️ Architecture Overview

`AppName` is a bare-minimum SwiftUI app: one window, one entry point, and a thin
navigation root over a single feature view.

### Layers

- **App** — `AppName/App/AppNameApp.swift` declares the `@main` entry point and the `WindowGroup`. `AppName/App/RootView.swift` is the navigation root: a `NavigationStack` that hosts the first feature.
- **Features** — `AppName/Features/Home/HomeView.swift` is the only view in the starter. Add one folder per feature under `AppName/Features/`.
- **Core** — `AppName/Core/` holds cross-feature building blocks. `DesignSystem/AppTheme.swift` seeds the design tokens (`accent`); `Extensions/Bundle+APIBaseURL.swift` reads the API base URL configured per build configuration.
- **Resources** — `AppName/Resources/` holds the asset catalog and other bundled resources.
- **State** — none yet. Prefer SwiftUI's own `@State` / `@Observable` before reaching for a ViewModel layer.

### Data flow

A view reads its state directly today. When the app gains a data layer, introduce it
behind a protocol and inject it through the SwiftUI `Environment`.

### Testing

The starter ships two test targets, each with a single smoke test:

- `AppNameTests` (`bundle.unit-test`) — unit tests, e.g. `@testable import AppName`.
- `AppNameUITests` (`bundle.ui-testing`) — UI tests driving `XCUIApplication`.

Both are wired into the `AppName` scheme's Test action (Cmd+U). Add more tests as
the app grows; switch to Swift Testing (`@Test`) if you prefer it.

### Extending

Add a feature as a folder under `AppName/Features/` containing its views (and, when
needed, an `@Observable` model). Wire it into `HomeView` or a new navigation root.
