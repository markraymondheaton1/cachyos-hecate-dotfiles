#!/usr/bin/env zsh
set -e

REPO="$HOME/Projects/cachyos-hecate-dotfiles"
mkdir -p "$REPO/config" "$REPO/home" "$REPO/local-state/wireplumber" "$REPO/system/systemd/ollama.service.d"

# 1. Core Desktop & AI Configs (~/.config)
for dir in hypr kitty opencode fastfetch quickshell hecate uwsm shell; do
  if [ -d "$HOME/.config/$dir" ]; then
    rm -rf "$REPO/config/$dir"
    cp -r "$HOME/.config/$dir" "$REPO/config/$dir"
  fi
done
[ -f "$HOME/.config/chrome-flags.conf" ] && cp -f "$HOME/.config/chrome-flags.conf" "$REPO/config/chrome-flags.conf"

# 1b. WinBoat Config (excluding Electron cache)
mkdir -p "$REPO/winboat"
[ -f "$HOME/.config/winboat/config.json" ] && cp -f "$HOME/.config/winboat/config.json" "$REPO/winboat/config.json"
[ -f "$HOME/.winboat/docker-compose.yml" ] && cp -f "$HOME/.winboat/docker-compose.yml" "$REPO/winboat/docker-compose.yml"

# 2. Home Dotfiles & WirePlumber Default Audio Nodes
for file in .zprofile .gitconfig .Xresources; do
  [ -f "$HOME/$file" ] && cp -f "$HOME/$file" "$REPO/home/$file"
done
[ -f "$HOME/.local/state/wireplumber/default-nodes" ] && cp -f "$HOME/.local/state/wireplumber/default-nodes" "$REPO/local-state/wireplumber/default-nodes"

# 3. Safe Non-Secret System Overrides (Ollama RTX 5080 GPU override only — Display Manager excluded)
[ -f "/etc/systemd/system/ollama.service.d/override.conf" ] && cp -f "/etc/systemd/system/ollama.service.d/override.conf" "$REPO/system/systemd/ollama.service.d/override.conf"

# 4. Package & Ollama Model Lists
pacman -Qqe > "$REPO/installed-packages.txt"
pacman -Qqm > "$REPO/aur-packages.txt"
command -v ollama >/dev/null && ollama list > "$REPO/ollama-models.txt" || true

# 5. Commit & Push to GitHub
cd "$REPO"
git add -A
if git diff --cached --quiet; then
  echo "Hecate dotfiles are already up to date."
else
  git commit -m "Backup Hecate dotfiles: $(date '+%Y-%m-%d %H:%M')"
  git push
  echo "Hecate dotfiles backed up and pushed to GitHub."
fi
