# TopToDo

TopToDo is a small macOS Todo app written in Swift and SwiftUI. It supports adding tasks, listing tasks, marking tasks complete, deleting tasks, and saving todos between launches.

The app is built around the "less is more" philosophy: a persistent 5-slot Today Top5 for the things that matter most, plus a longer-term Task Pool of up to 30 tasks. Neither list auto-resets — what you add stays until you complete, move, or delete it.

## Download

The [v1.4.0 release](https://github.com/JBNg1209/TopToDo/releases/tag/v1.4.0) runs on Apple silicon Macs with macOS 14 or later.

| File | Size | SHA256 |
| --- | --- | --- |
| [TopToDo-1.4.0.dmg](https://github.com/JBNg1209/TopToDo/releases/download/v1.4.0/TopToDo-1.4.0.dmg) | 1,096,578 bytes | `dcfdeffd0b18bbbbb4ba0d76bb3af5a1c55c21ea2e54b025e0b24d9000cec2b7` |

Verify the download:

```sh
shasum -a 256 TopToDo-1.4.0.dmg
```

After mounting the DMG, drag `TopToDo.app` into the Applications folder. The build is currently signed with an ad-hoc signature, so on first launch macOS will ask you to confirm in **System Settings → Privacy & Security**.

## Requirements

- macOS 14 or later
- Swift 6 Command Line Tools for reduced validation, or complete Xcode for the XCTest suite

Run `make doctor` to check the local toolchain before building.

## Run

```sh
cd TopToDo
make app
open dist/TopToDo.app
```

`swift run TopToDo` can show the SwiftUI window, but Terminal may keep keyboard focus because it is not launching a full macOS app bundle. Use `make app` and `open dist/TopToDo.app` for normal text input behavior.

`make app` signs the bundle with an ad-hoc signature by default. For a Developer ID signed build, pass your signing identity and release metadata:

```sh
BUILD_CONFIGURATION=release \
BUNDLE_IDENTIFIER=com.example.TopToDo \
MARKETING_VERSION=1.4.0 \
BUNDLE_VERSION=6 \
CODE_SIGN_IDENTITY="Developer ID Application: Example Team (TEAMID)" \
make app
```

## Validate

```sh
cd TopToDo
make check
```

`make check` runs formatting and architecture checks, SwiftPM unit tests, the framework-free smoke validation, a production build, and whitespace validation. Use `make check-clt` when only Command Line Tools are available. See the [development guide](docs/development.md) for details.

## Features

- **Today Top5** — a persistent 5-slot list. Tasks you add stay until you complete, move, or delete them; no midnight auto-reset.
- **Task Pool** — up to 30 long-term tasks. One click moves a task between Top5 and the Pool.
- **Task notes** — click the speech bubble to edit an autosaved note. Right-click for formatting and global line spacing.
- **Inline editing** — click a title to edit. Press Return or click outside to save, or press Escape to cancel.
- **Empty-title guard** — saving a blank title is rejected with an alert, so the only way to remove a task is the trash button.
- **Trilingual UI** — English / 简体中文 / 繁體中文.
- **Adjustable font size** — Small / Medium / Large / Extra Large, applies to the whole app except the screen title.
- **Adjustable language** — switchable from the top-right of the window, no relaunch needed.
- **Persisted at** `~/Library/Application Support/TopToDo/todos.json`.

## Project Structure

```text
TopToDo/
├── AGENTS.md              # Entry point for coding agents
├── docs/                  # Versioned project knowledge
├── Makefile
├── Package.swift
├── Scripts/
│   └── build-app.sh # Builds dist/TopToDo.app
├── Sources/
│   ├── TopToDoApp/        # SwiftUI macOS app
│   ├── TopToDoCore/       # Todo model and store
│   └── TopToDoValidation/ # Framework-free validation executable
└── Tests/
    └── TopToDoCoreTests/  # SwiftPM unit tests
```

## Project documentation

- [Product rules](docs/product.md)
- [Architecture](docs/architecture.md)
- [Development and validation](docs/development.md)
- [Release process](docs/release.md)
- [Roadmap](docs/roadmap.md)
- [Changelog](docs/changelog.md)
