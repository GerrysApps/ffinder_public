# ffinder

A fast desktop file finder built with Flutter. Download prebuilt releases at [Gerry's Apps](https://gerrysapps.com).

## Features

- **Tabbed file categories** — organize searches into tabs (e.g., Movies, TV Shows, Music, Documents) with custom folders and file extensions.
- **Fast cached search** — indexes configured folders and caches results per tab (`<TabName>.json`), with one-click refresh.
- **Quoted phrase search** — search across filenames and folder paths using space-separated terms or quoted phrases (`"..."`).
- **Quick open** — click a file to open it with its default application, or click a folder to open it in Explorer.
- **In-app settings editor** — add, edit, or delete tabs and pick folders directly from the Settings screen.

## Configuration

On startup, `ffinder` loads `settings.yaml` from the application's working directory and falls back to `sample-settings.yaml` if `settings.yaml` does not exist.

To customize your setup:

1. Copy `sample-settings.yaml` to `settings.yaml` (or edit your tabs inside the app's **Settings** screen).
2. Set the `locations`, `suffixes`, and `ignore` folder names for your machine.

`settings.yaml` and per-tab cache `.json` files are gitignored so personal paths and file lists stay local.

## Building from Source (Windows)

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows/desktop) with Windows desktop support enabled
- Visual Studio with the **Desktop development with C++** workload
- **Windows Developer Mode** enabled (Settings → Privacy & security → For developers → Developer Mode), required for Flutter plugins

### Run locally

```powershell
flutter pub get
flutter run -d windows
```

### Build release executable

```powershell
flutter build windows --release
```

The release bundle is written to `build\windows\x64\runner\Release`.

## License

Copyright (c) 2023-2025 GerrysApps.com

This project is licensed under the **GNU General Public License v3.0 or later** — see the [LICENSE](LICENSE) file for details.

Per GPLv3 Section 7 additional terms (as noted in the source file headers):

> If you distribute this or a modified version of this program, you must include a prominent notice stating that the original version of this software, ffinder, is available at GerrysApps.com. This notice must be reasonably prominent, such as a notice displayed within the "About" section of the application or in accompanying documentation.
