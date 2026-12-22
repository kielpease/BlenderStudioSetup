[CmdletBinding()]
param([string]$RegistryPath)
$ErrorActionPreference = 'Stop'
if (-not $RegistryPath) { $RegistryPath = Join-Path $PSScriptRoot '..\tool-registry.json' }
$registry = Get-Content -LiteralPath $RegistryPath -Raw | ConvertFrom-Json
if ($registry.schema_version -ne 1) { throw 'Unsupported registry schema.' }
$catalog = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\manifest.json') -Raw | ConvertFrom-Json
$ids = @{}
$owners = @{}
$retiredIds = @{}
foreach ($tool in $registry.retired_tools) {
    if ($tool.status -ne 'retired' -or -not $tool.repository -or -not $tool.release_policy) { throw 'Invalid retired inventory record.' }
    if ($tool.alternate_checkouts.Count) { throw 'Retired tool must not retain nested checkout operations.' }
    if ($tool.catalog_id) { $retiredIds[$tool.catalog_id] = $true }
    if ($tool.repository -match '/BlenderRenderControls$') { $retiredIds['blender_render_controls'] = $true }
}
foreach ($tool in $registry.tools) {
    foreach ($field in @('name', 'repository', 'checkout', 'stable_branch', 'stable_branch_evidence', 'version_source', 'release_destination', 'build_procedure', 'validation_procedure', 'release_policy')) {
        if (-not $tool.$field) { throw "Missing registry field: $field" }
    }
    if ($tool.repository -notmatch '^https://github.com/[^/]+/[^/]+$') { throw 'Invalid owning repository URL.' }
    if ($owners.ContainsKey($tool.repository)) { throw 'Duplicate owning repository; use alternate_checkouts.' }
    $owners[$tool.repository] = $true
    if ($tool.alternate_checkouts -isnot [array]) { throw 'alternate_checkouts must be an array.' }
    foreach ($path in (@($tool.checkout) + @($tool.alternate_checkouts))) {
        if ($path -isnot [string] -or -not $path -or [IO.Path]::IsPathRooted($path) -or $path -match '^[A-Za-z]:') { throw 'Checkout hints must be relative paths.' }
    }
    if ($null -eq $tool.dependencies.required -or $null -eq $tool.dependencies.optional) { throw 'Dependency arrays required.' }
    foreach ($dependency in (@($tool.dependencies.required) + @($tool.dependencies.optional))) {
        if ($retiredIds.ContainsKey($dependency)) { throw 'Active tool references a retired suite dependency.' }
    }
    if (@($registry.retired_tools | Where-Object { $_.repository -eq $tool.repository }).Count) { throw 'Retired owner remains active.' }
    if ($tool.catalog_id) {
        if ($ids.ContainsKey($tool.catalog_id)) { throw 'Duplicate catalog identifier.' }
        $ids[$tool.catalog_id] = $true
        $entry = @($catalog.addons | Where-Object { $_.id -eq $tool.catalog_id })
        if ($entry.Count -ne 1 -or $entry[0].source_repository -ne $tool.repository) { throw 'Registry/catalog identity mismatch.' }
    }
}
foreach ($entry in $catalog.addons) {
    if (-not $ids.ContainsKey($entry.id)) { throw "Catalog tool missing from registry: $($entry.id)" }
}
Write-Output "Tool registry valid: $($registry.tools.Count) owners; $($ids.Count) catalog tools. No Git or release mutations performed."
