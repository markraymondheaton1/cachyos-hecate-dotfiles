#!/usr/bin/env bash
if hyprctl clients -j | jq -e '.[] | select(.class | test("winboat"; "i"))' >/dev/null; then
  hyprctl dispatch 'hl.dsp.focus({ workspace = "5" })'
else
  uwsm app -- /opt/winboat/winboat &
fi
