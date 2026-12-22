# Stable consolidation checkpoint

The previously blocked checks passed with primary Material Browser main 0d48167443ebedef46e374b8df0fdc7a25389235. Its 0.1.8 package remains unchanged; no 0.1.9 release was created. Existing successful checks were reused. Only blocked companion packaging, combined registration/routing, three-tool GUI, scene reload and actual Space-key focus checks were rerun, on isolated Windows Blender 5.2.5 LTS (5f2fd03c4701). All passed.

Toolbar main d0d99c4fdcdfc7e2f8cf3bf7fad5767ad4ff9a6a and RenderView main c62e9f47bcc4f7529ca423c5801041f027e65386 were pushed, fetched and SHA-verified. The coordinator consolidation is integrated by this commit; verify its main against fetched origin/main before reporting STABLE. The one scene-popup test adjustment distinguishes the disabled RenderView provider message from direct legacy bundled compatibility; no production change was needed for that expectation.

No repository directories, branches or stashes were deleted. No version, tag, software release, published catalog package or approved ZIP changed. Preserved ignored reports/scene remain local-only. Prior blocked/pre-save statuses below are historical evidence, not current blockers.

Current validation: all previously blocked combined workflows passed with repaired Material Browser main at 0d48167. Existing branches are being integrated into main under explicit stable authorization; post-push fetch/SHA verification is required before reporting STABLE. Earlier blocked and pre-save statuses below are historical. No directory deletion or software release is included.

# Primary checkout consolidation - 2026-12-22

Status: stable integration BLOCKED by Material Browser. Development preservation uses branch `consolidation/primary-checkouts`; fetch/verify its pushed SHA before claiming SAVED. No software releases or
repository-directory deletions were performed. Earlier LOCAL snapshots below describe the pre-save state. Four nested clones remain on disk
solely pending separate removal authorization. No new source repositories exist.

## Active ownership and paths

`tool-registry.json` lists six active tools, each with one primary checkout.
All four nested alternate path entries were removed. The same registry retains
Render Controls under `retired_tools`, excluded from default suite operations.
Its primary repository, source history and historical releases remain untouched.

Toolbar `scripts/dev_paths.py` accepts `BLENDER_TOOLS_DEV_ROOT`, and packaging
accepts `--development-root`. Without configuration, it checks Toolbar's parent
and grandparent for the documented primary layout. Explicit configuration wins;
missing sources fail without cloning or falling back to nested projects/.
No drive-specific location is encoded. See Toolbar tools/README.md.

Toolbar packages only active traditional material/rename companions. RenderView
keeps its owning extension build procedure. Packaging syntax-checks all files
before writing a ZIP, includes owning SVG assets, and refuses a different-byte
overwrite. Stable ZIPs and published version metadata remain unchanged.

## Preserved local artifacts

All destinations are relative to the indicated owning primary checkout and are
Git-ignored. Each copied file was SHA-256 compared with its nested original.
These are local testing artifacts, not public release assets. Original files
remain untouched. Another computer does not receive these copies through Git.

| Owner | Original nested artifact | Preserved destination | SHA-256 |
| --- | --- | --- | --- |
| Material Browser | dist/window-size-verification.json | dist/consolidation-preservation/window-size-verification.json | ae47f2c0fb55823e42ce0062fa511a866c85c53244e05838fd410460563fa669 |
| Object Renamer | dist/standalone-renamer-undo.json | dist/consolidation-preservation/standalone-renamer-undo.json | 56ff6b77179e2907da98b7bc7185def3000837b1238e5f08c9511bf97a97c362 |
| RenderView PRO (from retired Render Controls) | dist/output-controls-verification.json | dist/consolidation-preservation/retired-render-controls/output-controls-verification.json | 081b3a836a6c856eb38ab855ea17f6b19b3a6869e4190c43242c1e2d9b6fe35f |
| RenderView PRO (from retired Render Controls) | dist/scene-settings-test.blend | dist/consolidation-preservation/retired-render-controls/scene-settings-test.blend | be89615cdf75f8641bdedb03fb82457c5f38787b97ea0203b1435ac6c7d78e8a |

Other ignored nested artifacts are caches or recoverable copies: the extracted
Renamer fixture matches retained stable 0.1.17; old ZIPs match retained archives
or primary Git history. Nested RenderView has no unique commits or objects versus
the primary; its unreachable objects also exist there, although unreachable
objects can eventually be garbage-collected. No nested Git directory was removed.

## Test coverage ownership

| Legacy responsibility | Active coverage |
| --- | --- |
| Real pass menus in Cycles/EEVEE; source scene/layer isolation; every size preset; percentage and unrelated-scene preservation; cleanup | RenderView tests/ui_output_controls.py, ported from retired blender_output_controls_gui.py |
| Frame selection/ranges/limits and output naming/separators/extensions | RenderView tests/test_settings_frames.py and test_settings_output.py; all six migrated pure tests passed |
| Repeated registration, saved scene settings, PNG switching, output paths | RenderView tests/settings_runtime.py, migrated from retired blender_runtime.py; isolated background check passed |
| Native window title/close and source context | RenderView tests/ui_settings_lifecycle.py, migrated from retired blender_gui.py |
| Actual render queue, camera/marker lock, stop/cancel, invalid inputs, cleanup | RenderView tests/ui_settings_queue.py, migrated from retired blender_render_queue_gui.py |
| Save/load with a tool window; source workspace recovery | RenderView tests/window_settings_reload.py |
| Restoring a saved popup before add-on registration | RenderView tests/saved_settings_cleanup.py, using the reload-created fixture |
| Render passes, Cryptomatte, footer layout, legacy scene-data migration | Existing RenderView tests/ui_render_passes.py and ui_output_footer.py retained; settings_migration_probe.py now persists synthetic legacy ID properties without importing/installing the retired provider |
| Toolbar routing without retired installation | Toolbar tests/blender_primary_integrations.py |
| Material and rename registration/discovery/selection/Undo behavior | Existing owner tests retained; Toolbar material/rename and combined tests now select primary sources |
| Combined viewport focus and scene popups | Existing Toolbar workflows target active RenderView settings instead of Render Controls |

The port tests current RenderView menus, not the retired UI's exact classes or
obsolete engine-specific filtering. The sizing menu uses a test-owned Blender
menu for the current preset operator; no product-only menu was invented.

## Validation and limitations

- All 44 pure Toolbar tests passed, including primary-root resolution, missing
  primary failure, retired/nested rejection, packaging identity/assets, no partial
  ZIP on bad source, and refusal to overwrite different bytes.
- Primary Object Renamer development ZIP packaging passed; stable assets unchanged.
- On isolated factory-startup Blender 5.2.5 LTS build `5f2fd03c4701`, migrated
  Cycles/EEVEE output-controls, settings save/load and saved-popup recovery passed.
- Isolated background primary-integration test passed without importing standalone
  Render Controls, including legacy saved-operator routing to RenderView.
- Six migrated RenderView pure tests and isolated settings runtime and persisted
  legacy-data migration checks passed. The latter no longer takes a retired source
  checkout argument or requires any retired registration.
- Migrated queue regression passed actual tiny Cycles/EEVEE renders, frame modes,
  camera/marker locking, stopping pending frames, cancellation-handler signaling,
  invalid inputs, scene restoration and handler/timer cleanup. Native interactive
  Escape cancellation is a separately selectable manual case, not claimed here.
- Primary Renamer packaging including SVG assets exactly reproduces the approved
  0.1.18 SHA-256; the initial development-only packaging check omitted an SVG and
  was corrected before final verification. No approved archive was overwritten.
- Migrated independent settings-window lifecycle/title/source-preservation GUI
  regression passed on the same Blender build. Toolbar's own development packaging
  passed. These are development outputs, not approved replacement release assets.
- Registry and manifest validation passed. Copied preservation files were verified
  and confirmed ignored. Python syntax and diff checks were performed.
- Material Browser's primary source contains pre-existing committed conflict
  markers. Its packaging correctly fails; combined material/rename/render GUI,
  scene-popup and companion-focus workflows cannot be runtime-certified until that
  separate source repair is completed. No attempt was made to fix it here or use
  a nested fallback. Exact Blender 5.2.4 and broader platforms remain untested.

## Remaining references and next step

Published manifests, approved shared config/startup snapshots, prior release notes
and historical audit reports are retained as evidence, not active development
instructions. In particular the published 1.0.12 Toolbar catalog metadata still
describes its optional retired integration; changing a published ZIP is forbidden.
The current active registry no longer treats that integration as a dependency.

Saved `blender_render_controls.start_render` entries and Toolbar's own legacy
`blender_toolbar.render_controls` operator retain compatibility routing to
RenderView PRO; they do not import or require the retired add-on. RenderView's
legacy scene-property migration also remains intentionally. Older cloning
examples below current-policy notices are historical. The projects/ ignore rule
and explicit nested-path rejection remain to prevent accidental tracking/reuse.

Next: repair Material Browser in its owning repository, rerun blocked combined
workflows, review/save intended changes independently in the affected repositories,
and obtain deletion authorization before removing any nested directories. No
consolidation changes should be described as a released software version.

## Final repository handoff snapshot

All listed remotes were fetched; local HEAD equals fetched origin/main. No unmerged branch work was found. No commit, push, tag, or release occurred in this task. Source GUI checks used isolated profiles only.

### BlenderStudioSetup

Repository: .
Remote: https://github.com/kielpease/BlenderStudioSetup
Current branch: main
Stable branch: main
Working tree: intended uncommitted changes
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: edcac74254a329df6711f0fbf0fec1a5a060ea34
Remote commit SHA: edcac74254a329df6711f0fbf0fec1a5a060ea34
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: LOCAL: intended setup changes uncommitted

### BlenderToolbar

Repository: ../BlenderToolbar/BlenderToolbar
Remote: https://github.com/kielpease/BlenderToolbar.git
Current branch: main
Stable branch: main
Working tree: intended uncommitted changes
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: 24fbdcd93603d7e31ba8c21b5ae0e78ae7ca0ea5
Remote commit SHA: 24fbdcd93603d7e31ba8c21b5ae0e78ae7ca0ea5
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: LOCAL: intended path/test/runtime-routing changes uncommitted; combined Material Browser workflows blocked

### RenderView PRO

Repository: ../RenderViewPRO
Remote: https://github.com/kielpease/RenderViewPRO
Current branch: main
Stable branch: main
Working tree: intended uncommitted changes
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: fa022e8c15efe333404d2b720c6974216159d461
Remote commit SHA: fa022e8c15efe333404d2b720c6974216159d461
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: LOCAL: intended test/documentation changes uncommitted; rendering implementation unchanged

### Material Browser

Repository: ../BlenderMaterialBrowser
Remote: https://github.com/kielpease/BlenderMaterialBrowser
Current branch: main
Stable branch: main
Working tree: tracked tree clean; see ignored-artifact notes above
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: e7aad11da7dff4dcfd50e72a8ff685ee598eecd3
Remote commit SHA: e7aad11da7dff4dcfd50e72a8ff685ee598eecd3
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: LOCAL: ignored preserved report only; tracked tree clean; existing source conflicts block packaging

### Object Renamer

Repository: ../BlenderObjectRenamer
Remote: https://github.com/kielpease/BlenderObjectRenamer
Current branch: main
Stable branch: main
Working tree: tracked tree clean; see ignored-artifact notes above
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: d2d46ccd077602044f821764e886e773fb9568d2
Remote commit SHA: d2d46ccd077602044f821764e886e773fb9568d2
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: LOCAL: ignored preserved report only; tracked tree clean

### Render Controls historical primary

Repository: ../BlenderRenderControls
Remote: https://github.com/kielpease/BlenderRenderControls
Current branch: main
Stable branch: main
Working tree: tracked tree clean; see ignored-artifact notes above
Ahead/behind: 0/0
Unmerged work: none found
Local commit SHA: 42ed9f8739993e0bae00a48b309afb436c33cb2f
Remote commit SHA: 42ed9f8739993e0bae00a48b309afb436c33cb2f
Remote verification: matched fetched origin/main
Tests/validation: see validation matrix above; no production Blender changes
Release version: unchanged; none published
Remaining work: review/save intended changes; repair Material Browser separately; no directory deletion authorized
Completion status: SAVED: unchanged; retired from active suite inventory

The four nested clones remain clean at their synchronized original commits. Their refs and files were not modified by consolidation; they are excluded from the active registry. The nested RenderView active branch remains release/stable-sync. Full suite runtime certification remains BLOCKED by Material Browser; no overall STABLE/RELEASED claim is made.
