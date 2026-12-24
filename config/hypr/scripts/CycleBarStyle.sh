#!/usr/bin/env bash
TOML="$HOME/.config/hecate/hecate.toml"
CURRENT=$(grep -E '^style\s*=' "$TOML" | head -n 1 | cut -d'"' -f2)

case "$CURRENT" in
  islands)  NEXT="floating" ;;
  floating) NEXT="full" ;;
  *)        NEXT="islands" ;;
esac

sed -i "s/^style = \"$CURRENT\"/style = \"$NEXT\"/" "$TOML"
notify-send -t 2000 "Hecate Bar" "Switched bar style to: $NEXT"
