Current status: all six versioned releases are published and public downloads were verified against catalog SHA-256 values. See docs/published_releases.json. The manifest records the verified asset URLs and publication dates. Earlier preparation and partial-publication notes below are historical.

# Package URL inventory

These are source download locations, not approved central release asset URLs.
Catalog `download_url` fields remain unset until immutable versioned assets are
published and their downloaded checksums verified.

## Owner-provided stable directories

- [Object Renamer](https://github.com/kielpease/BlenderObjectRenamer/tree/main/stable)
- [Material Browser](https://github.com/kielpease/BlenderMaterialBrowser/tree/main/stable)
- [Parametric Primitives](https://github.com/kielpease/BlenderParametricPrimitives/tree/main/stable)

These are source directory pages supplied by the owner. They are distinct from
direct ZIP URLs and versioned release assets; owner access while signed in does
not establish anonymous access for BlenderToolbar users.

| Package | Current source URL | Verification |
| --- | --- | --- |
| BlenderToolbar 1.0.11 | https://raw.githubusercontent.com/kielpease/BlenderToolbar/main/stable/BlenderToolbar-1.0.11.zip | URL returned by GitHub stable directory API; `main` is mutable. |
| Spline 1.2.4 | https://extensions.blender.org/download/sha256:4aeee2fbf8e0830827535252c8d330ec8aafaae8bdc1f1959a1b4d7f4bfe32ba/add-on-spline-maker-v1.2.4.zip | Previously downloaded and verified against catalog hash. |
| Material Browser 0.1.8 | https://raw.githubusercontent.com/kielpease/BlenderMaterialBrowser/main/stable/blender_material_browser-0.1.8.zip | Public download verified against catalog SHA-256 after owner made repository public; `main` is mutable. |
| Object Renamer 0.1.17 | https://raw.githubusercontent.com/kielpease/BlenderObjectRenamer/main/stable/blender_object_renamer-0.1.17.zip | Public download verified against catalog SHA-256 after owner made repository public; `main` is mutable. |
| Parametric Primitives 0.1.23 | https://raw.githubusercontent.com/kielpease/BlenderParametricPrimitives/main/stable/blender_parametric_primitives-0.1.23.zip | Public download verified against catalog SHA-256 after owner made repository public; `main` is mutable. |
| RenderView PRO 0.0.71 | https://raw.githubusercontent.com/kielpease/RenderViewPRO/main/stable/renderview_pro-0.0.71.zip | URL returned by GitHub stable directory API; downloaded package previously verified against catalog hash. `main` is mutable. |

GitHub release API checks found no release assets for the selected versions:
BlenderToolbar and RenderView PRO returned empty release lists; Spline exposed
older 1.1.0 and 1.1.3 release assets only. The other three repositories returned
404 during the initial check. After the owner made those repositories public,
their stable directory APIs and exact catalog ZIP downloads succeeded. Release
asset availability for those three has not yet been rechecked.

## Next step

Prepare versioned releases in BlenderStudioSetup using the six verified staged
ZIPs. Publication requires separate owner authorization. After assets exist,
record their actual URLs and verify downloaded SHA-256 before updating the
catalog. Do not substitute guessed release URLs or GitHub-generated source ZIPs.
