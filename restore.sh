#!/usr/bin/env zsh
set -e

REPO="$HOME/cachyos-hecate-dotfiles"
STAMP="$(date '+%Y%m%d-%H%M%S')"
BACKUP_DIR="$HOME/.config-backup-$STAMP"

echo "Backing up existing configs to $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR" "$HOME/.config"

for dir in hypr kitty opencode fastfetch quickshell hecate uwsm; do
  [ -d "$HOME/.config/$dir" ] && mv "$HOME/.config/$dir" "$BACKUP_DIR/$dir"
  [ -d "$REPO/config/$dir" ] && cp -r "$REPO/config/$dir" "$HOME/.config/$dir"
done

mkdir -p "$HOME/.config/winboat" "$HOME/.winboat"
[ -f "$REPO/winboat/config.json" ] && cp -f "$REPO/winboat/config.json" "$HOME/.config/winboat/config.json"
[ -f "$REPO/winboat/docker-compose.yml" ] && cp -f "$REPO/winboat/docker-compose.yml" "$HOME/.winboat/docker-compose.yml"

mkdir -p "$HOME/.local/share/applications"
[ -f "$REPO/local-share-applications/winboat.desktop" ] && cp -f "$REPO/local-share-applications/winboat.desktop" "$HOME/.local/share/applications/winboat.desktop"

for file in .zshrc .zprofile .gitconfig; do
  [ -f "$HOME/$file" ] && cp -f "$HOME/$file" "$BACKUP_DIR/$file"
  [ -f "$REPO/home/$file" ] && cp -f "$REPO/home/$file" "$HOME/$file"
done

echo "User configs restored! To restore SDDM autologin & Ollama overrides, run:"
echo "  sudo mkdir -p /etc/sddm.conf.d /etc/systemd/system/ollama.service.d"
echo "  sudo cp -f $REPO/system/sddm.conf.d/autologin.conf /etc/sddm.conf.d/"
echo "  sudo cp -f $REPO/system/systemd/ollama.service.d/override.conf /etc/systemd/system/ollama.service.d/"
