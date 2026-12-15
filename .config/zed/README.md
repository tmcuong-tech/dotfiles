# Zed Configuration

Personal Zed editor configuration for a Vim-oriented workflow, Gruvbox colors, a transparent interface, and keyboard-driven navigation.

## Contents

```text
zed/
├── README.md
├── keymap.json
├── settings.json
└── themes/
    ├── catppuccin-mocha.json
    ├── gruvbox-dark.json
    ├── onedark.json
    └── tokyonight-night.json
```

- `settings.json` contains editor, UI, terminal, Vim, and telemetry preferences.
- `keymap.json` contains custom key bindings layered over Zed's built-in keymap.
- `themes/` contains local theme definitions. `settings.json` currently selects **Gruvbox Dark** from `gruvbox-dark.json`.

## Requirements

### Zed

Install a current stable version of Zed.

- **Windows:** 64-bit Windows 10 version 1903 or later, or Windows 11 version 22H2 or later. Requires an x64 or ARM64 processor and a GPU with DirectX 11 support. Keep the vendor GPU driver up to date.
- **Linux:** 64-bit x86_64 or AArch64, a Vulkan 1.3-capable GPU/driver, and desktop portal support for FileChooser and OpenURI. Secure credential storage also needs `org.freedesktop.portal.Secret` or `org.freedesktop.secrets`.
- **Linux glibc:** Zed's official Linux builds require glibc 2.31 or newer on x86_64, and 2.35 or newer on AArch64.

### Font

Install **JetBrainsMono Nerd Font** before launching Zed with this configuration. The UI, editor buffer, and integrated terminal all request the family `JetBrainsMono Nerd Font` at 13 px. A Nerd Font build also provides the extra glyphs used by terminal prompts and icons.

- **Arch Linux:** Install the font package with `sudo pacman -S ttf-jetbrains-mono-nerd`.
- **Debian/Linux:** Download the JetBrainsMono Nerd Font archive from [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases), extract the `.ttf` files into `~/.local/share/fonts/`, then run `fc-cache -f`.
- **Windows:** Download the JetBrainsMono Nerd Font archive from [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases), extract it, select the `.ttf` files, and choose **Install** or **Install for all users** from the context menu. Restart Zed after installation.

If the font is unavailable, Zed falls back to another font, but icons or glyphs may look different. You can also change the three font family settings in `settings.json` to a family installed on your system.

## Install Zed

### Windows

Install with [WinGet](https://learn.microsoft.com/windows/package-manager/winget/):

```powershell
winget install -e --id ZedIndustries.Zed
```

Alternatively, download the stable Windows build from [zed.dev/download](https://zed.dev/download) and run the installer.

### Arch Linux

The Zed package is available from the Arch Linux package repositories:

```sh
sudo pacman -Syu
sudo pacman -S zed ttf-jetbrains-mono-nerd
```

If `zed` is unavailable in your enabled repositories, use the official Linux installer below. Community/AUR variants are also available but are not official Zed packages.

### Debian and Debian-based distributions

The official Zed installer supports Debian and related distributions. Install its download prerequisites, then run the installer:

```sh
sudo apt update
sudo apt install -y curl ca-certificates
curl -f https://zed.dev/install.sh | sh
```

Install JetBrainsMono Nerd Font separately as described above. The installer places the Zed CLI on the user's `PATH`; open a new shell if the `zed` command is not immediately found.

### Other Linux distributions

The official installer is also the recommended general-purpose option:

```sh
curl -f https://zed.dev/install.sh | sh
```

For preview builds, set `ZED_CHANNEL=preview` before running the installer. See the [official Linux installation guide](https://zed.dev/docs/linux) for manual installation and troubleshooting details.

## Setup

Zed reads user configuration from these directories:

- **Linux:** `~/.config/zed/`
- **Windows:** `%APPDATA%\Zed\` (usually `C:\Users\<user>\AppData\Roaming\Zed\`)

Back up an existing configuration before copying these files over it. From the root of this configuration directory/repository:

### Linux

```sh
mkdir -p ~/.config/zed/themes
cp settings.json keymap.json ~/.config/zed/
cp themes/*.json ~/.config/zed/themes/
```

### Windows PowerShell

```powershell
$zedConfig = Join-Path $env:APPDATA 'Zed'
$zedThemes = Join-Path $zedConfig 'themes'
New-Item -ItemType Directory -Force -Path $zedThemes | Out-Null
Copy-Item .\settings.json, .\keymap.json -Destination $zedConfig -Force
Copy-Item .\themes\* -Destination $zedThemes -Recurse -Force
```

Restart Zed if it was open while copying. Verify the font is installed and that **Gruvbox Dark** is available in the theme selector. The other bundled themes can be selected from the theme selector when needed.

## Configuration Summary

| Area | Configured behavior |
| --- | --- |
| Theme | Gruvbox Dark for both dark and light modes |
| UI/editor/terminal font | JetBrainsMono Nerd Font, 13 px |
| Editor | Vim mode, 2-space tabs globally and for C++, Python, Java, Rust, Shell Script, JSON, SQL, TOML, Lua, CSS, and QML; relative line numbers; no soft wrapping |
| Saving | Format on save; autosave when focus changes |
| Cursor | Non-blinking block cursor with cursor animation |
| UI | Left project panel with Git status; transparent backgrounds with experimental theme overrides |
| Vim helpers | System clipboard, smart-case find, 200 ms yank highlight, which-key menu after 200 ms |
| Telemetry | Diagnostics and metrics disabled |

## Custom Keymap

These bindings are defined in `keymap.json`. Sequences are entered in order; for example, `Space`, then `f`, then `f`. Vim-specific bindings require the indicated Vim mode. The `Space` key is disabled as a standalone action in Vim normal/control mode so it can act as the leader key.

### File and workspace navigation

| Keys | Context | Action |
| --- | --- | --- |
| `Space`, `Space` | Vim normal | Open file finder |
| `Space`, `f`, `f` | Vim normal | Open file finder (alternate sequence) |
| `Space`, `f`, `r` | Vim normal | Open recent projects |
| `Space`, `s`, `g` | Vim normal | Open project search |
| `Space`, `s`, `s` | Vim normal | Toggle outline |
| `Space`, `e` | Vim normal | Toggle left dock |
| `Space`, `w` | Vim normal | Save workspace |
| `Space`, `q`, `q` | Vim normal | Quit Zed |

### Panes and tabs

| Keys | Context | Action |
| --- | --- | --- |
| `Ctrl+h` | Workspace | Focus pane to the left |
| `Ctrl+l` | Workspace | Focus pane to the right |
| `Ctrl+k` | Workspace | Focus pane above |
| `Ctrl+j` | Workspace | Focus pane below |
| `Space`, `-` | Vim normal | Split pane down |
| `Space`, `|` | Vim normal | Split pane to the right |
| `Shift+h` | Vim normal | Activate previous tab/item |
| `Shift+l` | Vim normal | Activate next tab/item |
| `Space`, `w`, `d` | Vim normal | Close active item |
| `Space`, `w`, `o` | Vim normal | Close other items |
| `Space`, `b`, `d` | Vim normal | Close active item (buffer alias) |
| `Space`, `b`, `o` | Vim normal | Close other items (buffer alias) |
| `Space`, `b`, `r` | Vim normal | Close items to the right |
| `Space`, `b`, `l` | Vim normal | Close items to the left |

### Code navigation and diagnostics

| Keys | Context | Action |
| --- | --- | --- |
| `Space`, `c`, `a` | Vim normal | Toggle code actions |
| `Space`, `c`, `r` | Vim normal | Rename symbol |
| `Space`, `c`, `f` | Vim normal | Format buffer |
| `g`, `d` | Vim normal | Go to definition |
| `g`, `r` | Vim normal | Find all references |
| `Shift+k` | Vim normal | Show hover information |
| `]`, `d` | Vim normal | Go to next diagnostic |
| `[`, `d` | Vim normal | Go to previous diagnostic |
| `Space`, `x`, `x` | Vim normal | Open diagnostics |

### Terminal and interface

| Keys | Context | Action |
| --- | --- | --- |
| `Ctrl+/` | Workspace | Toggle terminal focus |
| `Space`, `f`, `t` | Vim normal | Toggle terminal focus |
| `Space`, `u`, `z` | Vim normal | Toggle pane zoom |
| `Space`, `u`, `t` | Vim normal | Open theme selector |

### Insert and visual mode

| Keys | Context | Action |
| --- | --- | --- |
| `j`, then `k` | Vim insert | Return to normal mode |
| `Shift+j` | Vim visual | Move selected line down |
| `Shift+k` | Vim visual | Move selected line up |

## Notes

- Language support and LSP setup:

    | Language | Zed support / language server | Additional setup |
    | --- | --- | --- |
    | C++ | Built in; `clangd` | Install a C++ toolchain. CMake projects should export `compile_commands.json` for accurate diagnostics. |
    | Python | Built in; BasedPyright and Ruff | Install Python and use the project's virtual environment so dependencies can be resolved. |
    | Java | Java extension; JDTLS | Install a JDK. Open the project root containing `pom.xml` or `build.gradle`. |
    | Rust | Built in; `rust-analyzer` | Install Rust with `rustup` and open the directory containing `Cargo.toml`. |
    | Shell Script | Built-in shell support; Bash language server | Install `shellcheck` for Bash diagnostics. `shfmt` is optional for formatting. |
    | JSON | Built in; JSON language server | Add a schema in project files or Zed settings when automatic schema detection is insufficient. |
    | Lua | Lua extension; LuaLS | Project-specific settings can go in `.luarc.json`. |
    | QML (Quickshell) | QML extension; `qmlls` | Install Qt's QML language server and ensure `qmlls` is on `PATH`. A project `.qmlls.ini` can point to its build directory. |

    Zed manages many built-in language servers automatically. Install Java, Lua, and QML extensions from `zed: extensions`; install external compilers, runtimes, and tools separately. This configuration does not select or override language servers in `settings.json`.
- Theme files in `themes/` are local theme definitions. The selected theme is **Gruvbox Dark**; upstream repository star counts apply to the source project or extension, not these local JSON files, and can change over time.
- Transparent backgrounds and blur depend on Zed's experimental theme override and the host window/compositor environment. If the editor looks unreadable or transparency is unsupported, remove the `experimental.theme_overrides` block in `settings.json`.
- Zed keybindings are context-aware. The Vim normal-mode shortcuts above will not run in insert mode, and the `Ctrl+h/j/k/l` pane navigation applies in the workspace.
- The keymap contains both `Space w d` and `Space b d` aliases for closing the active item, and both `Space w o` and `Space b o` aliases for closing other items.

## References

- [Zed installation and system requirements](https://zed.dev/docs/installation)
- [Zed on Linux](https://zed.dev/docs/linux)
- [Zed on Windows](https://zed.dev/docs/windows)
- [Zed key bindings](https://zed.dev/docs/key-bindings)
- [Zed language configuration](https://zed.dev/docs/configuring-languages)
- [Zed language support](https://zed.dev/docs/languages)
- [QML extension for Zed](https://github.com/lkroll/zed-qml)
- [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases)
