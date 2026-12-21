# BlenderToolbar Manifest Integration

BlenderToolbar may read the raw `manifest.json` from the BlenderStudioSetup GitHub repository. The manifest is data only; no backend is required.

For each add-on, compare the installed version with `stable_version`, show Blender compatibility and installation status, and offer a link to `package.download_url` when it is available. The manifest uses Blender package identifiers in `id`. Unknown or unavailable values must be shown as unavailable rather than guessed.

Use a manual **Check for updates** action. An optional startup check may be added later as a user preference. A timeout, invalid manifest, GitHub outage, or offline workstation must leave BlenderToolbar operating normally. Never install, update, enable, or disable an add-on automatically.

This document describes the integration contract only. It does not change BlenderToolbar or implement the Studio interface.

## Current rendering integration assessment

The inspected BlenderToolbar source routes its Render Settings action to `renderview_pro.open_render_settings`, and RenderView PRO defines that operator and its settings implementation. BlenderToolbar still contains a `BLENDERTOOLBAR_OT_render_controls` implementation and an optional replacement adapter, so the launcher integration is present but a full removal of the legacy fallback has not been verified. No source repository was modified.
