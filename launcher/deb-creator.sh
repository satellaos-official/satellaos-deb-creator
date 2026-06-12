#!/bin/bash

name=deb-creator
tool_url=https://raw.githubusercontent.com/satellaos-official/satellaos-deb-creator/refs/heads/main/core/deb-creator.py
dark_mode_url=https://raw.githubusercontent.com/satellaos-official/satellaos-deb-creator/refs/heads/main/icons/theme/darkmode.png
light_mode_url=https://raw.githubusercontent.com/satellaos-official/satellaos-deb-creator/refs/heads/main/icons/theme/lightmode.png
location=$HOME/.local/share

if ping -c 1 -W 3 8.8.8.8 &>/dev/null; then
    : # Connection OK, continue
elif command -v network-warning &>/dev/null; then
    network-warning
    exit 0
else
    echo "Internet Connection not Found: Please check your network setting and try again"
    exit 1
fi

# - Creating The File Location -
mkdir -p "$location/$name"

# - Downloading The Tool -
wget -O "$location/$name/run.py" "$tool_url"
wget -O "$location/$name/darkmode.png" "$dark_mode_url"
wget -O "$location/$name/lightmode.png" "$light_mode_url"

# - Opening The Tool -
python3 "$location/$name/run.py" "$@"