# RenderView PRO 0.0.88 release - December 30, 2026

Owner reviewed exact ZIP 0.0.88 and authorized #STABLE/#RELEASE. Owning source main
and v0.0.88 payload are 31497c1fc219aefb575882b4e22b36bc4555b73b; current engine scope is Cycles/EEVEE.
Both source and central assets were published and publicly downloaded/hash checked
before catalog update. SHA-256: 938ae29bf41e153f2026dbcb73784c580037c4fac20de15ae5b5f93fba192c80.
See ../renderview_pro_0.0.88_release.md for actual URLs/timestamps, owner-reported
review, automated checks and known native-Cancel/platform/advanced-workflow limits.
Do not claim physical Cancel passed. The approved package was not rebuilt.

Only RenderView's catalog record and its release documentation changed. Other
five tool entries, all prior assets and production profiles are untouched. The
staged ZIP stays ignored under addons; immutable release assets provide handoff.
Registry/catalog/package validators and final push/fetch/public-catalog verification
must pass before reporting overall RELEASED. Older snapshots below are historical.

# RenderView PRO 0.0.82 release - 2026-12-29

Owner authorized both owning and central releases and confirmed manual testing
of the exact ZIP. Both assets are published and publicly downloaded SHA-verified:
d7748570f4bbea8557a48821ebdcc392b14f0bd9a21ae9c7026ea4fa2b18ee12. Source main/tag payload is 5b086f68e2977b0549a72044a1eed0fca6b31347; no version bump or rebuild.
Catalog updated only after public verification. Other tool entries/assets are
unchanged. See ../renderview_pro_0.0.82_release.md for URLs, approval, tests and
known limitations. M6 formats remain planned, not shipped. User test scenes were
excluded from source commits. Production installations were untouched.

Registry, manifest and package validators passed. Final main fetch/SHA and
public-catalog verification follow this publication commit. Prior stable checkpoints
below are historical, not a current release blocker.

# Stable consolidation checkpoint

All targeted previously blocked combined checks passed after Material Browser repair at 0d48167. Toolbar main is pushed/fetched/verified at d0d99c4fdcdfc7e2f8cf3bf7fad5767ad4ff9a6a; RenderView main at c62e9f47bcc4f7529ca423c5801041f027e65386. Coordinator main integration is recorded by this commit and must be fetched/SHA-verified before final STABLE reporting. Existing branches are retained. No directories or software releases were deleted/created, and Material Browser remains published at 0.1.8. See consolidation.md for evidence; earlier pending/blocked statuses below are historical.

# Consolidation stable integration - validation cleared

Material Browser main is repaired and synchronized at 0d48167443ebedef46e374b8df0fdc7a25389235. Its package source and approved 0.1.8 ZIP are unchanged. The owner explicitly requested no 0.1.9 release.

Reused the existing consolidation branches and prior passing pure/runtime/GUI evidence. Only previously blocked packaging, combined registration/routing, three-tool GUI, scene-reload popups and companion Space-key focus checks were rerun; all passed on isolated Windows Blender 5.2.5 LTS (5f2fd03c4701). The scene-popup test now separately checks RenderView's required-provider message and the bundled legacy saved-layout operator, correcting an obsolete retired-provider fallback expectation without changing production code.

Registry/catalog validation passed; package hashes reproduce the approved Material Browser 0.1.8 and Renamer 0.1.18 ZIPs. Integrate only the completed consolidation into main in Studio Setup, Toolbar and RenderView PRO, then fetch/verify every stable SHA. No directory deletion, version increment, tag or software release is part of this integration. Prior blocked/LOCAL snapshots below are historical; preserved ignored artifacts remain local-only.

# Suite coordination handoff

## Stable attempt - consolidation

The owner requested #STABLE. Required combined Material Browser workflows remain
blocked by pre-existing committed conflict markers in the owning source. Preserve
consolidation on `consolidation/primary-checkouts` in Studio Setup, Toolbar, and
RenderView PRO; do not integrate into main until the source repair and combined
workflow checks pass. Pure suites (44 Toolbar, six RenderView), registry/catalog,
and previously recorded isolated runtime/GUI checks passed. No new versions,
tags, releases, or directory deletions are authorized by this stable attempt.
Fetch and compare each development branch SHA after push before reporting SAVED.
Primary Material/Renamer artifact copies remain ignored and local, not remotely
backed up by the source commits. Overall completion remains BLOCKED for STABLE.

## Primary checkout consolidation - local development

Use only registry `tools` primary checkouts for active suite commands. All four
nested checkout path entries have been removed. `retired_tools` preserves Render
Controls ownership and historical procedures without authorizing active operations.
Toolbar resolves primary source paths through BLENDER_TOOLS_DEV_ROOT or a relative
parent/grandparent layout. Existing nested directories remain untouched pending
separate deletion approval. Older audit snapshots below describe the prior layout.
See consolidation.md for artifact preservation, migrated coverage, and blockers.

## RenderView PRO release - 2026-12-22

Owner issued #RELEASE RenderView PRO 0.0.73. The coordinator, owning and nested
source repositories, and Toolbar integration checkout passed fetch/clean/SHA
checks. Approved ZIP matched all 36 files at source revision
`6c312a2bf2438241a57d68ad9b6a1749cee02634`. New versioned release asset was
published and publicly downloaded SHA-256 verified before updating the catalog.
Version 0.0.71 remains available. No other packages or source repositories changed.
See `../renderview_pro_0.0.73_release.md`; older pending-release notes below are
historical. Commit/push must be fetched and SHA-verified before reporting RELEASED.

## Coordinator stabilization - 2026-12-22

Owner issued #STABLE for the completed registry/protocol setup. Intended changes
are limited to BlenderStudioSetup main; all source repositories are audit-only
dependencies for this milestone. Registry and manifest validation, all six staged
package checks, and whitespace checks passed. No package/catalog changes, version
increments, release tags or releases are part of this stabilization. No Blender
runtime checks are claimed for these documentation/registry changes.

Fetch verified no divergence or unmerged branch work. Spline and nested Renamer
and RenderView checkouts remain behind their remotes as detailed in suite-audit.md;
their source branches were deliberately excluded from this setup integration.
RenderView 0.0.73 publication remains separate #RELEASE work. These exclusions
prevent any claim that the whole suite was synchronized by this coordinator task.
After commit/push, fetch and verify coordinator HEAD equals origin/main before
reporting this coordinator milestone STABLE. The audit is a historical snapshot,
not an assertion that future checkouts are synchronized.

Global Codex Repository Protocol v1.0 applies. `tool-registry.json` is the single
tool inventory; `manifest.json` remains the published package catalog. Existing
PROJECT_STATUS.md, CHANGELOG.md, RELEASE_POLICY.md and docs/release_procedure.md
remain authoritative records; do not duplicate them into new status/decision files.

## Scope and commands

Resolve tools through repository URL, not folder name. Audit every discovered
checkout explicitly selected by the active registry. Until deleted, audit retained
Toolbar projects/ clones only when asked about preservation/removal; never use
them as active build or synchronization targets. Retired owners are historical
inventory, not automatic suite-command targets. Parent commits
do not save nested repositories. Inspect source AGENTS.md and available
docs/agents/repository-handoff.md, project-status.md and decisions.md in each.

| Command | Authorized action and boundary |
| --- | --- |
| #AUDIT | Fetch references and inspect roots/remotes, branches/upstreams, stable policy, dirty/untracked/ignored artifacts, ahead/behind/divergence, local-only commits, unmerged local/remote branches, PRs when accessible, stashes, worktrees, dependency/catalog mismatches. No source edits, merge, commit or push. |
| #SYNC | Audit, then fast-forward-only relevant branches with no overwrite; read new handoffs and verify dependency versions. Never automatically stash, reset, discard or merge divergence. No push. |
| #SAVE | Audit; identify intended work per repo, update concise handoff, commit independently and push corresponding development branches, fetch and compare SHAs. Includes unfinished work; never label it stable or integrate into stable implicitly. If development target is ambiguous, clarify. |
| #MERGE | Identify explicit source/target, fetch, review unmerged commits/conflicts, follow source branch protections/PR requirements, validate integration, push authorized target and fetch/verify. Clarify ambiguous intent; no blanket merging. |
| #STABLE | Audit; identify completed versus experimental/excluded work, validate per repo, integrate only approved completed work into documented stable branches, verify dependencies, push and fetch/compare each stable SHA. No automatic version bumps, release tags, or releases. |
| #RELEASE | Complete #STABLE for selected required repositories, then apply eligibility gate below and existing release procedure. Publish only approved eligible tools, independently verify assets, then update catalog and push/fetch/verify coordinator. |

Generic references to keywords are not commands. Suite coordination does not
authorize modifying every tool during a Studio-only setup task. Absent checkout,
unavailable remote/PR access or unavailable Blender tests must be reported, never
silently treated as passing. Preserve branch protections and required reviews.

## Release eligibility gate

1. Select tool scope; explicitly exclude legacy Render Controls by default.
2. Read the owning repository's stable approval, changelog, version source,
   build procedure and exact tested ZIP hash. Branch freshness, a newer version,
   or documentation-only commits do not establish approved unreleased changes.
3. Compare owner-approved stable version/revision/hash with central manifest,
   published release records, actual GitHub releases/tags/assets, and additional
   destinations (Spline's existing Extensions listing). Existing version + same
   hash is a no-op, not a new release. Same version + different hash is BLOCKED;
   never overwrite/reuse published versions. Resolve prerelease/draft/partial
   upload states before retrying. Never invent URLs, dates or approvals.
4. If no eligible stable changes exist, report no release needed. Do not bump a
   version or rebuild just to make the suite uniform. If source stable is approved
   but absent centrally, it is a candidate, not permission during setup/audit.
5. Verify each candidate independently: source revision and package payload,
   identity/version, compatibility, structure, dependencies, SHA-256, owner exact
   ZIP acceptance, source runtime/GUI evidence and limitations. Record tests
   performed here separately from owner/source reports. Don't install production
   Blender or infer testing from minimum-version metadata.
6. Follow docs/release_procedure.md. Publish exact versioned asset first, retain
   rollback assets, publicly download and verify hash. Only then update that
   tool's manifest entry and release record. Leave other entries unchanged.
7. Validate integrated catalog/packages, commit intended coordinator changes when
   authorized, push, fetch, compare branch SHAs and verify public catalog. A failed
   tool blocks that tool; report partial suite results rather than claiming all
   released. Independent verified releases need not be overwritten or rolled back.

## Cross-machine and completion report

Never assume ignored ZIPs, absolute paths or chat history exist elsewhere. Use
approved distribution assets and verified source commits, not generated source
archives as installable add-ons. Stable branch fields were checked against current
promotion history; confirm policy before merges, not merely origin/HEAD.

For each affected checkout report:

```text
Repository:
Remote:
Current branch:
Stable branch:
Working tree:
Ahead/behind:
Unmerged work:
Local commit SHA:
Remote commit SHA:
Remote verification:
Tests/validation:
Release version (if applicable):
Remaining work:
Completion status:
```

LOCAL means uncommitted/unpublished local work; SAVED means intended development
committed, pushed and fetched/verified; STABLE adds validated stable integration;
RELEASED adds verified versioned publication. BLOCKED identifies failed required
sync, tests, dependencies, integration or release checks. See the current audit
in `suite-audit.md`; do not mistake that snapshot for future synchronization.
