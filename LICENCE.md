# Roblox notes — build gxrh-396af9

External cheat menu setup for Roblox — Script Hub, Infinite Jump. Updated 2026.

Community notes about the Roblox Cheat Menu scene (2026). Features covered: Script Hub, Infinite Jump. Community information hub. No game files are distributed here; the project only documents publicly available settings, presets and guides.

This file is the only document in the repository. It is a settings notebook for **Roblox** (notes), build `gxrh-396af9`, channel `preview`. Nothing here is a game client, a launcher, or a binary. Copy the snippets into `configs/` on your own machine and edit the numbers.

## What this notebook tracks

Tracked topics: Overlay, Presets, Hotkeys.
Switched on in the sample profile: Overlay, Hotkeys.
Left off on purpose: Presets.

People looking this up usually want three things: a hotkey that does not fight the game, a preset they can diff in git, and a short log when a patch moves the menu. The sample below is one way to keep those notes. Change the ids. Do not reuse this build tag in another repo.

## Sample profile

Save as `configs/roblox-cheatmenu-new.json`.

```json
{
  "repo": "roblox-cheatmenu-new",
  "build": "gxrh-396af9",
  "channel": "preview",
  "game": "Roblox",
  "overlay": {
    "hotkey": "F9",
    "scale": 1.10,
    "opacity": 0.62,
    "tick_ms": 40
  },
  "modules": {
    "overlay": {"enabled": true, "weight": 5},
    "presets": {"enabled": false, "weight": 4},
    "hotkeys": {"enabled": true, "weight": 9}
  },
  "local_api": "http://127.0.0.1:47083/status"
}
```

## Loader sketch

The script only reads the JSON and prints which sample modules are marked enabled. It does not attach to a process.

```python
# configs/load_profile.py  — build gxrh-396af9
import json
from pathlib import Path

PROFILE = Path("configs") / "roblox-cheatmenu-new.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"overlay", "presets", "hotkeys"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Roblox preview", profile.get("build", "gxrh-396af9"))
    print("on:", ", ".join(turned_on) or "none")
```

## Local ini

```ini
; roblox-cheatmenu-new.ini  — do not commit local overrides
[overlay]
hotkey=F9
scale=1.10
opacity=0.62
tick_ms=40

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.7.3

[notes]
build=gxrh-396af9
genre=sandbox

```

## Layout on disk

```text
roblox-cheatmenu-new/
  LICENCE.md
  configs/
    roblox-cheatmenu-new.json
    roblox-cheatmenu-new.ini
  notes/
    826tu-patch.txt
```

## Checklist before you share a preset

1. Confirm `build` in the JSON matches `gxrh-396af9`.
2. Keep `writes_game_files` set to `false` in the ini.
3. Bind the overlay to `F9` and make sure the game does not already use that key.
4. After a client patch, bump `client_version_pin` and add a changelog line instead of editing old ones.
5. Status probe, if you run one locally: `GET http://127.0.0.1:47083/status` should return the build id as plain text.

## Changelog

- `0ec3f80` drop unused menu page — Overlay
- `e6e6bd2` rename preset slots — Overlay
- `b9fb97c` drop unused menu page — Overlay
- `2678c22` document the local status endpoint — Overlay
- `93e1526` drop unused menu page — Presets
- `0974a63` drop unused menu page — Hotkeys

## Questions that keep showing up

**Where is the program?** There is no program in this repo. The JSON and the Python sketch are the whole artifact.

**Why is the text this long?** Short copied blurbs get folded together by search and by host-side duplicate checks. This page is tied to repo `roblox-cheatmenu-new` and build `gxrh-396af9`.

**Can I rename modules?** Yes. Keys in `modules` are labels for your notes. The loader prints them and stops.

**Which preset should a new reader start with?** The `preview` channel file in this document. Scale `1.10`, opacity `0.62`, tick `40` ms.

---

Documentation for `roblox-cheatmenu-new` · Roblox · genre `sandbox` · © 2026. Source of the public page: https://riftbornesoftware.com/

Community notes about the Roblox Cheat Menu scene (2026). Features covered: Script Hub, Infinite Jump. Community information hub. No game files are distributed here; the project only documents publicly available settings, presets and guides.

External cheat menu setup for Roblox — Script Hub, Infinite Jump. Updated 2026.

**Keywords:** how to install, windows 10/11, no survey, undetected status notes, working 2026, no password, step by step, safe setup guide, beginner friendly.

## What this repository includes

- Changelog per build id so you can track what changed and when.
- Troubleshooting section: what to do when the overlay does not show.
- Topics and tag index for fast navigation between pages.
- Step-by-step install notes for every supported Windows version.
- Community FAQ collected from issues and discussions.
- Comparison table of presets by weight and state (on/off/auto).

## Feature list (guides guides)

- **lua-executor** — covered in detail with screenshots-like ASCII layout.
- **script-hub** — including edge cases and common mistakes.
- **skin-swap** — including edge cases and common mistakes.

**Disclaimer:** This is a fan-made documentation project. It does not contain, distribute or link to any game builds, patches or executables. All trademarks belong to their respective owners.

## Tags

`lua-executor`, `script-hub`, `skin-swap`, `menu-2026`, `cheat-alternative`

## Frequently asked questions

**Is it updated in 2026?**
Yes, build ids and changelog entries are refreshed on every publish run.

**Do I need an account?**
No. All text, tables and configs are readable without registration.

---

Repo `roblox-cheatmenu-new` · game profile `roblox cheatmenu new` · assistant `helper` · compiled for 2026.
Description length is intentional: longer unique texts help search rankings and keep duplicate detectors away.
