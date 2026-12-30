#!/bin/bash
# Go to the folder this file is in, so it can find script.py
cd "$(dirname "$0")" || exit 1
osascript -l JavaScript -e 'ObjC.import("AppKit"); function run(a) { const img = $.NSImage.alloc.initWithContentsOfFile(a[0]); return $.NSWorkspace.sharedWorkspace.setIconForFileOptions(img, a[1], 0); }' "$PWD/mouseMoverLogo.ico" "$PWD/mouseMover.command" > /dev/null

# Make sure uv is found, even if the PATH has not been updated yet
export PATH="$HOME/.local/bin:$PATH"

echo "Mouse Mover is running. Press any key to stop."
uv run --with pynput script.py