# Project Status

## Scope

Central distribution of manually installed, owner-approved stable Blender add-on ZIPs. Add-on source stays in each independent repository. No installer, custom Blender distribution, automatic updates, backend, or database.

## Decisions

- RenderView PRO 0.0.82 is published in both owning and central repositories. Owner confirmed the exact ZIP; public SHA-256 is d7748570f4bbea8557a48821ebdcc392b14f0bd9a21ae9c7026ea4fa2b18ee12. Only its catalog entry changed; see docs/renderview_pro_0.0.82_release.md. M6 formats remain planned and prior assets stay available.

- Consolidation's previously blocked packaging and combined workflows now pass with repaired Material Browser main `0d48167`. Existing consolidation branches are integrated into stable main without version bumps, releases, or directory deletion. Material Browser remains 0.1.8. See `docs/agents/consolidation.md` for the checkpoint and remote verification requirements; earlier blocked snapshots are historical.

- One primary checkout per active tool is the intended development layout. Render Controls is historical-only registry inventory; its active rendering/testing responsibilities move to RenderView PRO. Nested clones remain on disk pending deletion approval. Cross-repository consolidation validation passed after Material Browser repair; completed work is authorized for stable integration without releases or deletions; see `docs/agents/consolidation.md` for preserved ignored artifacts and validation blockers.

- RenderView PRO 0.0.73 is now centrally published with verified SHA-256 `ea3f1cdd93e62ab33f137f6c81b72e0a1177b13e0016dfbda74bd44a0bba7539`, resolving the previous 0.0.73 source/0.0.71 catalog mismatch. See `docs/renderview_pro_0.0.73_release.md` for owner approval, source testing, limitations, and publication checks. Older audit/handoff pending-release statements are historical.

- Integrated Global Codex Repository Protocol v1.0 coordination instructions and a central tool registry. Setup audit covers seven source owners and four nested alternate checkouts. No tool branches or releases changed. See `docs/agents/suite-audit.md` for stale checkouts, RenderView 0.0.73/catalog 0.0.71 mismatch, and unavailable legacy PR access. Coordinator setup is validated for main under the owner's #STABLE authorization; source checkout discrepancies remain audit-only exclusions, so no suite-wide STABLE claim is made.

- Published Object Renamer 0.1.18 from source revision `d2d46ccd077602044f821764e886e773fb9568d2` after exact-package owner approval. Public download checksum and existing validation scripts passed. Other catalog packages are unchanged; 0.1.17 remains available for rollback. See `docs/object_renamer_0.1.18_release.md` for testing evidence and limitations.
- All six versioned releases are now published publicly. Every downloaded asset matched the catalog SHA-256. Local manifest status is `published` with actual asset URLs and central release dates; the catalog and release records are included in this publication commit. See `docs/published_releases.json`. Earlier draft and partial-publication notes below are historical.
- Publication was authorized. Created `blender-toolbar-v1.0.11` with the exact staged Toolbar ZIP, but anonymous download verification returned 404 because BlenderStudioSetup is private. Stopped before creating the other five releases or updating catalog URLs/status. The existing pilot release was untouched. Resolve distribution visibility before resuming; do not recreate or replace the Toolbar asset.
- Six versioned release drafts are prepared in `docs/release_drafts/`, with matching source revisions and static dependency review recorded. Next milestone is owner review and separate authorization for publication; no tags or releases have been created.
- At the owner's direction, all six package test dates are recorded as "date not recorded". Source promotion dates and Blender build dates remain separate evidence, not substitutes for test dates.
- The owner confirms all testing was on Windows 11. This is testing evidence, not an operating-system requirement. See release readiness for exact-package testing details and remaining unknown dates.
- Recovered Parametric Primitives 0.1.23 from the updated local source stable directory into ignored staging. Its SHA-256 matches the existing catalog and source checksum record, and release package validation passed. All six current catalog entries now have matching staged ZIPs; older staging alternatives remain available. Historical discrepancy notes below describe earlier checks, not current staging. Exact source revisions and manual testing records still require completion.
- The owner selected the staged source-stable Object Renamer 0.1.17 ZIP for the draft catalog, with SHA-256 `d3af171a8b44a034804e3be8dbfe032669f9efe1285ba75b2897aff609ce4370`. This resolves its catalog checksum discrepancy; exact manual testing details for these bytes and source revision remain unresolved.
- The owner selected staged Material Browser 0.1.8 for the draft catalog, replacing 0.1.7. Its source stable checksum is recorded; exact manual test details and source revision remain unresolved.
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

- Staging/catalog discrepancies are resolved for all six selected ZIPs. Complete the remaining provenance and testing gates in [release readiness](docs/release_readiness.md).
- Confirm exact source commits/tags, release dates, and release notes for the selected ZIPs.
- Confirm the BlenderToolbar legacy Render Controls fallback's intended lifecycle; the inspected source routes its Render Settings action to RenderView PRO but retains a fallback implementation.
- Publish versioned GitHub Release assets only after the release metadata is complete and the owner authorizes publication.
- Prepare BlenderToolbar integration notes; do not modify the BlenderToolbar repository.

## Known limitations

- All six selected catalog ZIPs are staged and passed package validation. Older alternate ZIPs remain in ignored staging. See [release readiness](docs/release_readiness.md) for source-reported testing and unresolved provenance.
- `manifest.json` has no central download URLs yet and remains `draft`.
- All ZIP files in `addons/` are ignored by Git and serve only as local staging copies.
- `config/toolbar/layout.json` remains as an ignored future configuration item and is outside the active distribution scope.
- At audit start, Git status showed existing edits to `AGENTS.md`, `README.md`, and `config/baseline.json`, plus `config/toolbar/` as untracked. The configuration folder was preserved and is now ignored; the old baseline was migrated into the new catalog structure.

## Next milestone

Complete the provenance, dependency review, release notes, and exact-package testing records in docs/release_readiness.md, then prepare versioned release assets for separate publication authorization.
