# Release Procedure

1. Finish development and testing in the add-on's independent source repository.
2. Build the installable ZIP using that repository's packaging procedure.
3. Confirm the owner approved this exact ZIP as stable and record the manual test status.
4. Verify the add-on identifier, version, Blender compatibility, archive structure, dependencies, source revision, and release notes.
5. Compute SHA-256 and compare it after upload.
6. Publish an immutable, versioned GitHub Release asset. Keep previous release assets available.
7. After the asset is available, update `manifest.json` with its URL, version, checksum, source revision, release date, and notes.
8. Run the manifest and release validation scripts and review their output.

Never replace an existing versioned asset with different bytes. Do not publish or change a stable version without owner approval.
