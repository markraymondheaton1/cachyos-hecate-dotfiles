# CachyOS + Nurysso/Hecate Hyprland Dotfiles

Personal dotfiles and system configuration backups for **CachyOS** running **Nurysso/Hecate Hyprland (Lua)** on AMD Ryzen 9 7950X3D + NVIDIA RTX 5080.

## Tracked Configurations
- **Hyprland (Hecate Lua):** `~/.config/hypr` (`monitors.lua`, `keybinds.lua`, `ENVariables.lua`, `AutoStart.lua`, `WindowRules.lua`)
- **Terminal & Shell:** `~/.config/kitty`, `~/.config/fastfetch`, `~/.zshrc`, `~/.zprofile`
- **Local AI Stack:** `~/.config/opencode` (`opencode.json`), Ollama systemd GPU override, and model list (`ollama-models.txt`)
- **Display Manager:** `/etc/sddm.conf.d/autologin.conf`
- **Packages:** `installed-packages.txt` & `aur-packages.txt`

## Quick Usage
- **Backup & Push:** Run `backup-hecate` (or `~/cachyos-hecate-dotfiles/backup.sh`)
- **Restore on a Fresh Install:**
  ```bash
  git clone https://github.com ~/cachyos-hecate-dotfiles
  ~/cachyos-hecate-dotfiles/restore.sh
  ```
