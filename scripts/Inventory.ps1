#Requires -Version 5.1
[CmdletBinding()]
param([string[]] $BlenderExecutable = @())

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$reportDirectory = Join-Path $root 'inventory'
$probe = Join-Path $PSScriptRoot 'InventoryBlender.py'
if (-not (Test-Path -LiteralPath $reportDirectory)) {
    New-Item -ItemType Directory -Path $reportDirectory | Out-Null
}
if ((Get-Item -LiteralPath $reportDirectory -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
    throw 'Use a regular local inventory directory.'
}
$notes = [Collections.Generic.List[string]]::new()
$running = @(Get-Process -Name blender, blender-agent -ErrorAction SilentlyContinue |
    Where-Object Path | Select-Object ProcessName, Path -Unique)

$installRoots = @(
    Join-Path $env:ProgramFiles 'Blender Foundation'
    if (${env:ProgramFiles(x86)}) { Join-Path ${env:ProgramFiles(x86)} 'Blender Foundation' }
    if ($env:LOCALAPPDATA) { Join-Path $env:LOCALAPPDATA 'Programs\Blender Foundation' }
)
$discovered = @(
    $BlenderExecutable
    $running | Where-Object ProcessName -eq 'blender' | ForEach-Object Path
    Get-Command blender.exe -All -ErrorAction SilentlyContinue | ForEach-Object Source
    foreach ($folder in ($installRoots | Sort-Object -Unique)) {
        Get-ChildItem -LiteralPath $folder -Directory -ErrorAction SilentlyContinue |
            ForEach-Object { Join-Path $_.FullName 'blender.exe' }
    }
    foreach ($key in @(
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\App Paths\blender.exe',
        'HKLM:\Software\Microsoft\Windows\CurrentVersion\App Paths\blender.exe',
        'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths\blender.exe'
    )) {
        if (Test-Path -LiteralPath $key) { (Get-Item -LiteralPath $key).GetValue('') }
    }
)
$executables = @(foreach ($candidate in ($discovered | Where-Object { $_ } | Sort-Object -Unique)) {
    if (Test-Path -LiteralPath $candidate -PathType Leaf) {
        (Get-Item -LiteralPath $candidate).FullName
    }
})
foreach ($candidate in $BlenderExecutable) {
    if (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) {
        $notes.Add("Explicit Blender executable missing: $candidate")
    }
}

$userRoot = Join-Path $env:APPDATA 'Blender Foundation\Blender'
$profileRoots = @(
    Get-ChildItem -LiteralPath $userRoot -Directory -ErrorAction SilentlyContinue |
        Where-Object Name -match '^\d+\.\d+$' | ForEach-Object FullName
    if ($env:BLENDER_USER_RESOURCES) { $env:BLENDER_USER_RESOURCES }
    foreach ($exe in $executables) {
        $folder = Split-Path -Parent $exe
        Get-ChildItem -LiteralPath $folder -Directory -ErrorAction SilentlyContinue |
            Where-Object Name -match '^\d+\.\d+$' |
            ForEach-Object {
                Join-Path $folder "$($_.Name)\portable"
                Join-Path $folder 'portable'
                if (Test-Path -LiteralPath (Join-Path $_.FullName 'config')) { $_.FullName }
            }
    }
)
$snapshotFile = Get-ChildItem -LiteralPath $reportDirectory -Filter 'blender-live-*.json' -File |
    Where-Object { -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) } |
    Sort-Object Name -Descending | Select-Object -First 1 -ExpandProperty FullName
if (-not $snapshotFile) { $snapshotFile = Join-Path $reportDirectory 'no-live-snapshot.json' }
$live = $null
if (Test-Path -LiteralPath $snapshotFile -PathType Leaf) {
    try { $live = Get-Content -LiteralPath $snapshotFile -Raw | ConvertFrom-Json }
    catch { $notes.Add('Could not use the local Blender session snapshot for path discovery.') }
}
$profileInputs = @(foreach ($folder in ($profileRoots | Sort-Object -Unique)) {
    if (Test-Path -LiteralPath $folder -PathType Container) {
        @{ root = $folder; config = (Join-Path $folder 'config') }
    }
})
foreach ($config in @($env:BLENDER_USER_CONFIG; if ($live) { $live.config })) {
    if ($config -and $config -notin @($profileInputs | ForEach-Object { $_.config })) {
        $profileInputs += @{ root = (Split-Path -Parent $config); config = $config }
    }
}
$profiles = @(foreach ($profile in $profileInputs) {
    $config = $profile.config
    $profileMatch = $live -and $live.config -eq $config
    $profile.preferences_file = Get-Item -LiteralPath (Join-Path $config 'userpref.blend') -ErrorAction SilentlyContinue |
        ForEach-Object FullName
    $profile.startup_file = Get-Item -LiteralPath (Join-Path $config 'startup.blend') -ErrorAction SilentlyContinue |
        ForEach-Object FullName
    $profile.script_paths = @(
        Join-Path $profile.root 'scripts'
        if ($profileMatch) { $live.scripts }
        if ($env:BLENDER_USER_SCRIPTS -and $profileMatch) { $env:BLENDER_USER_SCRIPTS }
    )
    $profile.extension_paths = @(
        Join-Path $profile.root 'extensions'
        if ($profileMatch -and $live.extensions) { $live.extensions }
    )
    $profile
})

# Point each child at a clean resource tree and restore this process's environment.
$resourceVariables = @(
    'BLENDER_USER_RESOURCES', 'BLENDER_USER_CONFIG', 'BLENDER_USER_SCRIPTS',
    'BLENDER_USER_EXTENSIONS', 'BLENDER_USER_DATAFILES', 'BLENDER_SYSTEM_RESOURCES',
    'BLENDER_SYSTEM_SCRIPTS', 'BLENDER_SYSTEM_EXTENSIONS', 'BLENDER_SYSTEM_DATAFILES',
    'BLENDER_SYSTEM_PYTHON'
)
$isolated = Join-Path $reportDirectory ('probe-' + [guid]::NewGuid().ToString('N'))
$originalEnvironment = @{}
foreach ($name in $resourceVariables) {
    $originalEnvironment[$name] = [Environment]::GetEnvironmentVariable($name, 'Process')
}
try {
    foreach ($name in $resourceVariables) {
        $value = if ($name -like 'BLENDER_USER_*') { Join-Path $isolated $name }
        [Environment]::SetEnvironmentVariable($name, $value, 'Process')
    }
    $installs = @(foreach ($exe in ($executables | Sort-Object -Unique)) {
        $version = (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion
        $install = @{ executable = $exe; file_version = $version; probe = $null }
        $profileVersion = if ($version -match '\d+\.\d+') { $Matches[0] }
        $startup = $profiles | Where-Object {
            $_.startup_file -and (
                ($live -and $live.executable -eq $exe -and $live.config -eq $_.config) -or
                (Split-Path -Leaf $_.root) -eq $profileVersion)
        } | Sort-Object -Property @{ Expression = { [bool]($live -and $_.config -eq $live.config) }; Descending = $true } |
            Select-Object -First 1
        $arguments = @('--background', '--factory-startup', '--disable-autoexec')
        if (-not $profileVersion -or [version]$profileVersion -ge [version]'4.2') {
            $arguments += '--offline-mode'
        }
        $arguments += @('--python-exit-code', '12', '--python', $probe, '--')
        if ($startup) { $arguments += $startup.startup_file }
        $lines = @(& $exe @arguments 2>$null)
        $marker = $lines | Where-Object { $_ -like 'BLENDER_STUDIO_INVENTORY=*' } | Select-Object -Last 1
        if ($LASTEXITCODE -eq 0 -and $marker) {
            $install.probe = $marker.Substring('BLENDER_STUDIO_INVENTORY='.Length) | ConvertFrom-Json
            if ($startup) { $install['probed_startup_file'] = $startup.startup_file }
        }
        else { $notes.Add("Blender background probe failed: $exe") }
        $install
    })
}
finally {
    foreach ($name in $resourceVariables) {
        [Environment]::SetEnvironmentVariable($name, $originalEnvironment[$name], 'Process')
    }
}

$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE '.codex' }
$codexConfigs = @(
    Join-Path $codexHome 'config.toml'
    Join-Path $root '.codex\config.toml'
) | Sort-Object -Unique
$tools = @(foreach ($name in @('git.exe', 'code.cmd', 'codex.exe', 'python.exe', 'py.exe',
    'uvx.exe', '3dsmax.exe', 'vray.exe', 'blender-agent.exe')) {
    $entry = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
    @{ name = $name; path = if ($entry) { $entry.Source } else { $null } }
})
$knownToolCandidates = @(
    Join-Path $env:ProgramFiles 'Git\cmd\git.exe'
    Join-Path $env:ProgramFiles 'Microsoft VS Code\Code.exe'
    Join-Path $env:LOCALAPPDATA 'Programs\Microsoft VS Code\Code.exe'
    Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\codex.exe'
    Get-ChildItem -LiteralPath (Join-Path $env:ProgramFiles 'Autodesk') -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName '3dsmax.exe' }
)
$agentPackages = @(Get-ChildItem -LiteralPath (Join-Path $env:APPDATA 'Python') -Directory -ErrorAction SilentlyContinue |
    ForEach-Object {
        Get-ChildItem -LiteralPath (Join-Path $_.FullName 'site-packages') -Filter 'blender*agent*.dist-info' -Directory -ErrorAction SilentlyContinue
    } | ForEach-Object { @{ distribution = ($_.Name -replace '\.dist-info$', ''); path = $_.FullName } })
$mcpPorts = @(10101; if ($live) {
    $live.blender_mcp_addons | Where-Object port | ForEach-Object port
})
$listener = @(netstat.exe -ano -p tcp | ForEach-Object {
    if ($_ -match '^\s*TCP\s+(\S+:(\d+))\s+\S+\s+LISTENING\s+(\d+)\s*$' -and
        [int]$Matches[2] -in $mcpPorts) {
        $address = $Matches[1]
        $process = Get-Process -Id ([int]$Matches[3]) -ErrorAction SilentlyContinue
        @{ address = $address; process = if ($process) { $process.ProcessName } }
    }
})
if (-not $live) { $notes.Add('No live Blender snapshot. Preferences and add-on enablement are unavailable.') }
$data = [ordered]@{
    schema_version = 1
    generated_at = [DateTimeOffset]::Now.ToString('o')
    blender_installations = $installs
    profiles = $profiles
    running_processes = $running
    blender_mcp = @{
        expected_endpoint = 'http://127.0.0.1:10101'
        tcp_listeners = $listener
        agent_packages = $agentPackages
        agent_source = 'https://github.com/hotspoons/blender-agent'
    }
    dependencies_on_path = $tools
    dependencies_in_standard_locations = @($knownToolCandidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
    codex_config_paths = @($codexConfigs)
    snapshot_path = $snapshotFile
    notes = $notes
}
$python = @(
    foreach ($exe in ($executables | Sort-Object -Descending -Unique)) {
        Get-ChildItem -Path (Join-Path (Split-Path -Parent $exe) '*\python\bin\python.exe') -File -ErrorAction SilentlyContinue |
            ForEach-Object FullName
    }
    Get-Command python.exe -All -ErrorAction SilentlyContinue |
        Where-Object Source -notlike '*\WindowsApps\*' | ForEach-Object Source
) | Select-Object -First 1

$json = $data | ConvertTo-Json -Depth 40 -Compress
if ($python) {
    $previousEncoding = $OutputEncoding
    try {
        $OutputEncoding = [Text.UTF8Encoding]::new($false)
        $parsed = $json | & $python -I -B -X utf8 $probe 2>$null
        if ($LASTEXITCODE -eq 0 -and $parsed) {
            $json = $parsed
        }
        else {
            $notes.Add('Offline Python inspection failed. Extensions, add-ons and Codex settings are unavailable.')
            $json = $data | ConvertTo-Json -Depth 40 -Compress
        }
    }
    finally { $OutputEncoding = $previousEncoding }
}
else {
    $notes.Add('No Python executable found for offline manifest and Codex inspection.')
    $json = $data | ConvertTo-Json -Depth 40 -Compress
}
$result = $json | ConvertFrom-Json

function Format-InventoryValue {
    param($Value, [string] $Indent = '')
    if ($Value -is [pscustomobject]) {
        foreach ($property in $Value.PSObject.Properties) {
            $name = $property.Name -replace '_', ' '
            if ($property.Value -is [pscustomobject] -or $property.Value -is [array]) {
                "$Indent- **$name**"
                Format-InventoryValue $property.Value "$Indent  "
            }
            else {
                $display = if ($null -eq $property.Value) { 'Unavailable' } else { $property.Value }
                "$Indent- **$name** - $display"
            }
        }
    }
    elseif ($Value -is [array]) {
        if ($Value.Count -eq 0) { "$Indent- None observed" }
        foreach ($item in $Value) {
            if ($item -is [pscustomobject]) {
                $fields = @(Format-InventoryValue $item "$Indent  ")
                if ($fields.Count -gt 0) {
                    "$Indent- " + $fields[0].Substring($Indent.Length + 4)
                    $fields | Select-Object -Skip 1
                }
            }
            else { "$Indent- $item" }
        }
    }
    else { "$Indent- $Value" }
}

$stamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
$jsonPath = Join-Path $reportDirectory "workstation-$stamp.json"
$markdownPath = Join-Path $reportDirectory "workstation-$stamp.md"
$markdown = @(
    '# Blender workstation inventory'
    ''
    'Local report. Contains workstation paths and configuration metadata.'
    foreach ($section in $result.PSObject.Properties) {
        ''
        '## ' + ((Get-Culture).TextInfo.ToTitleCase(($section.Name -replace '_', ' ')))
        ''
        Format-InventoryValue $section.Value
    }
)
$result | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $jsonPath -Encoding UTF8
$markdown | Set-Content -LiteralPath $markdownPath -Encoding UTF8
Write-Output $jsonPath, $markdownPath
