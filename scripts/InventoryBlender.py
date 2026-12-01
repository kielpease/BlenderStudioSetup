"""Read-only Blender metadata probes and offline configuration inspection."""

import ast
from datetime import datetime
import hashlib
import importlib.metadata
import json
from pathlib import Path
import re
import sys
from urllib.parse import urlsplit


def public_source(value):
    try:
        url = urlsplit(value)
        if (url.scheme == "https" and url.netloc.lower() == "github.com"
                and not url.query and not url.fragment
                and re.fullmatch(r"/[\w.-]+/[\w.-]+/?", url.path)):
            return "https://github.com" + url.path.rstrip("/")
    except (TypeError, ValueError):
        pass
    return None


def live_snapshot():
    import bpy

    prefs = bpy.context.preferences
    keys = bpy.context.window_manager.keyconfigs
    mcp_addons = [
        {"module": addon.module, "host": getattr(addon.preferences, "host", None),
         "port": getattr(addon.preferences, "port", None)}
        for addon in prefs.addons if addon.module.rsplit(".", 1)[-1] == "mcp"
    ]
    return {
        "captured_at": datetime.now().astimezone().isoformat(),
        "version": bpy.app.version_string,
        "executable": bpy.app.binary_path,
        "config": bpy.utils.user_resource("CONFIG"),
        "scripts": bpy.utils.script_paths(),
        "extensions": bpy.utils.user_resource("EXTENSIONS"),
        "enabled_addons": sorted(prefs.addons.keys()),
        "blender_mcp_addons": mcp_addons,
        "extension_repositories": [
            {"module": repo.module, "directory": repo.directory, "enabled": repo.enabled}
            for repo in getattr(getattr(prefs, "extensions", None), "repos", ())
        ],
        "keymap": {
            "active": keys.active.name if keys.active else None,
            "modified_maps": [
                {"name": keymap.name, "changed_items": sum(
                    item.is_user_modified or item.is_user_defined
                    for item in keymap.keymap_items)}
                for keymap in keys.user.keymaps if keymap.is_user_modified
            ] if keys.user else [],
        },
        "themes": [{"name": theme.name, "filepath": getattr(theme, "filepath", None),
                    "color_fingerprint": theme_fingerprint(theme)}
                   for theme in prefs.themes],
        "asset_libraries": [{"name": item.name, "path": item.path,
                             "import_method": getattr(item, "import_method", None)}
                            for item in prefs.filepaths.asset_libraries],
        "preferences": {
            "input": {key: getattr(prefs.inputs, key, None) for key in (
                "select_mouse", "use_emulate_numpad", "use_mouse_emulate_3_button")},
            "view": {key: getattr(prefs.view, key, None) for key in (
                "ui_scale", "language", "show_splash")},
            "files": {key: getattr(prefs.filepaths, key, None) for key in (
                "save_version", "use_auto_save_temporary_files", "auto_save_time")},
            "system": {key: getattr(prefs.system, key, None) for key in (
                "compute_device_type", "gpu_backend", "use_online_access")},
        },
    }


def theme_fingerprint(theme):
    def colors(value, depth):
        result = {}
        for field in value.bl_rna.properties:
            key = field.identifier
            if field.type == "FLOAT" and field.subtype in {"COLOR", "COLOR_GAMMA"}:
                result[key] = list(getattr(value, key))
            elif depth and field.type == "POINTER" and key != "rna_type":
                child = getattr(value, key)
                if child is not None and hasattr(child, "bl_rna"):
                    result[key] = colors(child, depth - 1)
        return result

    encoded = json.dumps(colors(theme, 3), sort_keys=True).encode()
    return hashlib.sha256(encoded).hexdigest()


def installed_addon(path):
    version = source = None
    try:
        for node in ast.parse(path.read_text(encoding="utf-8-sig")).body:
            if isinstance(node, ast.Assign) and any(
                isinstance(target, ast.Name) and target.id == "bl_info"
                for target in node.targets
            ):
                metadata = ast.literal_eval(node.value)
                version = metadata.get("version")
                source = next((repo for key in ("doc_url", "wiki_url", "tracker_url")
                               if (repo := public_source(metadata.get(key, "")))), None)
                break
    except (OSError, SyntaxError, ValueError, TypeError, AttributeError):
        pass
    module = path.parent.name if path.name == "__init__.py" else path.stem
    known = {
        "blenderspline": "https://github.com/kielpease/BlenderSpline",
        "blendertoolbar": "https://github.com/kielpease/BlenderToolbar",
    }
    if isinstance(version, (list, tuple)) and all(isinstance(part, int) for part in version):
        version = ".".join(map(str, version))
    return {"module": module, "path": str(path),
            "version": version if isinstance(version, str) else None,
            "source": source or known.get(module.lower().replace("_", "").replace("-", ""))}


def inspect_profile(profile, live, errors):
    import tomllib

    root = Path(profile["root"])
    scripts = {root / "scripts", *(Path(path) for path in profile["script_paths"])}
    script_paths = sorted(scripts, key=str)
    repos = {path.name: [path] for directory in profile["extension_paths"]
             for path in Path(directory).glob("*") if path.is_dir() and not path.name.startswith(".")}
    if live:
        for repo in live["extension_repositories"]:
            if repo["directory"]:
                repos.setdefault(repo["module"], []).append(Path(repo["directory"]))
    enabled = set(live["enabled_addons"]) if live else None
    addons = {}
    for folder in script_paths:
        for path in sorted(list((folder / "addons").glob("*.py"))
                           + list((folder / "addons").glob("*/__init__.py"))):
            addon = installed_addon(path)
            addon["enabled"] = addon["module"] in enabled if enabled is not None else None
            addons[str(path)] = addon
    extensions = []
    for repo, directories in sorted(repos.items()):
        for directory in dict.fromkeys(directories):
            for path in sorted(directory.glob("*/blender_manifest.toml")):
                try:
                    with path.open("rb") as stream:
                        manifest = tomllib.load(stream)
                    package = manifest["id"]
                    kind = manifest.get("type")
                    extensions.append({
                        "id": package, "repository": repo, "path": str(path.parent),
                        "version": manifest.get("version"), "type": kind,
                        "source": public_source(manifest.get("website", "")),
                        "enabled": f"bl_ext.{repo}.{package}" in enabled
                        if enabled is not None and kind == "add-on" else None,
                    })
                except (OSError, ValueError, KeyError):
                    errors.append(f"Unreadable or invalid extension manifest: {path}")
    profile["extensions"] = extensions
    profile["traditional_addons"] = list(addons.values())
    patterns = {
        "keymaps": ("presets/keyconfig/*.py",),
        "themes": ("presets/interface_theme/*.xml",),
        "rendering": ("presets/render/**/*", "presets/cycles/**/*", "presets/eevee/**/*",
                      "presets/color_management/**/*"),
        "application_templates": ("startup/bl_app_templates_user/*/startup.blend",
                                  "startup/bl_app_templates_system/*/startup.blend"),
    }
    profile["presets_by_script_directory"] = [
        {"script_directory": str(folder), **{
            name: sorted({str(path.resolve()) for pattern in group
                          for path in folder.glob(pattern) if path.is_file()})
            for name, group in patterns.items()
        }} for folder in script_paths
    ]


def codex_settings(path):
    import tomllib

    result = {"path": str(path), "exists": path.is_file(), "servers": []}
    if not result["exists"]:
        return result
    try:
        with path.open("rb") as stream:
            config = tomllib.load(stream)
        for name, server in config.get("mcp_servers", {}).items():
            if not isinstance(server, dict):
                continue
            url = urlsplit(server.get("url", ""))
            origin = None
            if url.scheme in {"http", "https"} and url.hostname:
                host = f"[{url.hostname}]" if ":" in url.hostname else url.hostname
                origin = f"{url.scheme}://{host}" + (f":{url.port}" if url.port else "")
            result["servers"].append({
                "name": name,
                "transport": "HTTP" if "url" in server else "stdio" if "command" in server else None,
                "enabled": server.get("enabled", True) is True,
                "endpoint_origin": origin,
            })
    except (OSError, ValueError, TypeError, AttributeError):
        result["status"] = "Unreadable or invalid configuration"
    return result


def background_probe(startup):
    import bpy

    result = {
        "version": bpy.app.version_string,
        "blender_python": sys.version.split()[0],
        "python_packages": python_packages(),
        "factory_theme_fingerprints": [
            theme_fingerprint(theme) for theme in bpy.context.preferences.themes
        ],
    }
    if startup:
        try:
            with bpy.data.libraries.load(startup) as (available, _):
                result["startup_workspaces"] = sorted(available.workspaces)
        except (OSError, RuntimeError, AttributeError):
            result["startup_status"] = "Could not list workspaces"
    print("BLENDER_STUDIO_INVENTORY=" + json.dumps(result))


def python_packages():
    return {dist.metadata["Name"]: dist.version for dist in importlib.metadata.distributions()
            if dist.metadata["Name"]}


if __name__ == "blender_live_inventory":
    destination = Path(__file__).resolve().parents[1] / "inventory"
    destination.mkdir(exist_ok=True)
    if destination.is_symlink() or getattr(destination, "is_junction", lambda: False)():
        raise RuntimeError("Use a regular local inventory folder")
    snapshot = live_snapshot()
    stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    with (destination / f"blender-live-{stamp}.json").open("x", encoding="utf-8") as stream:
        json.dump(snapshot, stream, indent=2)
elif __name__ == "__main__":
    if "--" in sys.argv:
        arguments = sys.argv[sys.argv.index("--") + 1:]
        background_probe(arguments[0] if arguments else None)
    else:
        data = json.loads(sys.stdin.read())
        snapshot_path = Path(data.pop("snapshot_path"))
        live = None
        if snapshot_path.is_file():
            try:
                live = json.loads(snapshot_path.read_text(encoding="utf-8-sig"))
            except (OSError, ValueError):
                data["notes"].append("Could not read the local Blender session snapshot.")
        data["live_snapshot"] = live
        if live:
            factory = next((install["probe"]["factory_theme_fingerprints"]
                            for install in data["blender_installations"]
                            if Path(install["executable"]) == Path(live["executable"])
                            and install["probe"]), None)
            for theme in live["themes"]:
                theme["colors_differ_from_factory"] = (
                    theme.get("color_fingerprint") not in factory if factory is not None
                    and theme.get("color_fingerprint") else None
                )
        for profile in data["profiles"]:
            match = live and live["config"] and (
                Path(profile["config"]) == Path(live["config"]))
            profile["matches_live_snapshot"] = bool(match)
            inspect_profile(profile, live if match else None, data["notes"])
        data["codex_mcp"] = [codex_settings(Path(path)) for path in data["codex_config_paths"]]
        print(json.dumps(data))
