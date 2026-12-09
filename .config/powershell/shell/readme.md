# PowerShell Starship Config

## Requirements
- **Terminal:** [Windows Terminal](https://aka.ms)
- **Font:** [JetBrainsMono Nerd Font](https://nerdfonts.com) *(Required for icons and glyphs to render properly)*
- **Prompt:** [Starship](https://starship.rs) *(Recommended preset: Nerd Font Symbols)*
- **CLI Tools:** `eza` and `bat` *(Required for `ll`, `la`, `lt`, and `cat` aliases)*

---

## Installation

### 1. Install Starship & Dependencies
Choose your preferred package manager to install Starship along with `eza` and `bat`:

* **Winget (Recommended):**
  ```powershell
  winget install --id Starship.Starship
  winget install eza-community.eza sharkdp.bat
  ```
* **Scoop:**
  ```powershell
  scoop install starship eza bat
  ```
* **Chocolatey:**
  ```powershell
  choco install starship eza bat
  ```
* **Cargo (Rust):**
  ```powershell
  cargo install starship --locked
  ```

### 2. Create the Starship Config File (`starship.toml`)
Create the `.config` directory (if it doesn't exist) and initialize `starship.toml`:
```powershell
New-Item -ItemType Directory -Path "\$HOME\.config" -Force | Out-Null
New-Item -ItemType File -Path "\$HOME\.config\starship.toml" -Force
```
Open the file (`notepad "$HOME\.config\starship.toml"`), paste the contents of `starship.toml` from this repository, and save (`Ctrl + S`).

> **Note:** You can also use any official preset from [Starship Presets](https://starship.rs/presets) by copying its configuration into `"$HOME\.config\starship.toml"`, or generating one directly via CLI (e.g., `starship preset nerd-font-symbols -o "$HOME\.config\starship.toml"`).

### 3. Enable Starship & Aliases in PowerShell
1. Back up your existing PowerShell profile (if any):
   ```powershell
   if (Test-Path \$PROFILE) { Copy-Item PROFILE "PROFILE.bak" }
   ```
2. Create the profile file if it does not exist yet:
   ```powershell
   New-Item -ItemType File -Path \$PROFILE -Force
   ```
3. Open your PowerShell profile (`notepad $PROFILE`), paste the contents of `Microsoft.PowerShell_profile.ps1` from this repository, and save (`Ctrl + S`).
4. Reload your profile to apply changes immediately:
   ```powershell
   . \$PROFILE
   ```

---

## PowerShell Aliases & Functions

| Original Command | Alias / Function | Description |
| :--- | :--- | :--- |
| `eza -1l --icons always --group-directories-first` | `ll` | List files in long format with icons, grouping directories first |
| `eza -1l --icons always --loc --group-directories-first -a` | `la` | List all files (including hidden ones) in long format |
| `eza --tree --level=2 --icons always --group-directories-first` | `lt` | Display directory structure as a 2-level tree |
| `New-Item -ItemType File` / `(Get-Item).LastWriteTime` | `touch` | Create an empty file or update an existing file's timestamp |
| `Remove-Item -Recurse -Force` | `rmrf` | Force recursive deletion without confirmation |
| `New-Item -ItemType Directory` + `Set-Location` | `mkcd` | Create a directory and immediately navigate into it |
| `bat` | `cat` | Display file contents with syntax highlighting and line numbers |
| `Select-String` | `grep` | Search for text patterns in files or command output |
| `Get-Command ... \| Select-Object -ExpandProperty Source` | `which` | Locate the executable path of a command |
| `Get-Content -TotalCount $n` | `head` | Display the first *N* lines of a file (default: 10) |
| `Get-Content -Tail $n [-Wait]` | `tail` | Display the last *N* lines of a file (`-f` to follow live changes) |
| `Set-Location ..` | `..` | Navigate up one directory level |
| `Set-Location ..\..` | `...` | Navigate up two directory levels |
| `Set-Location $HOME` | `home` | Navigate directly to the user's home directory |
| `Invoke-Item` | `open` | Open the current or specified directory in Windows Explorer |
| `Get-NetIPAddress -AddressFamily IPv4` | `myip` | Display local IPv4 addresses (excluding Loopback) |
| `. $PROFILE` | `reload` | Reload the PowerShell profile without restarting the terminal |
| `Set-Item env:` / `Get-ChildItem env:` | `export` | Set a new environment variable or list all existing variables |
| `Get-PSDrive -PSProvider FileSystem` | `df` | Check disk used, free, and total space in GB |
| `Get-ChildItem -Recurse \| Measure-Object Length -Sum` | `du` | Calculate the total size of a directory in MB |
| `Stop-Process -Name $Name -Force` | `pkill` | Forcefully terminate a running process by name |
| `New-Item -ItemType SymbolicLink` | `ln` | Create a symbolic link pointing to a target path |
| `Get-CimInstance Win32_OperatingSystem` | `free` | Display total, used, and free system RAM in GB |
| `git status` | `gs` | Check the current Git repository status |
| `git add .` | `ga` | Stage all modified and new files for commit |
| `git commit -m $m` | `gc` | Commit staged changes with a message |
| `git push` | `gp` | Push local commits to the remote repository |
| `git pull` | `gl` | Fetch and merge changes from the remote repository |
| `git log --oneline --graph --decorate -n 10` | `glog` | View the last 10 commits as a compact decorated graph |
| `Invoke-RestMethod -Uri "https://api.ipify.org?format=json"` | `pubip` | Retrieve your external/public IPv4 address |
| `Expand-Archive -Force` | `unzip` | Extract a `.zip` archive to a target directory |
| `Restart-Computer -Force` | `reboot` | Immediately restart the computer |
| `Stop-Computer -Force` | `shutdown` | Immediately shut down the computer |
