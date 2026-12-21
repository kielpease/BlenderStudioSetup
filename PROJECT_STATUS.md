# Project Status

## Scope

Central distribution of manually installed, owner-approved stable Blender add-on ZIPs. Add-on source stays in each independent repository. No installer, custom Blender distribution, automatic updates, backend, or database.

## Decisions

- GitHub Releases are the planned host for immutable versioned ZIP assets.
- The root `manifest.json` is the central stable catalog and is currently a draft.
- The exact ZIPs in the local `addons/` staging folder are owner-selected for the catalog. They are Git-ignored and have not been published as BlenderStudioSetup release assets.
- The owner reports that the add-ons work in the current setup. The exact test date/build and release records are not yet captured in this repository.
- MaxToBlender is the selected separate Windows desktop conversion tool, not an add-on. The inspected build is commit `6aa1de827d90de03416ee18df2f77b694ecd716b` with ZIP SHA-256 `e6e89a074e21fcad415a88f3d313d64ccac1e00816a59176740658a0ea90a3a8`; its repository is not changed or distributed here.

## Completed

- Audited the existing repository and identified inventory/deployment, MCP, and local configuration content outside the revised release scope.
- Inspected the six staged add-on ZIPs and recorded identifiers, versions, minimum Blender versions, and SHA-256 hashes.
- Confirmed and recorded the six owner-account source repository URLs in the manifest and README.
- Added the draft stable manifest and release documentation.

## Outstanding

- Resolve differences between selected ZIPs and source-repository stable records for Material Browser, Parametric Primitives, RenderView PRO, and Object Renamer.
- Confirm exact source commits/tags, release dates, and release notes for the selected ZIPs.
- Confirm the BlenderToolbar legacy Render Controls fallback's intended lifecycle; the inspected source routes its Render Settings action to RenderView PRO but retains a fallback implementation.
- Publish versioned GitHub Release assets only after the release metadata is complete and the owner authorizes publication.
- Prepare BlenderToolbar integration notes; do not modify the BlenderToolbar repository.

## Known limitations

- `manifest.json` has no central download URLs yet and remains `draft`.
- All ZIP files in `addons/` are ignored by Git and serve only as local staging copies.
- `config/toolbar/layout.json` remains as an ignored future configuration item and is outside the active distribution scope.
- At audit start, Git status showed existing edits to `AGENTS.md`, `README.md`, and `config/baseline.json`, plus `config/toolbar/` as untracked. The configuration folder was preserved and is now ignored; the old baseline was migrated into the new catalog structure.

## Next milestone

Resolve the source-version/checksum discrepancies and complete release metadata, then validate the manifest and package ZIPs. Ask for separate authorization before publishing any release.
