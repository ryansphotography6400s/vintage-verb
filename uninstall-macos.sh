#!/bin/sh
# Removes Vintage Verb 1.5.0 for macOS. Run with: sudo sh uninstall-macos.sh
# Deletes only the three items the installer placed. Presets and settings in
# your user Library are kept.
set -e
if [ "$(id -u)" -ne 0 ]; then
    echo "Run this with sudo: sudo sh uninstall-macos.sh" >&2
    exit 1
fi
for item in \
    "/Applications/Vintage Verb.app" \
    "/Library/Audio/Plug-Ins/Components/Vintage Verb.component" \
    "/Library/Audio/Plug-Ins/VST3/Vintage Verb.vst3"; do
    if [ -e "$item" ]; then
        rm -r "$item"
        echo "Removed: $item"
    else
        echo "Not present: $item"
    fi
done
echo "Vintage Verb removed. Your presets and settings were not touched."
