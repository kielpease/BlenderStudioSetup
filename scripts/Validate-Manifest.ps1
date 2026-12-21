[CmdletBinding()]
param(
    [string]$ManifestPath
)

$ErrorActionPreference = 'Stop'
if (-not $ManifestPath) { $ManifestPath = Join-Path $PSScriptRoot '..\manifest.json' }
$path = (Resolve-Path -LiteralPath $ManifestPath).Path
$manifest = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json

if ($manifest.schema_version -ne 1) { throw 'Unsupported manifest schema_version.' }
if ($manifest.status -notin @('draft', 'published')) { throw 'Manifest status must be draft or published.' }
if (-not $manifest.repository -or $manifest.repository -notmatch '^https://') { throw 'Manifest repository must be an HTTPS URL.' }
if (-not $manifest.addons -or $manifest.addons.Count -eq 0) { throw 'Manifest must contain at least one add-on.' }

$seenIds = @{}
$seenFiles = @{}
foreach ($addon in $manifest.addons) {
    foreach ($field in @('id', 'name', 'stable_version', 'source_repository', 'dependencies', 'approval')) {
        if (-not $addon.$field) { throw "Add-on entry is missing required field '$field'." }
    }
    if ($seenIds.ContainsKey($addon.id)) { throw "Duplicate add-on id '$($addon.id)'." }
    $seenIds[$addon.id] = $true
    if ($addon.source_repository -notmatch '^https://') { throw "Source repository for '$($addon.id)' must be HTTPS." }

    if (-not $addon.blender_compatibility.minimum) { throw "Minimum Blender version is missing for '$($addon.id)'." }
    if (-not $addon.package.filename -or [IO.Path]::GetFileName($addon.package.filename) -ne $addon.package.filename) {
        throw "Package filename for '$($addon.id)' must be a filename without a path."
    }
    if ($seenFiles.ContainsKey($addon.package.filename)) { throw "Duplicate package filename '$($addon.package.filename)'." }
    $seenFiles[$addon.package.filename] = $true
    if ($addon.package.sha256 -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid SHA-256 for '$($addon.id)'." }
    if ($addon.package.download_url -and $addon.package.download_url -notmatch '^https://') { throw "Download URL for '$($addon.id)' must be HTTPS." }
    if ($addon.source_revision -and $addon.source_revision -notmatch '^[0-9a-fA-F]{7,64}$') { throw "Invalid source revision for '$($addon.id)'." }
    if ($addon.release_date -and $addon.release_date -notmatch '^\d{4}-\d{2}-\d{2}$') { throw "Invalid release date for '$($addon.id)'." }
    if ($null -eq $addon.dependencies.required -or $null -eq $addon.dependencies.optional) { throw "Dependency lists are required for '$($addon.id)'." }
    if ($addon.approval.owner_approved -ne $true -or -not $addon.approval.manual_testing) { throw "Approval and manual test status are required for '$($addon.id)'." }

    if ($manifest.status -eq 'published') {
        if (-not $addon.package.download_url) { throw "Published add-on '$($addon.id)' has no download URL." }
        if (-not $addon.release_date) { throw "Published add-on '$($addon.id)' has no release date." }
    }
}

Write-Output "Manifest valid: $($manifest.addons.Count) add-ons; status=$($manifest.status)."
