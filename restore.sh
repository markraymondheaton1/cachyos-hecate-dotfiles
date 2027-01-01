#!/usr/bin/env zsh
set -e

REPO="$HOME/Projects/cachyos-hecate-dotfiles"
STAMP="$(date '+%Y%m%d-%H%M%S')"
BACKUP_DIR="$HOME/.config-backup-$STAMP"

echo "Backing up existing configs to $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR" "$HOME/.config" "$HOME/.local/state/wireplumber"

for dir in hypr kitty opencode fastfetch quickshell hecate uwsm shell; do
  [ -d "$HOME/.config/$dir" ] && mv "$HOME/.config/$dir" "$BACKUP_DIR/$dir"
  [ -d "$REPO/config/$dir" ] && cp -r "$REPO/config/$dir" "$HOME/.config/$dir"
done

if [ -f "$REPO/config/chrome-flags.conf" ]; then
  [ -f "$HOME/.config/chrome-flags.conf" ] && cp -f "$HOME/.config/chrome-flags.conf" "$BACKUP_DIR/chrome-flags.conf"
  cp -f "$REPO/config/chrome-flags.conf" "$HOME/.config/chrome-flags.conf"
fi

mkdir -p "$HOME/.config/winboat" "$HOME/.winboat"
[ -f "$REPO/winboat/config.json" ] && cp -f "$REPO/winboat/config.json" "$HOME/.config/winboat/config.json"
[ -f "$REPO/winboat/docker-compose.yml" ] && cp -f "$REPO/winboat/docker-compose.yml" "$HOME/.winboat/docker-compose.yml"

mkdir -p "$HOME/.local/share/applications"
[ -f "$REPO/local-share-applications/winboat.desktop" ] && cp -f "$REPO/local-share-applications/winboat.desktop" "$HOME/.local/share/applications/winboat.desktop"

for file in .zprofile .gitconfig .Xresources; do
  [ -f "$HOME/$file" ] && cp -f "$HOME/$file" "$BACKUP_DIR/$file"
  [ -f "$REPO/home/$file" ] && cp -f "$REPO/home/$file" "$HOME/$file"
done

if [ -f "$REPO/local-state/wireplumber/default-nodes" ]; then
  [ -f "$HOME/.local/state/wireplumber/default-nodes" ] && cp -f "$HOME/.local/state/wireplumber/default-nodes" "$BACKUP_DIR/wireplumber-default-nodes"
  cp -f "$REPO/local-state/wireplumber/default-nodes" "$HOME/.local/state/wireplumber/default-nodes"
fi

echo "User configs restored (Display Manager untouched)!"
echo "Reloading active session settings..."
command -v hyprctl >/dev/null && hyprctl reload || true
[ -f "$HOME/.Xresources" ] && command -v xrdb >/dev/null && xrdb -merge "$HOME/.Xresources" || true
systemctl --user restart wireplumber pipewire pipewire-pulse 2>/dev/null || true

if [ -f "$REPO/system/systemd/ollama.service.d/override.conf" ]; then
  echo ""
  echo "Optional: To restore the Ollama RTX 5080 GPU override, run:"
  echo "  sudo mkdir -p /etc/systemd/system/ollama.service.d"
  echo "  sudo cp -f $REPO/system/systemd/ollama.service.d/override.conf /etc/systemd/system/ollama.service.d/"
fi
