# BlenderStudioSetup

Suite Git/release coordination uses [tool-registry.json](tool-registry.json) and
the [repository protocol handoff](docs/agents/repository-handoff.md). The registry
describes source checkouts and procedures; `manifest.json` remains the published
download catalog. See the [setup audit](docs/agents/suite-audit.md) for outstanding
synchronization and release discrepancies.

Development uses one primary checkout per active tool. Render Controls is retired
from active suite operations; RenderView PRO owns rendering/settings. Nested
checkouts remain on disk pending deletion approval. See the
[consolidation handoff](docs/agents/consolidation.md) for portable path resolution,
preserved local artifacts, and remaining validation blockers.

BlenderStudioSetup is the central home for approved stable add-on releases used by the BAS graphics team. Add-on development stays in independent source repositories. This repository records stable versions, compatibility, checksums, release notes, and download links.

Installations and updates are manual. There is no custom Blender distribution or installer. BlenderToolbar may read the manifest and link to GitHub Release downloads; it will not install or update packages automatically.

## Stable catalog

The current release catalog is [manifest.json](manifest.json). All six selected packages now have published versioned release assets and verified download checksums; the local catalog records their URLs. The ZIPs in `addons/` are local staging copies and are ignored by Git. The approved studio packages are the exact files listed in the manifest; source repositories remain authoritative for their code.

## Install and update

Use Blender's **Edit > Preferences > Add-ons** or **Get Extensions > Install from Disk**, as appropriate for the package type. Select the approved ZIP from its GitHub Release asset. Review compatibility and dependencies first. BlenderStudioSetup does not install or update add-ons automatically.

See [installation instructions](docs/installation.md), [release procedure](docs/release_procedure.md), and [release policy](RELEASE_POLICY.md).

## Scope

This repository distributes stable Blender add-ons. Workstation discovery, Blender preferences and startup files, MCP configuration, shared assets, render presets, and deployment automation are outside the active scope. MaxToBlender is a separate Windows conversion tool, not a Blender add-on; its development remains in its own repository.

### Companion MAX conversion tool

MaxToBlender is the selected Windows desktop tool for converting legacy MAX scenes. The inspected build is source commit `6aa1de827d90de03416ee18df2f77b694ecd716b`, package `MaxToBlender-6aa1de8.zip`, SHA-256 `e6e89a074e21fcad415a88f3d313d64ccac1e00816a59176740658a0ea90a3a8`. The source repository and ZIP remain in the [MaxToBlender repository](https://github.com/kielpease/MaxToBlender); BlenderStudioSetup does not distribute it as an add-on.

## Add-on source repositories

- [BlenderToolbar](https://github.com/kielpease/BlenderToolbar)
- [BlenderSpline](https://github.com/kielpease/BlenderSpline)
- [BlenderMaterialBrowser](https://github.com/kielpease/BlenderMaterialBrowser)
- [BlenderObjectRenamer](https://github.com/kielpease/BlenderObjectRenamer)
- [BlenderParametricPrimitives](https://github.com/kielpease/BlenderParametricPrimitives)
- [RenderViewPRO](https://github.com/kielpease/RenderViewPRO)

## BlenderToolbar integration

BlenderToolbar 1.0.12 reads the published manifest for installed and stable versions, compatibility, and manual downloads. Startup checks are opt-in; checks never install or enable add-ons, and normal toolbar use remains available offline. See [the integration contract](docs/blendertoolbar_integration.md).
