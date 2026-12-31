param([Parameter(Mandatory)][string]$Executable, [Parameter(Mandatory)][string]$OutputDirectory)
$ErrorActionPreference = 'Stop'
$env:BLOOD_UI_PREFER_WARP = '1'
$fixture = Join-Path $OutputDirectory 'fixture'
New-Item -ItemType Directory -Force -Path "$fixture\Left\Documents", "$fixture\Right\Archive" | Out-Null
Set-Content -LiteralPath "$fixture\Left\file2.txt" -Value 'Blood GUI fixture'
Set-Content -LiteralPath "$fixture\Left\file10.txt" -Value 'Windows native UI'
Set-Content -LiteralPath "$fixture\Right\notes.txt" -Value 'Right panel'
$env:COMMANDER_LEFT = "$fixture\Left"
$env:COMMANDER_RIGHT = "$fixture\Right"
$png = Join-Path $OutputDirectory 'windows-gui.png'
$p = Start-Process -FilePath $Executable -ArgumentList @('--headless-render', "`"$png`"", '--frames', '16') -PassThru -RedirectStandardOutput "$OutputDirectory\gui-stdout.log" -RedirectStandardError "$OutputDirectory\gui-stderr.log"
if (-not $p.WaitForExit(60000)) { $p.Kill(); throw 'GUI render timed out' }
if ($p.ExitCode -ne 0) { throw "GUI render failed: $($p.ExitCode)" }
if (-not (Test-Path $png) -or (Get-Item $png).Length -lt 1000) { throw 'GUI PNG missing or empty' }
$header = [IO.File]::ReadAllBytes($png)[0..7]
if ([Convert]::ToHexString($header) -ne '89504E470D0A1A0A') { throw 'Invalid PNG signature' }
Write-Host "PASS: native Windows UI rendered $png"
