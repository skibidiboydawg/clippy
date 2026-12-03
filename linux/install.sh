#!/usr/bin/env bash
set -euo pipefail

REPO="skibidiboydawg/clippy"
ARCHIVE="clippy-linux-x86_64.tar.gz"
URL="https://github.com/${REPO}/releases/latest/download/${ARCHIVE}"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading Clippy (${ARCHIVE}) from ${REPO}..."
curl -fL "$URL" -o "${TMP_DIR}/${ARCHIVE}"

echo "Extracting..."
tar -xzf "${TMP_DIR}/${ARCHIVE}" -C "$TMP_DIR"

INSTALL_SCRIPT="$(find "$TMP_DIR" -maxdepth 3 -name 'install-clippy.sh' | head -n 1)"
if [[ -z "$INSTALL_SCRIPT" ]]; then
  echo "Error: install-clippy.sh not found in downloaded archive." >&2
  exit 1
fi

chmod +x "$INSTALL_SCRIPT"
bash "$INSTALL_SCRIPT"
