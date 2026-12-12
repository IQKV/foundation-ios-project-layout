## 🏗️ Architecture Overview

`AppName` is a bare-minimum SwiftUI app: one window, one entry point, one view.

### Layers

- **App** — `AppName/AppNameApp.swift` declares the `@main` entry point and the `WindowGroup`.
- **Views** — `AppName/ContentView.swift` is the only view in the starter. Add feature views here (one folder per feature) as the app grows.
- **State** — none yet. Prefer SwiftUI's own `@State` / `@Observable` before reaching for a ViewModel layer.

### Data flow

A view reads its state directly today. When the app gains a data layer, introduce it
behind a protocol and inject it through the SwiftUI `Environment`.

### Testing

No test target ships with the starter. Add one (a `Tests` target in `project.yml`)
when the first non-trivial logic lands, using Swift Testing (`@Test`).

### Extending

Add a feature as a folder under `AppName/` containing its views (and, when needed, an
`@Observable` model). Wire it into `ContentView` or a new navigation root.
