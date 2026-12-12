# Scaffolding a New Project from This Template

Every token that must be replaced when creating a new project from
`foundation-ios-project-layout`, and the files that reference it.

---

## Token Map

The example column uses a hypothetical **acme-app** project.

| Token                                 | Kind            | Example replacement |
| ------------------------------------- | --------------- | ------------------- |
| `foundation-ios-project-layout`       | repository name | `acme-app`          |
| `@iqkv/foundation-ios-project-layout` | package name    | `@iqkv/acme-app`    |

---

## Step-by-Step

### 1. Copy and rename the repository

```bash
cp -r foundation-ios-project-layout acme-app
cd acme-app
```

### 2. Global text replacement

```
foundation-ios-project-layout  →  acme-app
```

Common places: `README.md`, `package.json`, `docs/**`, `.github/**`,
`.devcontainer/devcontainer.json`, `scaffolding.md`.

### 3. Update `package.json`

| Field         | Value                    |
| ------------- | ------------------------ |
| `name`        | `@iqkv/acme-app`         |
| `description` | your project description |

### 4. Verify

```bash
pnpm install
pnpm run formatter:check
pnpm run lint
```

### 5. Delete this file

```bash
git rm scaffolding.md
```

---

## Checklist

- [ ] Repository and package renamed
- [ ] `package.json` name and description updated
- [ ] `.devcontainer` updated
- [ ] CI green
- [ ] `README.md` rewritten
- [ ] `scaffolding.md` deleted
