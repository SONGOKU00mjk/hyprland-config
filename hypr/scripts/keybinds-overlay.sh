#!/usr/bin/env bash
# Show every Hyprland keybind in a searchable list — niri's Mod+Shift+Slash
# hotkey overlay. Bound to SUPER + SHIFT + SLASH.
set -euo pipefail

hyprctl binds -j | python3 -c '
import json, sys

MODS = [(64, "SUPER"), (4, "CTRL"), (8, "ALT"), (1, "SHIFT"), (2, "CAPS"),
        (16, "MOD2"), (32, "MOD3"), (128, "MOD5")]

rows = []
for b in json.load(sys.stdin):
    if b.get("mouse") and "mouse:" in b.get("key", ""):
        key = {"mouse:272": "LMB", "mouse:273": "RMB",
               "mouse:274": "MMB"}.get(b["key"], b["key"])
    else:
        key = b.get("key", "")
    key = key.replace("mouse_down", "wheel down").replace("mouse_up", "wheel up")
    key = key.replace("mouse_left", "wheel left").replace("mouse_right", "wheel right")
    key = {"PAGE_DOWN": "PgDn", "PAGE_UP": "PgUp", "PAGE": "Pg"}.get(key, key)

    mods = [name for bit, name in MODS if b.get("modmask", 0) & bit]
    combo = " + ".join(mods + [key]) if key else " + ".join(mods)
    sub = b.get("submap") or "~"
    if sub != "~":
        combo = sub + ": " + combo

    desc = b.get("description") or ""
    if desc.startswith(("HL.", "function", "table:")):
        desc = ""
    rows.append((sub, combo, desc))

rows.sort(key=lambda r: (r[0] != "~", r[0], r[1]))
seen = set()
for _, combo, desc in rows:
    line = f"{combo:<32} {desc}".rstrip()
    if line not in seen:
        seen.add(line)
        print(line)
' | foto --dmenu --prompt 'keybinds' --lines 20 >/dev/null
