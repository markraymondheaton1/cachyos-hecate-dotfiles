#!/usr/bin/env bash

KEYBINDS_FILE="$HOME/.config/hypr/configs/keybinds.lua"

python3 - "$KEYBINDS_FILE" << 'PY' | rofi -dmenu -normal-window -i -p "   Hint! Keybinds" -theme-str 'window {width: 80%; height: 75%;} listview {lines: 22;}'
import re, sys, os

path = sys.argv[1]
if not os.path.exists(path):
    print("keybinds.lua not found")
    sys.exit(0)

category = "General"
with open(path, "r", encoding="utf-8") as f:
    for line in f:
        s = line.strip()
        if s.startswith("--/"):
            category = s.lstrip("-/ ").strip()
            continue
        if "--." in s or s.startswith("--"):
            continue
        if "hl.bind(" in s or "try_bind(" in s:
            m = re.search(r'(?:hl\.bind|try_bind)\(\s*([^,]+),', s)
            if not m:
                continue
            raw_keys = m.group(1)
            keys = re.sub(r'\bmainMod\b', '"SUPER"', raw_keys)
            keys = "".join(re.findall(r'["\']([^"\']*)["\']', keys)).strip()
            if not keys:
                continue
            desc_m = re.search(r'\)\s*--\s*(.+)$', s)
            desc = desc_m.group(1).strip() if desc_m else ""
            if not desc:
                fallback_m = re.search(r',\s*(.+)\)', s)
                desc = fallback_m.group(1).strip() if fallback_m else ""
            print(f"[{category}]  {keys:<24} →  {desc}")
PY
