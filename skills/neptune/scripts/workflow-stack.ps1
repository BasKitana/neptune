$script:NeptuneStackDirectory = $null
$script:NeptuneStackThreads = @()

function Get-NeptuneCodexStack([string]$Directory, [switch]$All) {
    $cli = Get-Command codex -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $start = [System.Diagnostics.ProcessStartInfo]::new($cli.Source, 'app-server')
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardInput = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $start.StandardInputEncoding = [Text.UTF8Encoding]::new($false)
    $start.StandardOutputEncoding = [Text.Encoding]::UTF8
    $process = [System.Diagnostics.Process]::Start($start)
    try {
        $process.BeginErrorReadLine()
        $deadline = [DateTime]::UtcNow.AddSeconds(4)
        $inputStream = $process.StandardInput
        $inputStream.WriteLine('{"id":0,"method":"initialize","params":{"clientInfo":{"name":"neptune-history","version":"1"}}}')
        $inputStream.WriteLine('{"method":"initialized"}')
        $request = @{
            id = 1
            method = 'thread/list'
            params = @{
                cwd = $Directory
                archived = $false
                limit = 6
                sortKey = 'updated_at'
                modelProviders = @()
                sourceKinds = @('cli', 'vscode', 'appServer')
            }
        }
        if ($All) { $request.params.limit = 100 }
        do {
            $inputStream.WriteLine(($request | ConvertTo-Json -Depth 5 -Compress))
            do {
                $remaining = $deadline - [DateTime]::UtcNow
                if ($remaining.TotalMilliseconds -le 0) { throw 'Codex history lookup timed out.' }
                $line = $process.StandardOutput.ReadLineAsync().WaitAsync($remaining).GetAwaiter().GetResult()
                if ($null -eq $line) { throw 'Codex closed the connection before returning history.' }
                $reply = ConvertFrom-Json -InputObject $line -AsHashtable
                if ($reply['id'] -eq 0 -and $reply['error']) { throw $reply.error.message }
            } until ($reply['id'] -eq $request.id)
            if ($reply['error']) { throw $reply.error.message }
            $reply.result.data
            $request.params.cursor = $reply.result.nextCursor
            $request.id++
        } while ($All -and $request.params.cursor)
    } finally {
        try {
            $process.StandardInput.Close()
            if (-not $process.WaitForExit(100)) {
                $process.Kill()
                [void]$process.WaitForExit(1000)
            }
        } finally {
            $process.Dispose()
        }
    }
}

function Show-NeptuneCodexStack([switch]$Automatic) {
    $script:NeptuneStackDirectory = $PWD.ProviderPath
    $script:NeptuneStackThreads = @()
    if ($PWD.Provider.Name -ne 'FileSystem') { return }

    try {
        $script:NeptuneStackThreads = @(Get-NeptuneCodexStack -Directory $PWD.ProviderPath -All:(-not $Automatic))
    } catch {
        if (-not $Automatic) { Write-Warning "Could not read Codex history. Try codex resume." }
        return
    }
    if (-not $script:NeptuneStackThreads.Count) {
        if (-not $Automatic) { Write-Host 'No saved Codex chats for this folder.' }
        return
    }

    Write-Host 'Saved Codex chats'
    for ($index = 0; $index -lt $script:NeptuneStackThreads.Count; $index++) {
        $thread = $script:NeptuneStackThreads[$index]
        $title = $thread.name
        if (-not $title) { $title = $thread.preview }
        $title = ([string]$title -replace '[\p{Cc}\p{Cf}\p{Zl}\p{Zp}]', ' ').Trim()
        if (-not $title) { $title = 'Untitled chat' }
        if ($title.Length -gt 90) { $title = $title.Substring(0, 90) + '…' }
        Write-Host ('  {0}. {1}' -f ($index + 1), $title)
    }
    Write-Host 'stack 1 to resume  |  stack -Archive 1 to dismiss  |  stack to list all'
}

function stack {
    [CmdletBinding(DefaultParameterSetName = 'Resume')]
    param(
        [Parameter(Position = 0, ParameterSetName = 'Resume')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$Number,
        [Parameter(Mandatory, ParameterSetName = 'Archive')]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$Archive
    )

    if (-not ($Number -or $Archive)) {
        Show-NeptuneCodexStack
        return
    }
    $selection = $Number + $Archive
    if ($PWD.Provider.Name -ne 'FileSystem' -or $script:NeptuneStackDirectory -ne $PWD.ProviderPath -or
        $selection -gt $script:NeptuneStackThreads.Count) {
        Write-Warning 'Run stack to see the available numbers for this folder.'
        return
    }

    $id = $script:NeptuneStackThreads[$selection - 1].id
    if ($Archive) {
        $cli = Get-Command codex -CommandType Application -ErrorAction Stop | Select-Object -First 1
        & $cli.Source --no-daemon archive $id
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Restore with codex unarchive $id"
            Show-NeptuneCodexStack
        }
    } else {
        codex resume $id
    }
}

if ($env:NEPTUNE_ACTIVE -eq '1' -and $env:HERDR_ENV -eq '1' -and
    -not (Get-Variable NeptunePromptBeforeStack -Scope Global -ErrorAction SilentlyContinue)) {
    $global:NeptunePromptBeforeStack = ${function:prompt}
    $global:NeptuneStackPromptPath = $null
    function global:prompt {
        $promptText = & $global:NeptunePromptBeforeStack
        if ($global:NeptuneStackPromptPath -cne $PWD.Path) {
            $global:NeptuneStackPromptPath = $PWD.Path
            Show-NeptuneCodexStack -Automatic
        }
        $promptText
    }
}
