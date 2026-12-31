param([string]$OutputDirectory = (Join-Path $PSScriptRoot '..\dist'))
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
Push-Location (Join-Path $PSScriptRoot '..')
try {
    . "$PSScriptRoot\bootstrap-windows.ps1"
    New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
    $OutputDirectory = (Resolve-Path $OutputDirectory).Path
    & $env:BLOOD_BIN pkg fetch
    if ($LASTEXITCODE -ne 0) { throw 'Blood package fetch failed' }
    & $env:BLOOD_BIN check
    if ($LASTEXITCODE -ne 0) { throw 'Blood check failed' }
    & $env:BLOOD_BIN test
    if ($LASTEXITCODE -ne 0) { throw 'Blood tests failed' }
    & $env:BLOOD_BIN lint
    if ($LASTEXITCODE -ne 0) { throw 'Blood lint failed' }
    & $env:BLOOD_BIN build commander.main -o "$OutputDirectory\commander-cli.exe"
    if ($LASTEXITCODE -ne 0) { throw 'CLI build failed' }
    & $env:BLOOD_BIN build commander.gui.main -o "$OutputDirectory\Rusty-Commander-Blood.exe"
    if ($LASTEXITCODE -ne 0) { throw 'GUI build failed' }
    # Preserve the compiler's entry point while suppressing an Explorer console window.
    & editbin.exe /SUBSYSTEM:WINDOWS "$OutputDirectory\Rusty-Commander-Blood.exe"
    if ($LASTEXITCODE -ne 0) { throw 'GUI subsystem update failed' }
    & "$PSScriptRoot\windows-gui-smoke.ps1" -Executable "$OutputDirectory\Rusty-Commander-Blood.exe" -OutputDirectory $OutputDirectory
    $env:COMMANDER_BIN = "$OutputDirectory\commander-cli.exe"
    python "$PSScriptRoot\smoke.py"
    if ($LASTEXITCODE -ne 0) { throw 'CLI smoke test failed' }
    Copy-Item README.md "$OutputDirectory\README.md"
    Get-ChildItem $OutputDirectory -Filter '*.exe' | Sort-Object Name | Get-FileHash -Algorithm SHA256 |
        ForEach-Object { '{0}  {1}' -f $_.Hash.ToLowerInvariant(), (Split-Path $_.Path -Leaf) } |
        Set-Content -Encoding ascii "$OutputDirectory\SHA256SUMS.txt"
} finally { Pop-Location }
