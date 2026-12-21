# BlenderStudioSetup Agent Instructions

## Mission

BlenderStudioSetup is the central distribution repository for explicitly approved, tested stable Blender add-on ZIP packages. Each add-on's independent repository remains its source of truth. Keep this repository focused on stable packages, a machine-readable manifest, release documentation, compatibility information, and lightweight validation.

Installations and updates are manual. Do not build a custom Blender distribution, installer application, automatic package manager, backend service, or database. BlenderToolbar may check the stable manifest and link to approved downloads; it must remain useful offline and must not install, update, enable, or disable add-ons automatically.

## Release Rules

- Never promote a development build automatically. Record the owner's approval and manual test status for the exact package being released.
- Verify package identity, version, Blender compatibility, ZIP structure, dependencies, and SHA-256 against the source repository before a release.
- Use versioned GitHub Release assets. Publish the asset before updating the stable manifest. Keep prior versioned assets available for rollback.
- Never replace the contents of an existing versioned release. Do not invent metadata, compatibility claims, source revisions, dates, or URLs; leave unknown values unresolved.
- Distinguish owner-reported Blender testing from validation performed during repository work.
- Keep add-on source code in its authoritative repository. Do not modify independent add-on repositories unless the user explicitly asks.

## Scope and Safety

- Do not include workstation reports, local paths, raw Blender preferences or startup files, credentials, proprietary scenes/assets, or paid extension binaries in tracked distribution files.
- MaxToBlender is a separate Windows desktop conversion tool, not a Blender add-on. Do not list it as an installable add-on or modify its repository without explicit direction.
- Treat Blender configuration, templates, assets, MCP, V-Ray, and workstation deployment as future or separate work unless the user reopens that scope.
- Preserve user changes. Check Git status before editing. Keep changes focused and use the existing package conventions where they fit.
- Do not install or modify production Blender setups. Do not commit, push, publish releases, or change Git configuration without user authorization.
- Use readable PowerShell compatible with Windows PowerShell 5.1 where scripts are needed. Avoid unnecessary dependencies and automation.

## Completion

Report changed files, decisions, validation performed, unresolved release metadata, manual Blender testing requirements, and the next release milestone. Stop after completing the requested milestone.
