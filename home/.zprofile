
# Auto-start Hyprland via UWSM on TTY1 login
if [ -z "$DISPLAY" ] && [ "${XDG_VTNR:-0}" -eq 1 ]; then
  if uwsm check may-start; then
    exec uwsm start hyprland-uwsm.desktop
  fi
fi
