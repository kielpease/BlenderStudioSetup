# BlenderStudioSetup

BAS is preparing three Windows graphics workstations to move from 3ds Max and V-Ray to Blender, Cycles and Eevee by March 2027. Use official Blender distributions. V-Ray for Blender is an optional transition component. Ollama and local LLMs are outside project scope.

## Architecture

- Phase 1 uses PowerShell for workstation discovery and Blender Python for inspection. Write inventory reports only to the ignored `inventory/` directory.
- After inventory review, design a versioned component manifest that pins Blender and add-on versions, distribution sources and checksums where available. Define stable and development selections and a precedence order for workstation overrides.
- Keep discovery, planning, application, validation, backup and rollback independent. Treat Blender configuration, add-ons, templates, assets and MCP as selectable components. Keep shared asset content on the approved storage location.
- Support fresh and existing installations. Resolve per-machine paths at runtime and merge only the intended Codex MCP server entry. Target the approved local HTTP endpoint at `http://127.0.0.1:10101`.

## Development and security

- Phase 1 is read-only outside the repository's local report directory. Do not install, update or remove software or save Blender preferences or scenes. Wait for inventory review before implementing deployment.
- Use readable PowerShell compatible with Windows PowerShell 5.1 and Blender's bundled Python where practical. Record unavailable observations explicitly. Verify changes through normal entry points.
- Future deployment operations must be repeatable. Validate checksums before applying changes, back up items before replacing them, preserve user overrides and test rollback on a clean profile before production use.
- Use narrowly selected fields when inspecting settings. Never export credentials, authentication headers, environment variable values or raw Codex configuration. Keep local paths, company data, workstation reports, proprietary assets and paid extensions out of Git.
- Obtain user approval before committing or pushing.
