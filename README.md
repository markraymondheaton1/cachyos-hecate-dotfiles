# CachyOS Hecate Dotfiles

Personal desktop and local AI configurations for CachyOS with Hyprland on an AMD Ryzen 9 7950X3D and NVIDIA RTX 5080.

## Tracked Files

- **Hyprland & Wayland:** `~/.config/hypr`, `~/.config/quickshell`, `~/.config/hecate`, `~/.config/uwsm`
- **Terminal & Shell:** `~/.config/kitty`, `~/.config/fastfetch`, `~/.config/shell`, `~/.zprofile`, `~/.gitconfig`, `~/.Xresources`
- **Browser & Audio:** `~/.config/chrome-flags.conf` (VA-API/Wayland), `~/.local/state/wireplumber/default-nodes`
- **Local AI:** `~/.config/opencode`, Ollama GPU systemd override, `ollama-models.txt`
- **Packages:** `installed-packages.txt` and `aur-packages.txt`
- **Display Manager:** Excluded from backups and restores so existing login managers remain untouched.

## Usage

- **Backup & Push:** Run `backup-hecate` (executes `~/Projects/cachyos-hecate-dotfiles/backup.sh`)
- **Restore:**
  ```zsh
  gh repo clone markraymondheaton1/cachyos-hecate-dotfiles ~/Projects/cachyos-hecate-dotfiles
  ~/Projects/cachyos-hecate-dotfiles/restore.sh
  ```
