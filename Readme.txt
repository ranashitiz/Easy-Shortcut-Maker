# Easy Shortcut Maker

A tiny Windows batch script that creates a Desktop shortcut for any game (or app) folder. Just drop it in the folder and double-click.

## Features

- Works with any game folder, with no specific file naming required
- Auto-detects the `.exe` in the folder
- If there are multiple executables, shows a numbered list to pick from
- Ignores common non-game executables (uninstallers, crash handlers, redistributables, setup files, etc.)
- Sets the **Start in** (working directory) correctly, so games that need their own folder don't crash or fail to launch
- Uses the game's own icon for the shortcut
- Optional: name the shortcut after the game folder instead of the exe (great for names like `game_x64.exe`)
- Works even if your Desktop is redirected to OneDrive

## Usage

1. Download `Easy_Shortcut_Maker.bat`.
2. Copy it into the game's folder (next to the game's `.exe`).
3. Double-click the `.bat` file.
4. If prompted, type the number of the executable you want and press Enter.
5. The shortcut appears on your Desktop.

## Requirements

- Windows 7 or later
- PowerShell (included with Windows by default)

## Settings

Open the `.bat` file in any text editor. At the top you'll find:

```bat
set "USE_FOLDER_NAME=1"
```

| Value | Shortcut name |
|---|---|
| `1` (default) | Named after the game folder, e.g. `Cyberpunk 2077` |
| `0` | Named after the `.exe`, e.g. `game_x64` |

If the folder name can't be determined (for example, the script is in a drive root), the exe name is used instead.

### Ignore list

The ignore list is the `findstr` line in the script. Add or remove keywords there to change which executables are filtered out:

```bat
findstr /i /v /r "unins crash vc_redist vcredist dxsetup dotnet redist setup installer helper"
```

## Troubleshooting

| Problem | Fix |
|---|---|
| "No game executable found" | Make sure the `.bat` is in the same folder as the game's `.exe`. |
| Your game's exe is being skipped | Its name probably contains one of the ignore keywords. Remove that keyword from the `findstr` line. |
| Shortcut not created | Right-click the `.bat` and try **Run as administrator**, or check that PowerShell isn't blocked by your system policy. |
| Shortcut has the wrong name | Change `USE_FOLDER_NAME` at the top of the script (see Settings). |

## License

MIT