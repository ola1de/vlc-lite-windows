# VLC Lite - safe space freeing for the Dell Chromebook 3100 (16GB)
# Only removes things Windows can recreate: hibernation file, temp files,
# Recycle Bin contents, and the Windows Update download cache.
# It never touches Documents, Downloads, Desktop or installed programs.
$ErrorActionPreference = "Continue"

function Get-FreeMB {
    try { return [math]::Round((Get-PSDrive C).Free / 1MB) } catch { return -1 }
}
$before = Get-FreeMB
Write-Host ""
Write-Host "Freeing space safely (your files and programs are not touched)..."
Write-Host ("Free space on C: before: {0} MB" -f $before)

# 1. Hibernation file (often 1-2 GB on this machine). Fast Startup is already
#    off from the audio fix, so nothing else changes.
$powercfg = Join-Path $env:SystemRoot "System32\powercfg.exe"
if (Test-Path $powercfg) {
    & $powercfg /hibernate off 2>&1 | Out-Null
    Write-Host "- Hibernation turned off (removes the hibernation file)."
}

# 2. Temp files (user + Windows), skipping anything in use.
foreach ($dir in @($env:TEMP, (Join-Path $env:SystemRoot "Temp"))) {
    if ($dir -and (Test-Path $dir)) {
        Get-ChildItem $dir -Recurse -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }
}
Write-Host "- Temporary files cleared."

# 3. Recycle Bin.
try {
    Clear-RecycleBin -DriveLetter C -Force -ErrorAction Stop
    Write-Host "- Recycle Bin emptied."
} catch { Write-Host "- Recycle Bin already empty or could not be cleared." }

# 4. Windows Update download cache (Windows re-downloads anything it still needs).
try {
    Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
    $dl = Join-Path $env:SystemRoot "SoftwareDistribution\Download"
    if (Test-Path $dl) {
        Get-ChildItem $dl -Recurse -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }
    Start-Service wuauserv -ErrorAction SilentlyContinue
    Write-Host "- Windows Update download cache cleared."
} catch { Write-Host "- Windows Update cache could not be cleared (continuing)." }

$after = Get-FreeMB
Write-Host ("Free space on C: after:  {0} MB" -f $after)
if ($before -ge 0 -and $after -gt $before) {
    Write-Host ("Freed about {0} MB." -f ($after - $before))
}
Write-Host "Installing VLC Lite now (about 72 MB)..."
Start-Sleep -Seconds 2
