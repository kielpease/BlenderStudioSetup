# BlenderStudioSetup

Centralized Blender configuration for the three-person BAS graphics production team. The target is a move from 3ds Max and V-Ray to Blender, Cycles and Eevee by March 2027. Windows workstations use official Blender builds, an Industry Compatible keymap with team modifications, and custom themes and workspaces. V-Ray for Blender is optional during the transition.

## Phase 1 workstation inventory

From the repository root, run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Inventory.ps1
```

The script writes JSON and Markdown to `inventory/`, which Git ignores. Keep both files local. Pass `-BlenderExecutable` with one or more paths for portable or nonstandard installations. The script discovers running processes, standard install directories, PATH and Windows App Paths. Detected profile directories can belong to earlier releases. Offline TOML inspection requires Python 3.11 or newer and uses Blender's bundled interpreter when available.

For live preference details, run the following in the Blender Python Console, replacing the example path with this checkout's absolute path. It reads preferences from the open session and writes a local snapshot alongside the reports. Rerun the PowerShell inventory to include that snapshot. The snapshot reflects the session at capture time and may include unsaved preference changes.

```python
import runpy; runpy.run_path(r"C:\path\to\BlenderStudioSetup\scripts\InventoryBlender.py", run_name="blender_live_inventory")
```

Offline inspection reads installed manifests and literal add-on metadata without importing packages. The background probe uses factory startup and disables automatic script execution. Recent Blender versions are run in offline mode. The probe lists workspace names from saved startup files without opening them as active scenes. The Codex probe reports server names, transport and sanitized HTTP endpoint origins. Discovery covers the current Windows account and the current checkout. Other workstations require their own run.

## Roadmap

1. **Inventory and review.** Confirm versions, profile contents, required add-ons, keymap and theme, asset paths, rendering defaults and MCP settings with the team.
2. **Define the approved baseline.** Agree on the Blender version, source and pin for each component, licenses, shared assets, workstation overrides, stable and development selections, and validation and rollback criteria.
3. **Build and pilot deployment after approval.** Support fresh and existing installs, selective components, updates, backups, validation and rollback. Test repeat runs and pilot on a clean profile before rolling out to all three workstations.

## Phase 2 baseline review

The [draft component manifest](config/baseline.json) targets Blender **5.2.5 LTS**. Windows x64 MSI is the proposed fresh-install package. Keep an existing verified 5.2.5 installation and apply the selected components during the future pilot. Add-on versions are the versions observed on the inventory workstation. A source repository identifies provenance. An installable artifact still requires an exact release asset or immutable source revision and a recorded SHA-256. Null values indicate unresolved fields.

- **Stable** includes the MAX importer and Blender MCP by default, including the Blender extension, Blender Agent, and Codex MCP configuration. **Development** includes the same defaults plus the other inventoried add-ons for testing. Both channels pin the same Blender version initially. V-Ray remains a manual, vendor-managed option in both.
- **MAX importer retirement.** Keep it in the initial rollout. Once the team has converted all legacy 3ds Max files and starts all new projects in Blender, remove it from the deployment defaults in a later baseline revision.
- **Package provenance.** The Blender 5.2.5 Windows x64 MSI is pinned to the SHA-256 from Blender's official checksum file. The MAX importer, Curve Tools and Extra Curve Objects pins come from the cached Blender Extensions catalog. The BlenderToolbar ZIP hash matches the release checksum in the pinned local Git checkout. Verify each downloaded artifact against its pin on the pilot workstation.
- **BlenderSpline package.** Two builds from separate extractions of the pinned source produced the same ZIP using Blender 5.2.5's bundled extension builder. Both passed extension validation. The filename and SHA-256 are in the manifest.
- **Blender MCP packages.** The extension ZIP passed Blender validation and its files match the installed copy. The three Python wheels were built offline from the local snapshot used for the original installation, and their Python files match the installed copies. The manifest records the four hashes. The packages are in the ignored `.local/packages/` directory.
- **Blender MCP dependencies.** The [Windows x64 Python 3.13 lock](config/mcp-requirements-windows-py313.txt) pins all 44 Python wheels by version and SHA-256. A clean local virtual environment installed the lock offline with hash checking from `.local/mcp-wheelhouse/` and `.local/packages/`. Pip found no broken dependencies, and all three Blender MCP packages imported successfully. The upstream commit and live Codex-to-Blender smoke test on a pilot workstation are still pending.
- **Team packages.** Sign in to GitHub with repository access to download the five BlenderSpline and MCP packages. Compare each downloaded file to the SHA-256 in the manifest. The other Python wheels come from PyPI. [Pilot release](https://github.com/kielpease/BlenderStudioSetup/releases/tag/pilot-v0.1.0)
- **Settings precedence** runs from the component baseline through channel selection to local overrides for paths and optional components. Store local values under the ignored `.local/` directory. Preserve approved version and checksum pins across local overrides. Resolve dependencies before application and report conflicts in the plan.
- **Review before a pilot.** Confirm the default channel selections, choose the shared asset library location, collect approved keymap and theme exports, prepare a clean startup template and define Cycles and Eevee rendering presets. Record missing artifact pins and checksums. Keep production scenes, assets, reports and licensed packages out of Git.
- **Pilot acceptance.** Test a fresh Windows profile and an existing 5.2.5 profile. Verify component versions and enablement, keymap and theme, startup workspaces, asset access, and a small Cycles and Eevee render. When MCP is selected, verify both loopback listeners and a read-only Blender call through Codex. Confirm a second run plans zero changes. Back up affected files before applying, then test rollback restores the saved files and preserves unrelated Codex entries.

## Component sources

- [BlenderSpline](https://github.com/kielpease/BlenderSpline)
- [BlenderToolbar](https://github.com/kielpease/BlenderToolbar)
- [Blender Agent](https://github.com/hotspoons/blender-agent)
- [Blender command-line documentation](https://docs.blender.org/manual/en/5.2/advanced/command_line/arguments.html)
