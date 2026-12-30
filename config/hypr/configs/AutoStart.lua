---  _   _ _____ ____    _  _____ _____
--- | | | | ____/ ___|  / \|_   _| ____|     /\_/\
--- | |_| |  _|| |     / _ \ | | |  _|      ( o.o )
--- |  _  | |__| |___ / ___ \| | | |___      > ^ <
--- |_| |_|_____\____/_/   \_\_| |_____|
---
--- 🚀 Auto Start CONFIGURATION (UWSM-managed)
--- -----------------------------------------

hl.on("hyprland.start", function()
	local HOME = os.getenv("HOME")
	local localBin = HOME .. "/.local/bin"

	-- Wallpaper and QuickShell reveal
	hl.exec_cmd("uwsm app -- " .. HOME .. "/.config/hecate/scripts/start-desktop.sh")
	hl.exec_cmd("uwsm app -- batsignal")

	-- Startup applets
	hl.exec_cmd("uwsm app -- nm-applet --indicator")
	hl.exec_cmd("uwsm app -- blueman-applet")
	hl.exec_cmd("uwsm app -- arch-update --tray")

	-- Hecate startup (delayed)
	hl.exec_cmd("uwsm app -- bash -c 'sleep 2 && " .. localBin .. "/hecate startup 2>&1 | tee /tmp/hecate-startup.log'")

	-- Clipboard manager (cliphist)
	hl.exec_cmd("uwsm app -- wl-paste --type text --watch cliphist store")
	hl.exec_cmd("uwsm app -- wl-paste --type image --watch cliphist store")

	-- Lock + idle management
	hl.exec_cmd("uwsm app -- hypridle")

	-- KDE Connect (Samsung Galaxy integration)
	hl.exec_cmd("uwsm app -- /usr/bin/kdeconnectd")
	hl.exec_cmd("uwsm app -- kdeconnect-indicator")

	-- Set DP-3 as primary display for XWayland games/apps
	hl.exec_cmd("xrandr --output DP-1 --primary")

	-- WinBoat (TRYX Panorama 360 Kanali background VM)
	hl.exec_cmd("uwsm app -- /opt/winboat/winboat")

	-- Polkit auth agent
	hl.exec_cmd("uwsm app -- /usr/lib/polkit-kde-authentication-agent-1")
	hl.exec_cmd("uwsm app -- /usr/bin/gnome-keyring-daemon --start --components=pkcs11,secrets,ssh")

        -- Allow root GUI apps (GParted) on Wayland
	hl.exec_cmd("xhost +si:localuser:root")
end)
