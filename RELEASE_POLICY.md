# Stable Release Policy

## Approval

Only the exact package ZIP approved and tested by the owner may be listed as the stable version. A newer development build does not replace it automatically. Record owner approval and distinguish owner-reported manual testing from checks performed by this repository.

## Package requirements

Before central release, verify the add-on identifier, display name, version, Blender compatibility, ZIP structure, declared dependencies, and SHA-256 against the source package. Record the source repository and source commit or release tag when available. Include concise release notes and known limitations. Do not invent missing details.

## GitHub Releases

Use immutable, versioned GitHub Release assets for ZIP packages. Do not overwrite a versioned asset or tag with different contents. Keep previous stable versions available for rollback. The repository manifest points to the asset and is updated only after the asset is available and its checksum has been verified.

## Manual installation and updates

Artists install or update through Blender's extension/add-on preferences using the approved ZIP. BlenderToolbar may check the manifest and link to a package. It must not install, update, enable, or disable add-ons automatically. Manifest access failure or offline use must not affect normal BlenderToolbar operation.

## Current draft

`manifest.json` is a draft. Its package records identify the exact owner-selected ZIPs and their checksums. GitHub Release URLs, release dates, and source revisions remain unresolved where not available. The owner-selected local package versions differ from values in BlenderToolbar's source stable manifest for Material Browser, Parametric Primitives, and RenderView PRO; Blender Object Renamer 0.1.17 also has a different hash. Resolve these records before publication. No releases have been published by this repository as part of this work.
