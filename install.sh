#!/bin/bash
# SPDX-License-Identifier: MIT
#
# MIT License
#
# Copyright (c) 2018
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

# Install macvendor and its bundled IEEE vendor list on macOS or Linux.
#
# Usage:
#   ./install.sh       Install for the current user in ~/.local/bin.
#   sudo ./install.sh  Install for all users in /usr/local/bin.
#
# The installer runs offline and leaves shell startup files unchanged.
set -eu

# Resolve the bundled files relative to this script, regardless of the caller's directory.
CDPATH= cd -- "$(dirname -- "$0")"

if (( EUID == 0 )); then
    # Make new directories accessible to all users even under a restrictive umask.
    umask 022
    bin_dir=/usr/local/bin
    data_dir=/usr/local/share/macvendor
    mkdir -p "$data_dir"
    install -m 644 oui.txt "$data_dir/oui.txt"
else
    bin_dir="${HOME:?HOME is required}/.local/bin"
    data_dir="$HOME/.macvendors"
    mkdir -p "$data_dir"
    # Reinstalling the executable must preserve the user's downloaded list.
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
