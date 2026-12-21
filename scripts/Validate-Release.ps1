[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$AddonId,
    [Parameter(Mandatory = $true)][string]$PackagePath,
    [string]$ManifestPath
)

$ErrorActionPreference = 'Stop'
if (-not $ManifestPath) { $ManifestPath = Join-Path $PSScriptRoot '..\manifest.json' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$manifest = Get-Content -LiteralPath (Resolve-Path -LiteralPath $ManifestPath) -Raw | ConvertFrom-Json
$addon = $manifest.addons | Where-Object { $_.id -eq $AddonId } | Select-Object -First 1
if (-not $addon) { throw "Add-on '$AddonId' is not present in the manifest." }
$package = (Resolve-Path -LiteralPath $PackagePath).Path
if ([IO.Path]::GetFileName($package) -ne $addon.package.filename) { throw 'Package filename does not match the manifest.' }
$hash = (Get-FileHash -LiteralPath $package -Algorithm SHA256).Hash.ToLowerInvariant()
if ($hash -ne $addon.package.sha256.ToLowerInvariant()) { throw 'Package SHA-256 does not match the manifest.' }

$archive = [IO.Compression.ZipFile]::OpenRead($package)
try {
    $entries = @($archive.Entries | ForEach-Object { $_.FullName.Replace('\', '/') })
    $extensionManifest = $archive.Entries | Where-Object { $_.FullName -eq 'blender_manifest.toml' } | Select-Object -First 1
    if ($extensionManifest) {
        $reader = [IO.StreamReader]::new($extensionManifest.Open())
        try { $metadata = $reader.ReadToEnd() } finally { $reader.Dispose() }
        $id = [regex]::Match($metadata, '(?m)^id\s*=\s*"([^"]+)"').Groups[1].Value
        $version = [regex]::Match($metadata, '(?m)^version\s*=\s*"([^"]+)"').Groups[1].Value
        $minimum = [regex]::Match($metadata, '(?m)^blender_version_min\s*=\s*"([^"]+)"').Groups[1].Value
    } else {
        $entry = $archive.Entries | Where-Object { $_.FullName -eq "$AddonId/__init__.py" } | Select-Object -First 1
        if (-not $entry) { throw "ZIP is missing '$AddonId/__init__.py' or blender_manifest.toml." }
        $reader = [IO.StreamReader]::new($entry.Open())
        try { $metadata = $reader.ReadToEnd() } finally { $reader.Dispose() }
        $versionMatch = [regex]::Match($metadata, '(?s)version["'']?\s*:\s*\(([^)]+)\)')
        $minimumMatch = [regex]::Match($metadata, '(?s)blender["'']?\s*:\s*\(([^)]+)\)')
        if (-not $versionMatch.Success -or -not $minimumMatch.Success) { throw 'Traditional add-on bl_info version metadata could not be read.' }
        $version = (($versionMatch.Groups[1].Value -split ',') | ForEach-Object { $_.Trim() } | Where-Object { $_ }) -join '.'
        $minimum = (($minimumMatch.Groups[1].Value -split ',') | ForEach-Object { $_.Trim() } | Where-Object { $_ }) -join '.'
        $id = $AddonId
    }
    if ($id -ne $AddonId) { throw "Package identifier '$id' does not match manifest id '$AddonId'." }
    if ($version -ne $addon.stable_version) { throw "Package version '$version' does not match manifest version '$($addon.stable_version)'." }
    if ($minimum -ne $addon.blender_compatibility.minimum) { throw "Package Blender minimum '$minimum' does not match manifest." }
    if ($entries | Where-Object { $_ -match '(^|/)(__pycache__|\.env)(/|$)|\.pyc$|\.(pem|key)$' }) { throw 'ZIP contains a cache or sensitive-file pattern.' }
} finally {
    $archive.Dispose()
}

Write-Output "Release package valid: $AddonId $version; Blender $minimum+; SHA-256 matched."
