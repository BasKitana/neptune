param([ValidateSet('install','update','uninstall')][string]$Action='install',
      [string]$LocalDist, [switch]$NoPath)
& {
    $ErrorActionPreference = 'Stop'
    $version = '0.1.0'
    $root = Join-Path $env:USERPROFILE '.neptune'
    $bin = Join-Path $root 'bin'
    $command = Join-Path $bin 'neptune.cmd'
    $marker = Join-Path $root '.managed-windows-v1'
    $pathFlag = Join-Path $root '.path-added'
    $releases = Join-Path $root 'windows'
    $dest = Join-Path $releases $version
    $userPath = [Environment]::GetEnvironmentVariable('Path','User')
    foreach ($p in @($root,$bin,$releases,$dest,$command)) {
        if ((Test-Path -LiteralPath $p) -and ((Get-Item -Force -LiteralPath $p).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Unexpected link at $p"
        }
    }
    if ($Action -eq 'uninstall') {
        if (!(Test-Path -LiteralPath $marker)) { throw 'No managed installation.' }
        if ((Test-Path -LiteralPath $pathFlag) -and !$NoPath) {
            [Environment]::SetEnvironmentVariable('Path',(($userPath -split ';' | Where-Object { $_ -ne $bin }) -join ';'),'User')
            Remove-Item -LiteralPath $pathFlag
        }
        $backup = Join-Path $root ('backup-' + [guid]::NewGuid())
        New-Item -ItemType Directory -Path $backup | Out-Null
        foreach ($p in @($command,$releases)) {
            if (Test-Path -LiteralPath $p) { Move-Item -LiteralPath $p -Destination $backup }
        }
        Write-Output "Command removed. Saved files in $backup. Settings retained."
        return
    }
    if ($env:PROCESSOR_ARCHITECTURE -ne 'AMD64' -and $env:PROCESSOR_ARCHITEW6432 -ne 'AMD64') { throw 'Requires Windows x64.' }
    if (!(Test-Path -LiteralPath $marker) -and ((Test-Path -LiteralPath $command) -or (Test-Path -LiteralPath $releases))) { throw 'Unmanaged Neptune installation found.' }
    [IO.Directory]::CreateDirectory($bin) | Out-Null
    [IO.File]::WriteAllText($marker,'Neptune')
    [IO.Directory]::CreateDirectory($releases) | Out-Null
    if (!(Test-Path -LiteralPath $dest)) {
        $tmp = Join-Path $root ('stage-' + [guid]::NewGuid())
        New-Item -ItemType Directory -Path $tmp | Out-Null
        $file = 'neptune-windows-x64.zip'
        $zip = Join-Path $tmp $file
        foreach ($item in @($file,'checksums.txt')) {
            $out = Join-Path $tmp $item
            if ($LocalDist) { Copy-Item -LiteralPath (Join-Path $LocalDist $item) -Destination $out }
            else { Invoke-WebRequest -UseBasicParsing "https://github.com/BasKitana/neptune/releases/download/v$version/$item" -OutFile $out }
        }
        $hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash
        if ((Get-Content -LiteralPath (Join-Path $tmp 'checksums.txt')) -notcontains "$hash  $file") { throw "Checksum mismatch. Stopped before extraction." }
        $stage = Join-Path $tmp 'package'
        Expand-Archive -LiteralPath $zip -DestinationPath $stage
        & (Join-Path $stage 'neptune.exe') doctor
        if ($LASTEXITCODE) { throw 'Engine check failed.' }
        Move-Item -LiteralPath $stage -Destination $dest
        Remove-Item -LiteralPath $zip,(Join-Path $tmp 'checksums.txt')
        [IO.Directory]::Delete($tmp)
    }
    if ((& (Join-Path $dest 'neptune.exe') --version) -ne "Neptune $version") { throw 'Version mismatch.' }
    Set-Content -LiteralPath $command -Encoding Ascii -Value ('@"%~dp0..\windows\' + $version + '\neptune.exe" %*')
    if (!$NoPath -and $bin -notin ($userPath -split ';')) {
        [Environment]::SetEnvironmentVariable('Path',((@($userPath,$bin) | Where-Object { $_ }) -join ';'),'User')
        [IO.File]::WriteAllText($pathFlag,'Neptune')
    }
    Write-Output "Installed $command. Open a fresh terminal or use the full path."
}
