# RenderView PRO 0.0.82 release

Central release: https://github.com/kielpease/BlenderStudioSetup/releases/tag/renderview-pro-v0.0.82
Asset: https://github.com/kielpease/BlenderStudioSetup/releases/download/renderview-pro-v0.0.82/renderview_pro-0.0.82.zip
Published: 2026-12-29T21:53:16Z
Source release: https://github.com/kielpease/RenderViewPRO/releases/tag/v0.0.82
Source revision: 5b086f68e2977b0549a72044a1eed0fca6b31347 (tag v0.0.82)
SHA-256: d7748570f4bbea8557a48821ebdcc392b14f0bd9a21ae9c7026ea4fa2b18ee12

Owner authorized both destinations and confirmed testing this exact ZIP. Approval
was recorded on 2026-12-29; manual test date was not recorded. The approved ZIP was
not rebuilt; all 39 files match the source revision (text line endings normalized).

Adds docked/resizable Levels and histogram, live numeric/mouse adjustments, linked
A/B/wipe previews, Save Displayed and wipe/region handle polish. Includes 0.0.74
render-window/Ctrl+Enter/layout improvements. PNG remains 8-bit SDR sRGB with the
view baked; EXR is adjusted 32-bit scene-linear HDR. Originals remain unchanged.

Validation performed during release in isolated Windows Blender 5.2.5 LTS
(5f2fd03c4701): Levels/histogram references, actual EEVEE/Cycles full-region render
checks and exact-ZIP install/enable/uninstall passed. Prior passing screenshots,
alpha/HDR/PNG-EXR export references, A/B/wipe, source/slot preservation, gestures,
save/Undo cleanup, file-picker and header checks were reused where inputs did not
change. The region blocker was a historical test's small viewport at 800% zoom;
only its canvas setup/coordinate guard changed, not the approved add-on bytes.

Both public ZIP downloads and checksum assets were verified before updating the
catalog. Required/optional add-on dependencies are empty; declared minimum Blender
5.2.0 is metadata, not validation of every build. Other catalog records are unchanged.

Limitations: large-image responsiveness/memory, unusual OCIO, macOS/Linux and
V-Ray remain unverified. Live EEVEE advanced/focus/undo-load behavior remains a
known limitation; its opaque 8-bit exit capture has no Render Result passes.
Recipes remain session-only; independent A/B is deferred to M7 and durable recipe
metadata/sidecars to optional M8. JPG/WEBP/TIFF/16-bit PNG are planned M6 work.
Previous published versions remain available for rollback. Production profiles
and unrelated tool/source repositories were not modified.
