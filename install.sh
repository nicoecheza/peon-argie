#!/usr/bin/env bash
set -e

PACK_NAME="peon_argie"
PEON_DIR="$HOME/.claude/hooks/peon-ping"
PACK_DIR="$PEON_DIR/packs/$PACK_NAME"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ ! -d "$PEON_DIR" ]; then
  echo "Error: peon-ping is not installed. Install it first:"
  echo "  curl -fsSL peonping.com/install | bash"
  exit 1
fi

if [ -d "$PACK_DIR" ]; then
  UPDATE=true
else
  UPDATE=false
fi

mkdir -p "$PACK_DIR/sounds"
cp "$SCRIPT_DIR"/sounds/*.mp3 "$PACK_DIR/sounds/"
cp "$SCRIPT_DIR/manifest.json" "$PACK_DIR/"

if [ "$UPDATE" = true ]; then
  echo "Updated $PACK_NAME at $PACK_DIR"
else
  echo "Installed $PACK_NAME to $PACK_DIR"
  echo "Activate it with: peon --pack $PACK_NAME"
fi
