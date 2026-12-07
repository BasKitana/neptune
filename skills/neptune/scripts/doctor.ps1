# Compare against the matched Microsoft ConPTY pair in docs/WINDOWS-MOUSE-FIX.md.
$expected = @{
    'conpty.dll' = '39FBA2713E2495117B1591AE8C32A3B904BEA7AA66069CF7815E2844C76D75D8'
    'OpenConsole.exe' = 'B7FD936C2668B87B9ECF7B3366DC6568AFC1C6F981874CBA3E955A1C35CF8160'
}
$directories = foreach ($name in 'wezterm', 'wezterm-gui') {
    $command = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($command.CommandType -eq 'Application') {
        Write-Host "$name resolves to $($command.Path)"
        Split-Path -Parent $command.Path
    } else {
        Write-Warning "$name does not resolve directly to an executable in this shell."
    }
}

try {
    $processes = @(Get-CimInstance Win32_Process -Filter "Name='wezterm-gui.exe' OR Name='wezterm-mux-server.exe' OR Name='OpenConsole.exe'" -ErrorAction Stop)
    $hosts = @($processes | Where-Object Name -ne 'OpenConsole.exe')
    $consoles = @($processes | Where-Object { $_.Name -eq 'OpenConsole.exe' -and $_.ParentProcessId -in $hosts.ProcessId })
    if (!$consoles.Count) { Write-Host 'No running WezTerm console host detected.' }
    foreach ($console in $consoles) {
        if ($console.ExecutablePath) {
            Write-Host "Running WezTerm console (PID $($console.ProcessId)) $($console.ExecutablePath)"
            $directories = @($directories) + (Split-Path -Parent $console.ExecutablePath)
        } else {
            Write-Warning "Cannot read the path of console PID $($console.ProcessId)."
        }
    }
} catch {
    Write-Warning "Could not inspect running WezTerm processes. $($_.Exception.Message)"
}

foreach ($directory in ($directories | Sort-Object -Unique)) {
    $verified = $true
    foreach ($name in $expected.Keys) {
        $file = Join-Path $directory $name
        try {
            if ((Get-FileHash -LiteralPath $file -ErrorAction Stop).Hash -ne $expected[$name]) {
                Write-Warning "$file differs from the mouse-tested version."
                $verified = $false
            }
        } catch {
            Write-Warning "Could not verify $file. $($_.Exception.Message)"
            $verified = $false
        }
    }
    if ($verified) { Write-Host "PASS  Mouse-tested console runtime in $directory" }
}
