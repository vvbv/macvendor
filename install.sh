#!/bin/bash
set -eu

CDPATH= cd -- "$(dirname -- "$0")"

if (( EUID == 0 )); then
    umask 022
    bin_dir=/usr/local/bin
    data_dir=/usr/local/share/macvendor
    mkdir -p "$data_dir"
    install -m 644 oui.txt "$data_dir/oui.txt"
else
    bin_dir="${HOME:?HOME is required}/.local/bin"
    data_dir="$HOME/.macvendors"
    mkdir -p "$data_dir"
    if [[ ! -e "$data_dir/oui.txt" ]]; then
        install -m 644 oui.txt "$data_dir/oui.txt"
    fi
fi

mkdir -p "$bin_dir"
install -m 755 macvendor "$bin_dir/macvendor"
echo "Installed macvendor in $bin_dir"

if (( EUID != 0 )) && [[ ":${PATH}:" != *":$bin_dir:"* ]]; then
    echo 'To use macvendor in your shell, run: export PATH="$HOME/.local/bin:$PATH"'
fi
