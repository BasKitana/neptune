$ErrorActionPreference = 'Stop'
$env:USERPROFILE = Join-Path ([IO.Path]::GetTempPath()) ("Neptune test " + [guid]::NewGuid())
$env:HOME = $env:USERPROFILE
$dist = (Resolve-Path dist).Path
$cmd = Join-Path $env:USERPROFILE '.neptune/bin/neptune.cmd'
$child = (Get-Process -Id $PID).Path
function Invoke-TestInstallation([string]$Action) {
    & $child -NoProfile -File ./install.ps1 -LocalDist $dist -NoPath -Action $Action
}
$original = [IO.File]::ReadAllBytes("$dist/checksums.txt")
try {
    Set-Content "$dist/checksums.txt" 'bad'
    Invoke-TestInstallation install
    if (!$LASTEXITCODE -or (Test-Path $cmd)) { throw 'Invalid checksum accepted' }
} finally { [IO.File]::WriteAllBytes("$dist/checksums.txt",$original) }
Invoke-TestInstallation install
if ($LASTEXITCODE) { throw 'Install failed' }
& $cmd doctor
if ($LASTEXITCODE) { throw 'Diagnostic failed' }
$config = & $cmd config
Add-Content -LiteralPath $config '# keep'
Invoke-TestInstallation update
if ($LASTEXITCODE) { throw 'Update failed' }
Invoke-TestInstallation uninstall
if ($LASTEXITCODE -or (Test-Path $cmd) -or !(Select-String -LiteralPath $config -SimpleMatch '# keep')) { throw 'Uninstall failed' }
Write-Output 'PASS: checksum, install, doctor, update, uninstall, saved config'
