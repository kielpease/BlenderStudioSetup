## 2026-12-29 - RenderView PRO 0.0.82

- Publish the exact owner-approved/tested ZIP in both source and central GitHub Releases, verify public hashes, and update only RenderView PRO catalog/source/approval records. Add Levels, Save Displayed and wipe/region polish; M6 format expansion remains pending. Preserve previous versioned assets and other add-ons.

# Changelog

## Unreleased

- Completed primary-checkout consolidation validation after Material Browser repair and integrated the existing branches into main. Corrected the scene-popup test's disabled-provider expectation; no production behavior, package version, published asset, or repository directory changed in this final validation step.

- Consolidated active suite inventory onto primary checkouts, retired standalone Render Controls from active commands, and documented checksum-verified preservation and migrated rendering test coverage. No repository directories or releases were removed or published.

- Published owner-approved RenderView PRO 0.0.73 with verified source payload and public download checksum. Updated its catalog entry and release records; 0.0.71 remains available for rollback. Other packages are unchanged.

- Added the central managed-tool registry, suite command/approval gates, handoff and per-checkout audit, plus a read-only registry validator. Preserved existing release procedures and catalog; no tool releases created.

- Published BlenderToolbar 1.0.12, verified the downloaded asset checksum against the source stable ZIP, and updated the published catalog. See docs/blender_toolbar_1.0.12_release.md.

- Published owner-approved Object Renamer 0.1.18, verified its public asset checksum, and updated only its catalog entry. Version 0.1.17 remains available for rollback; see `docs/object_renamer_0.1.18_release.md`.
- Published all six approved versioned release assets, verified public download checksums, and updated the local catalog with actual URLs, release dates, and published status. Catalog and documentation are included in this publication commit.
- Created the authorized BlenderToolbar 1.0.11 versioned release; paused remaining publication when anonymous verification revealed the central repository is private. Catalog remains draft.
- Prepared six local versioned release drafts and recorded optional Toolbar integrations and RenderView PRO dependency fallback behavior from static inspection.
- Matched all 35 RenderView PRO 0.0.71 packaged files to GitHub revision `120e63829564d82d05ade347f1d19cd599110aa6` and recorded its source revision.
- Matched packaged text contents to source revisions for five add-ons and recorded those revisions; documented remaining RenderView PRO and dependency review work.
- Verified public stable ZIP downloads for Material Browser, Object Renamer, and Parametric Primitives against catalog checksums after repository visibility changes.
- Collected current package source URLs and GitHub release availability in `docs/package_urls.md`; central download URLs remain unresolved pending publication.
- Filled all six draft catalog release notes from source documentation and recorded existing stable approvals and source history anchors without guessing build revisions.
- Recorded all six package test dates as "date not recorded" at the owner's direction.
- Recorded Windows 11 as the owner-tested platform without adding an operating-system requirement.
- Recorded owner-confirmed exact-ZIP testing and stable approval for Parametric Primitives 0.1.23 and RenderView PRO 0.0.71 on Blender 5.2.5 LTS build `5f2fd03c4701`; platform and test date remain unconfirmed.
- Validated all six staged catalog packages and recorded source-reported testing evidence and remaining release gates in `docs/release_readiness.md`.
- Recovered and validated Parametric Primitives 0.1.23 from local stable, completing staging for all six current catalog entries.
- Updated Object Renamer 0.1.17's draft catalog checksum to the owner-selected staged source-stable ZIP.
- Updated the draft Material Browser catalog entry to the owner-selected staged 0.1.8 ZIP and its verified checksum.
- Recovered RenderView PRO 0.0.71 from GitHub stable and validated it against the existing catalog.
- Recovered Spline 1.2.4 from Blender Extensions and validated it against the catalog checksum and package metadata.
- Staged available alternate source stable packages at the owner's request without changing the approved draft catalog.
- Recorded missing staging ZIPs as a release blocker and reconfirmed discrepancies with available source stable packages.
- Recovered and validated the manifest-pinned BlenderToolbar 1.0.11 staging ZIP; five selected packages remain unavailable.
- Reframed BlenderStudioSetup as a manual stable add-on distribution repository.
- Added a draft stable manifest for the owner-selected ZIPs.
- Added release, installation, and BlenderToolbar integration documentation.
- Retired the previous workstation inventory and MCP deployment workflow from the tracked project scope.
