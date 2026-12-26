#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo -e "dfault-zellij Installation [START]\n"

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
