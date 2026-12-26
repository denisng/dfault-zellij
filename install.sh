#!/usr/bin/env bash
set -euo pipefail

echo -e "dfault-zellij Installation [START]\n"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

ZELLIJ_SRC="https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-musl.tar.gz"
ZELLIJ_DST="/tmp/zellij.tar.gz"
LOCAL_BIN="$HOME/.local/bin"

curl -fL "$ZELLIJ_SRC" -o "$ZELLIJ_DST"
mkdir -p "$LOCAL_BIN"
tar -xzf "$ZELLIJ_DST" -C "$LOCAL_BIN" zellij
chmod +x "$LOCAL_BIN/zellij"
rm -f "$ZELLIJ_DST"

"$LOCAL_BIN/zellij" --version

if [ -d "$CONFIG_DIR/zellij" ] && [ ! -L "$CONFIG_DIR/zellij" ]; then
    rm -rf -- "$CONFIG_DIR/zellij"
fi
ln -sfnv "$SCRIPT_DIR" "$CONFIG_DIR/zellij"

case "$(uname -s)" in
	Linux*)
		ln -sfnv "$SCRIPT_DIR/linux-config.kdl" "$SCRIPT_DIR/config.kdl"
		;;
	Darwin*)
		echo "[skip] no MacOS-specific configuration"
		;;
	*)
		echo "[ERROR] Unsupported OS: $(uname -s)"
		exit 1
		;;
esac

short_host="$(hostname -s)"
case "${short_host,,}" in
    *)
        role="unknown"
        echo "Unrecognized host: $short_host" >&2
        ;;
esac

echo -e "\ndfault-zellij Installation [END]"
