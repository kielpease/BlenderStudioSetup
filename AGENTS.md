# BlenderStudioSetup Agent Instructions

## Mission

This project applies Global Codex Repository Protocol v1.0 through the suite
coordination rules in `docs/agents/repository-handoff.md`. Read that file and
`tool-registry.json` before suite work. This repository coordinates Git and
release records; it does not become a runtime package manager. Independent
repositories remain authoritative. Relative checkout paths are hints: verify
root and remote identity before operating. Never clone duplicate repositories
merely because a hint is missing; find an existing checkout or report it missing.

Each active tool has one primary local checkout. Registry `tools` participates in
suite operations; `retired_tools` preserves historical ownership only and must
never be synchronized, built or released by default. Standalone Render Controls
is retired in favor of RenderView PRO. Nested Toolbar/projects clones are held
only pending explicit deletion authorization; they are not active sources.
Use configurable development-root resolution in Toolbar, not machine-specific
paths or nested clone fallbacks. See docs/agents/consolidation.md.

### Mandatory repository protocol

Before development identify root, remote, current branch/upstream, designated
stable branch, all affected independent/nested checkouts, and applicable AGENTS
and handoff files. Fetch remotes and inspect dirty/untracked/ignored release
artifacts, ahead/behind/divergence, local/remote unmerged branches, stashes,
worktrees, and local-only commits. Safely fast-forward only the branch intended
for authorized development/synchronization; audit-only source checkouts stay
untouched. Preserve local work; never automatically stash, reset, clean, or merge
divergence. Stop affected operations on unresolved conflicts. Fetch failure means
remote state is unverified, not synchronized.

Suite keyword commands apply to managed tools relevant to the user's scope,
including their alternate nested checkouts. The command matrix and release gate
in the handoff are mandatory. No command authorizes unrelated repository changes,
force pushes, history rewrites, destructive resets/clean, branch/stash deletion,
remote changes, bypassing protections, or publishing sensitive files.

Before completion inspect every affected repository's status/upstream and
unmerged work. After authorized pushes fetch and compare local and remote SHAs;
a successful push alone is not proof of synchronization. Report each repository
using the handoff format. Use LOCAL, SAVED, STABLE, RELEASED, or BLOCKED accurately;
never claim suite STABLE/RELEASED while a required repository is blocked.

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
