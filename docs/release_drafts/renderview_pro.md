# RenderView PRO 0.0.71

Status: prepared locally; not published.

Proposed tag: `renderview-pro-v0.0.71`
Asset: `renderview_pro-0.0.71.zip`
SHA-256: `0b9a942d4a80dd2d864e899d71e6836593dda2f6cf864153e47741fc72b2492e`
Source: https://github.com/kielpease/RenderViewPRO
Verified source revision: `120e63829564d82d05ade347f1d19cd599110aa6`

## Changes

Opens independent Render Settings directly from the viewer toolbar gear; retains compact settings in the sidebar and includes Cycles/EEVEE controls, output presets, pass flags, and a frame queue.

## Compatibility and testing

Declared minimum Blender: 5.2.0. No maximum is declared. owner-reported tested and approved stable for this exact staged ZIP on Blender 5.2.5 LTS (5f2fd03c4701); tested on Windows 11; test date not recorded  This is owner-reported testing. Repository validation checked package metadata and checksum; no Blender runtime tests were performed here. Windows 11 is a tested platform, not an installation requirement.

## Dependencies

Required separate add-ons: none identified by static review
Optional integrations: none recorded

## Known limitations

- Single-channel reference comparison uses NumPy; ImportError disables comparison with an error. Display color conversion uses PyOpenColorIO; if unavailable, the converted readout reports unavailable.

## Publication gate

Owner publication authorization is required. Upload the exact staged ZIP, retain previous versions, verify the downloaded SHA-256, then record the actual asset URL and central release date in the catalog. Do not overwrite existing versioned assets.
