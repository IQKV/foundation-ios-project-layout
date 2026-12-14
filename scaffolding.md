# Scaffolding a New Project from This Template

Every token that must be replaced when creating a new project from
`foundation-ios-project-layout`, and the files that reference it.

---

## Token Map

The example column uses a hypothetical **acme-app** project.

| Token                                 | Kind                                        | Example replacement |
| ------------------------------------- | ------------------------------------------- | ------------------- |
| `foundation-ios-project-layout`       | repository name                             | `acme-app`          |
| `@iqkv/foundation-ios-project-layout` | package name                                | `@iqkv/acme-app`    |
| `AppName`                             | Xcode target / Swift module / source folder | `AcmeApp`           |
| `com.iqkv.AppName`                    | bundle identifier                           | `com.iqkv.acmeapp`  |

`AppName` must be a valid Swift identifier (no hyphens), so it also renames the
`AppName/` source folder, the `AppNameTests/` and `AppNameUITests/` test folders,
and the `AppName/App/AppNameApp.swift` entry point. The inner layout (`App/`,
`Core/`, `Features/`, `Resources/`) is fixed — only the leaf files carry the token.

---

## Step-by-Step

### 1. Copy and rename the repository

```bash
cp -r foundation-ios-project-layout acme-app
cd acme-app
```

### 2. Global text replacement

```
foundation-ios-project-layout         →  acme-app
@iqkv/foundation-ios-project-layout   →  @iqkv/acme-app
AppName                               →  AcmeApp
com.iqkv.AppName                      →  com.iqkv.acmeapp
```

Common places: `README.md`, `package.json`, `project.yml`, `Makefile`,
`.swiftlint.yml`, `.swiftformat`, `AppName/`, `docs/**`, `.github/**`,
`.devcontainer/devcontainer.json`, `scaffolding.md`.

### 3. Rename the app folder and entry point

```bash
git mv AppName AcmeApp
git mv AppNameTests AcmeAppTests
git mv AppNameUITests AcmeAppUITests
git mv AcmeApp/App/AppNameApp.swift AcmeApp/App/AcmeAppApp.swift
```

### 4. Update `package.json`

| Field         | Value                    |
| ------------- | ------------------------ |
| `name`        | `@iqkv/acme-app`         |
| `description` | your project description |

### 5. Verify

On macOS with Xcode 26:

```bash
pnpm install
pnpm run formatter:check
make generate
make lint
make build
make test
```

### 6. Delete this file

```bash
git rm scaffolding.md
```

---

## Checklist

- [ ] Repository and package renamed
- [ ] `AppName` token replaced everywhere (including the source folder, test folders, and entry-point file)
- [ ] Bundle identifier updated
- [ ] `package.json` name and description updated
- [ ] `.devcontainer` updated
- [ ] `make generate`, `make lint` and `make test` pass
- [ ] CI green
- [ ] `README.md` rewritten
- [ ] `scaffolding.md` deleted
