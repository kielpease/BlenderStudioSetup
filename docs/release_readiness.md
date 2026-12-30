Current status: all six catalog packages have published versioned assets. RenderView PRO is now 0.0.88 for Cycles/EEVEE; both public ZIP/checksum downloads match the exact owner-approved package and stable source. See renderview_pro_0.0.88_release.md and published_releases.json for scope, approval and validation limits. Prior version notes below are historical.

# Draft release readiness

All six catalog ZIPs are staged locally and passed `Validate-Release.ps1`.
That check verifies filename, SHA-256, identifier, version, minimum Blender
metadata, expected entry point, and selected cache/sensitive-file patterns.
It does not run Blender, establish a build revision, or fully audit dependencies.
No central assets have been published.

## Existing stable approvals and release notes

The owner confirms all six packages were already approved stable in their
respective repositories. No repeat stable approval is requested. Central
publication still requires separate authorization.

Catalog release notes are summarized from BlenderToolbar's changelog, Spline's
1.2.4 changelog, Material Browser and Object Renamer READMEs, Parametric
Primitives' stable README, and RenderView PRO's current GitHub changelog.
RenderView PRO 0.0.71 explicitly records an owner-approved stable release and
direct toolbar-gear access to independent Render Settings.

The following history anchors identify source records for further verification;
they are not automatically treated as proven build revisions:

| Package | Source history anchor |
| --- | --- |
| BlenderToolbar 1.0.11 | `1233de5cb72b98c0054da0aa6f395c86f504726c` records the stable release. |
| Spline 1.2.4 | Tag `v1.2.4` resolves locally to `fd517c9c4256bc3013f97f5db321281e7e81fd9c`. |
| Material Browser 0.1.8 | `e62e1685e41cc05a40204b61a5827886a1538973` updates the stable archive/version. |
| Object Renamer 0.1.17 | `c92f46243dd7e53c9a606fdd3e27d33a38c465de` records the stable release. |
| Parametric Primitives 0.1.23 | `24c70f0188da58922bea0b0139a39bc1e5ecfe83` updates stable with colors and curve weights. |
| RenderView PRO 0.0.71 | Current GitHub stable ZIP and changelog; local checkout remains older. |

Object Renamer's README explicitly states no separate library or BlenderToolbar
installation is required and shared window support is vendored. Material Browser
also states BlenderToolbar is optional. These support independence, while a full
package dependency review remains pending. Source promotion and changelog dates
are not substituted for central publication dates or owner test dates.

## Owner confirmation

The owner confirms testing and stable approval of the exact staged Parametric
Primitives 0.1.23 and RenderView PRO 0.0.71 ZIPs. The supplied About Blender
screenshot confirms Blender 5.2.5 LTS, build `5f2fd03c4701`. The owner confirms
all testing was on Windows 11. This records the tested platform, not an
installation requirement or a claim of testing on other operating systems. Test
dates are recorded as **date not recorded** for all six catalog packages at the
owner's direction. The screenshot's 2026-11-23 date is Blender's build
date, not the date of package testing. This is owner-reported testing; no
Blender runtime tests were performed during this repository work.

## Source-reported testing evidence

These records were read in the independent local source repositories. They
describe testing performed there, not testing performed by BlenderStudioSetup.

| Package | Evidence | Remaining gap |
| --- | --- | --- |
| BlenderToolbar 1.0.11 | Source `docs/RELEASE_2026-12-17.md` reports owner approval and Windows Blender 5.2.5 LTS (`5f2fd03c4701`) verification. Staged hash matches source stable. | Confirm build revision and exact test-to-package linkage. |
| Spline 1.2.4 | Source `docs/TEST_PLAN.md`, section 1.2.4 stable promotion, names the exact catalog SHA-256 and reports installed-extension smoke, stress, and GUI checks on Windows Blender 5.2.5 LTS with both keymaps. | Confirm build revision. Test date not recorded. Exact Blender 5.2.4 and marketplace upgrade were not tested. |
| Material Browser 0.1.8 | Source `VALIDATION.md` stable promotion dated 2026-12-17 names the exact catalog SHA-256 and states tested source was unchanged. It reports Windows Blender 5.2.5 LTS (`5f2fd03c4701`) runtime and GUI checks. | Confirm build revision. Later source changes are not evidence of changes in this stable ZIP. |
| Object Renamer 0.1.17 | Source `VALIDATION.md` stable promotion dated 2026-12-17 names the exact catalog SHA-256 and states tested source was unchanged. It reports Windows Blender 5.2.5 LTS (`5f2fd03c4701`) runtime, GUI, naming, and Undo/Redo checks. | Confirm build revision. |
| Parametric Primitives 0.1.23 | Local stable README and SHA256SUMS match staged version and hash. Owner confirms exact-ZIP testing on Windows 11, Blender 5.2.5 LTS (`5f2fd03c4701`). | Add-on source revision unresolved. Test date not recorded. |
| RenderView PRO 0.0.71 | Retrieved from GitHub `main/stable`; exact catalog hash and package metadata validated. Owner confirms exact-ZIP testing on Windows 11, Blender 5.2.5 LTS (`5f2fd03c4701`). | Add-on source revision unresolved. Test date not recorded. |

## Before publication

### Prepared release drafts and dependency disposition

Six local release drafts in `docs/release_drafts/` now contain proposed tags,
asset filenames, hashes, matching source revisions, changes, compatibility,
owner testing records, and publication gates. No releases or tags were created.

Static dependency review found no required separately installed add-on. Toolbar
provider integrations are optional and are now listed in the catalog, including
the legacy Render Controls adapter (not a new catalog package). Vendored shared
window code does not require a separate library install. The Python import scan
is static evidence, not a new runtime test or an exhaustive dynamic-path proof.

RenderView PRO imports NumPy inside single-channel reference comparison. Its
outer ImportError handler records an error and disables/clears comparison.
PyOpenColorIO conversion similarly catches ImportError and returns a display
conversion unavailable message. These are feature availability limitations, not
unconditional registration requirements. No pip install or production Blender
modification is required by this release preparation. The catalog and RenderView
draft record these limitations. Earlier dependency-review pending notes describe
the investigation before this disposition.

### Payload comparison results

Compared every packaged file to a Git archive of the candidate revision as text,
ignoring UTF-8 BOM and CRLF/LF differences. All packaged files matched for:

| Package | Matching source revision | Files |
| --- | --- | --- |
| BlenderToolbar 1.0.11 | `1233de5cb72b98c0054da0aa6f395c86f504726c` | 133 |
| Spline 1.2.4 | `fd517c9c4256bc3013f97f5db321281e7e81fd9c`, `extension/spline_maker/` | 27 |
| Material Browser 0.1.8 | `a8dd0ebd57da258594fd65b86c5b5d7f8787e146` | 12 |
| Object Renamer 0.1.17 | `c92f46243dd7e53c9a606fdd3e27d33a38c465de` | 13 |
| Parametric Primitives 0.1.23 | `24c70f0188da58922bea0b0139a39bc1e5ecfe83` | 6 |

Those matching revisions are now recorded in the catalog. This establishes
packaged text correspondence, not reproducibility of ZIP bytes or proof of a
unique original build invocation. Material Browser's later stable-update commit
`e62e168` differs in three packaged source files; its earlier release commit above
matches the ZIP. Do not substitute current checkout code for the approved ZIP.
RenderView PRO 0.0.71 was subsequently compared with remote revision
`120e63829564d82d05ade347f1d19cd599110aa6`, under `renderview_pro/`.
All 35 packaged files matched: text with BOM/line-ending normalization and binary
assets by SHA-256. That revision is now recorded in the catalog. All six packages
therefore have matching source revisions; the independent local checkout remains
unchanged. Historical unresolved-revision entries above are superseded by these
comparison results.

A static scan of packaged Python imports found Blender modules and Python standard
library modules across the packages. RenderView PRO additionally references
`numpy` and `PyOpenColorIO`; their runtime availability and guarded fallback paths
require closer review before declaring dependency verification complete. Shared
window support is bundled inside the relevant ZIPs. No separate dependency
installation has been inferred from this import scan. Dynamic imports and optional
integration paths still require review; the empty catalog dependency lists should
not be interpreted as a completed exhaustive audit.

- Resolve exact build revisions without assuming a current checkout or packaging commit is the build source.
- Review declared dependencies, release notes, and known limitations for each exact ZIP.
- Complete any missing exact-package test linkage and Blender build/platform records. Test dates are explicitly recorded as date not recorded; do not infer them from promotion or build dates. Preserve the distinction between metadata minimum versions and tested versions.
- Prepare immutable versioned release assets and obtain separate publication authorization. Only after publication and remote checksum verification should central download URLs and release dates be filled in and the catalog marked published.

Source promotion dates above are evidence dates; they are not central release dates.
