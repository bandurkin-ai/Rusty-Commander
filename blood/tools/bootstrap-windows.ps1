param([string]$Destination = (Join-Path $PSScriptRoot '..\.toolchain\blood-0.0.28-windows'))
$ErrorActionPreference = 'Stop'
$version = '0.0.28'
$expected = '096ab95093b94792736121437f43f5eed7a240d14030196c126db79dd1f6aa0b'
$exe = Join-Path $Destination 'bin\blood.exe'
if (-not (Test-Path -LiteralPath $Destination)) {
    $parent = Split-Path -Parent ([IO.Path]::GetFullPath($Destination))
    New-Item -ItemType Directory -Force -Path $parent | Out-Null
    $archive = Join-Path $parent 'blood-0.0.28-windows-x86_64.zip'
    Invoke-WebRequest "https://github.com/anomalyco/blood/releases/download/v$version/blood-$version-windows-x86_64.zip" -OutFile $archive
    if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) {
        throw 'Blood archive SHA256 mismatch'
    }
    Expand-Archive -LiteralPath $archive -DestinationPath $Destination
}
if (-not (Test-Path -LiteralPath $exe)) { throw "Missing compiler: $exe" }
$reported = & $exe --version
if ($LASTEXITCODE -ne 0 -or $reported -notmatch '^blood 0\.0\.28 ') { throw "Unexpected Blood version: $reported" }
$env:BLOOD_BIN = (Resolve-Path $exe).Path
$env:BLOOD_STD_STORE = (Resolve-Path (Join-Path $Destination 'share\blood\std-store')).Path
$env:PATH = "$(Split-Path $env:BLOOD_BIN);$env:PATH"
Write-Host $reported
