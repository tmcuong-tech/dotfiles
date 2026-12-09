# Load config file Starship
$ENV:STARSHIP_CONFIG = "$HOME\.config\starship.toml"

# Start Starship
Invoke-Expression (&starship init powershell)

# --- FILE LISTING (USING EZA) ---
# List files in long format with icons, directories grouped first (replaces ll)
function ll {
    param([string[]]$Path)
    $target = if ($Path) { (Resolve-Path $Path -ErrorAction SilentlyContinue).Path } else { $null }
    eza -1l --icons always --group-directories-first $target
}

# List all files including hidden ones in long format (replaces la)
function la {
    param([string[]]$Path)
    $target = if ($Path) { (Resolve-Path $Path -ErrorAction SilentlyContinue).Path } else { $null }
    eza -1l --icons always --loc --group-directories-first -a $target
}

# Display directory structure as a 2-level tree (replaces lt / tree)
function lt {
    param([string[]]$Path)
    $target = if ($Path) { (Resolve-Path $Path -ErrorAction SilentlyContinue).Path } else { $null }
    eza --tree --level=2 --icons always --group-directories-first $target
}

# --- FILE & DIRECTORY OPERATIONS ---
# Create an empty file or update timestamp (replaces touch)
function touch {
    param([string]$Path)
    if (Test-Path $Path) {
        (Get-Item $Path).LastWriteTime = Get-Date
    } else {
        New-Item -ItemType File -Path $Path | Out-Null
    }
}

# Force recursive delete without confirmation (replaces rm -rf)
function rmrf {
    param([string[]]$Path)
    Remove-Item -Path $Path -Recurse -Force
}

# Create a directory and immediately cd into it (mkdir + cd)
function mkcd {
    param([string]$Path)
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
    Set-Location -Path $Path
}

# --- SEARCH & FILE VIEWING ---
# Display file contents with syntax highlighting and line numbers (replaces cat using bat)
if (Get-Command bat -ErrorAction SilentlyContinue) {
    Set-Alias -Name cat -Value bat -Option AllScope -Force
}

# Search for patterns in files or output (replaces grep)
Set-Alias -Name grep -Value Select-String

# Locate the executable path of a command (replaces which)
function which {
    param([string]$Command)
    Get-Command $Command -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
}

# Display the first N lines of a file (replaces head)
function head {
    param([string]$Path, [int]$n = 10)
    Get-Content -Path $Path -TotalCount $n
}

# Display the last N lines of a file, supports -f to follow live changes (replaces tail)
function tail {
    param([string]$Path, [int]$n = 10, [switch]$f)
    if ($f) {
        Get-Content -Path $Path -Tail $n -Wait
    } else {
        Get-Content -Path $Path -Tail $n
    }
}

# --- NAVIGATION & SYSTEM ---
# Quick directory navigation shortcuts
function .. { Set-Location .. }
function ... { Set-Location ..\.. }
function home { Set-Location $HOME }

# Open the current or specified directory in Windows Explorer
function open {
    param([string]$Path = ".")
    Invoke-Item $Path
}

# Display local IPv4 addresses excluding Loopback (replaces ifconfig / ip a)
function myip {
    Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike "*Loopback*" } | Select-Object InterfaceAlias, IPAddress
}

# Reload the PowerShell profile without restarting the terminal
function reload {
    . $PROFILE
    Write-Host "PowerShell profile reloaded!" -ForegroundColor Green
}

# --- ENVIRONMENT & SYSTEM UTILITIES ---
# Set or view environment variables (replaces export / env)
function export {
    param([string]$Assignment)
    if ($Assignment -match "^([^=]+)=(.*)$") {
        Set-Item -Path "env:$($matches[1])" -Value $matches[2]
    } else {
        Get-ChildItem env:
    }
}

# Check disk free space in GB (replaces df -h)
function df {
    Get-PSDrive -PSProvider FileSystem | Select-Object Name, 
        @{Name="Used(GB)";Expression={[math]::Round($_.Used/1GB,2)}}, 
        @{Name="Free(GB)";Expression={[math]::Round($_.Free/1GB,2)}}, 
        @{Name="Total(GB)";Expression={[math]::Round(($_.Used+$_.Free)/1GB,2)}}
}

# Check total size of a directory in MB (replaces du -sh)
function du {
    param([string]$Path = ".")
    $size = (Get-ChildItem -Path $Path -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    "{0:N2} MB" -f ($size / 1MB)
}

# Kill a running process by name (replaces pkill)
function pkill {
    param([string]$Name)
    Stop-Process -Name $Name -Force -ErrorAction SilentlyContinue
}

# Create a symbolic link (replaces ln -s)
function ln {
    param([string]$Target, [string]$Link)
    New-Item -ItemType SymbolicLink -Path $Link -Target $Target | Out-Null
}

# Check memory/RAM usage in GB (replaces free -h)
function free {
    $os = Get-CimInstance Win32_OperatingSystem
    $total = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    $freeMem = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    $used = [math]::Round($total - $freeMem, 2)
    
    [PSCustomObject]@{
        "Total(GB)" = $total
        "Used(GB)"  = $used
        "Free(GB)"  = $freeMem
    } | Format-Table -AutoSize
}

# --- SHELL EXPERIENCE (ZSH-LIKE AUTOCOMPLETE & HISTORY) ---
# Enable predictive IntelliSense from command history if supported (PSReadLine >= 2.1.0)
if ((Get-Module PSReadLine).Version -ge [version]"2.1.0") {
    Set-PSReadLineOption -PredictionSource History
}

# Show interactive menu on Tab completion (like Bash/Zsh)
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Search history backward/forward using Up/Down arrows based on typed prefix
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# --- GIT SHORTCUTS ---
function gs { git status }
function ga { git add . }
function gc { param([string]$m) git commit -m $m }
function gp { git push }
function gl { git pull }
function glog { git log --oneline --graph --decorate -n 10 }

# --- EXTRA SYSTEM & NETWORK ---
# Get external/public IPv4 address
function pubip { (Invoke-RestMethod -Uri "https://api.ipify.org?format=json").ip }

# Extract a zip archive to a target folder (replaces unzip)
function unzip { 
    param([string]$File, [string]$Dest = ".") 
    Expand-Archive -Path $File -DestinationPath $Dest -Force 
}

# Reboot or shut down PC immediately from terminal
function reboot { Restart-Computer -Force }
function shutdown { Stop-Computer -Force }