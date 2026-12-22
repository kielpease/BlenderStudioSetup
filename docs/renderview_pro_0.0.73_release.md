# RenderView PRO 0.0.73 release

Release: https://github.com/kielpease/BlenderStudioSetup/releases/tag/renderview-pro-v0.0.73

Asset: https://github.com/kielpease/BlenderStudioSetup/releases/download/renderview-pro-v0.0.73/renderview_pro-0.0.73.zip

Published: 2026-12-22T21:03:06Z

Source revision: 6c312a2bf2438241a57d68ad9b6a1749cee02634

SHA-256: ea3f1cdd93e62ab33f137f6c81b72e0a1177b13e0016dfbda74bd44a0bba7539

Adds optional Live EEVEE preview with pause/resume and exit capture, refreshed render-pass and Cycles Cryptomatte capture from both render entry points, per-scene window size and zoom, and viewer fit/window controls.

Owner approved the exact ZIP after manual use on 2026-12-22. Source-reported runtime/GUI and install/enable/uninstall checks passed on Windows Blender 5.2.5 LTS (5f2fd03c4701). Test date not recorded; approval date is separate. No new Blender runtime tests were performed during central publication.

Declared minimum Blender 5.2.0; no maximum declared. Source records declare no required or optional separate add-ons. Existing guarded image-processing module usage is not a separate add-on dependency. Windows is the tested platform, not an OS requirement.

Live Preview is EEVEE-only. Exit capture is opaque window-sized 8-bit viewport output without Render Result pass metadata. Toolbar Viewport Focus compatibility, undo/load transitions, advanced scenes, performance, macOS/Linux, V-Ray, and exact Blender 5.2.4 remain unverified.

Central verification: all 36 packaged files matched the supplied source revision (text BOM/line endings normalized; binary assets by hash). Approved ZIP SHA-256 and public downloaded asset checksum matched. Existing registry, catalog, and release validators passed.

Stable gate: coordinator, owning source, nested source checkout and Toolbar integration checkout were clean and fetched; corresponding HEADs matched origin/main. No source merges or changes were required. Source validation evidence is distinct from tests performed here.

Previous 0.0.71 release remains available for rollback. Other catalog entries are unchanged.
