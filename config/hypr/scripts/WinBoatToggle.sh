#!/usr/bin/env bash
if hyprctl clients -j | jq -e '.[] | select(.class | test("winboat"; "i"))' >/dev/null; then
  hyprctl dispatch 'hl.dsp.focus({ workspace = "5" })'
else
  rm -f "$HOME/.config/winboat/Singleton"*
  uwsm app -- /opt/winboat/winboat &
  sleep 1
  hyprctl dispatch 'hl.dsp.focus({ workspace = "5" })'
fi
