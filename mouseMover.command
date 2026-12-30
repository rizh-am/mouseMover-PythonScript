#!/bin/bash
# Go to the folder this file is in, so it can find script.py
cd "$(dirname "$0")" || exit 1

# Make sure uv is found, even if the PATH has not been updated yet
export PATH="$HOME/.local/bin:$PATH"

echo "Mouse Mover is running. Press any key to stop."
uv run --with pynput script.py