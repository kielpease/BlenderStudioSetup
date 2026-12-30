# RenderView PRO 0.0.88 release

Central release: https://github.com/kielpease/BlenderStudioSetup/releases/tag/renderview-pro-v0.0.88
Asset: https://github.com/kielpease/BlenderStudioSetup/releases/download/renderview-pro-v0.0.88/renderview_pro-0.0.88.zip
Published: 2026-12-30T19:56:44Z
Source release: https://github.com/kielpease/RenderViewPRO/releases/tag/v0.0.88
Source published: 2026-12-30T19:56:13Z
Source revision: 31497c1fc219aefb575882b4e22b36bc4555b73b (v0.0.88)
Central release tag base: b6b13629ade7d5c4c58cf1ae9908006d2af4bda7
SHA-256: 938ae29bf41e153f2026dbcb73784c580037c4fac20de15ae5b5f93fba192c80

Owner reviewed the exact 0.0.88 test ZIP, reported the current build looked good,
and authorized #STABLE/#RELEASE on December 30, 2026. Exact manual test date and
specific physical Cancel coverage were not separately recorded. Preserve the
accepted ZIP unchanged. All 43 package files match the committed source, with
only text line-ending normalization for Git comparison.

M6 is accepted for Cycles/EEVEE only: PNG/TIFF16, EXR32, JPEG/WebP and quality,
kept auxiliary passes and confirmed recovery cleanup, bounded Levels previews,
paired Settings/viewer activation, anchored file options and shared/configurable
save folders. System-temp unsaved slot sessions still require saving the blend to
retain them. Custom paths and existing saved libraries are preserved.

Isolated Windows Blender 5.2.5 LTS (5f2fd03c4701) release checks passed: actual
Cycles/EEVEE full/region rendering and restoration, Levels/A-B/wipe and source-safe
Save Displayed, exact-ZIP validation/install/enable/uninstall. Earlier relevant
encoder/native-picker/pass-restart/migration/cleanup/UHD checks were reused where
inputs did not change. User review is separate from these automated checks.

Native Cancel X automation did not confirm cancellation; do not claim it passed.
Other platforms, monitor/DPI layouts, unusual OCIO/HDR displays and advanced Live
EEVEE scene/focus/undo/load behavior remain unverified. Live capture is opaque,
window-sized 8-bit without Render Result passes. Recipes remain session-only;
independent A/B/frame ranges and optional setup/recipes/PSD remain future work.

Both public ZIP and checksum downloads matched before updating the catalog.
Required/optional package dependencies remain empty; minimum Blender 5.2.0 is
declared metadata, not validation of every build. Other five catalog records,
previous assets, production profiles and unrelated tool repositories are unchanged.
