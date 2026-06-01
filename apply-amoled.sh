#!/bin/bash
# Apply the no-root AMOLED darkening settings to a Galaxy device over ADB.
# Target: OneUI 8.5 / Android 16. No root required.
#
# This handles the parts that can be scripted. The Theme Park theme and the
# black wallpaper are applied by hand (see THEME-PARK-GUIDE.md), because
# Samsung does not expose those to the shell.

ADB="${ADB:-adb}"

if ! command -v "$ADB" >/dev/null 2>&1; then
    echo "Error: adb not found. Set ADB=/path/to/adb or add it to PATH."
    exit 1
fi

if ! "$ADB" devices | grep -q "device$"; then
    echo "Error: no device connected."
    echo "Enable Wireless debugging (or USB debugging) and run: $ADB devices"
    exit 1
fi

# Back up the current values so revert-amoled.sh can restore them
BACKUP_DIR="$HOME/oneui-amoled-backups"
mkdir -p "$BACKUP_DIR"
BACKUP="$BACKUP_DIR/amoled-backup.txt"
{
    echo "reduce_transparency=$("$ADB" shell settings get global accessibility_reduce_transparency | tr -d '\r')"
    echo "force_dark_apps=$("$ADB" shell settings get global pms_settings_dark_mode_enabled | tr -d '\r')"
    echo "wallpaper_dim=$("$ADB" shell cmd wallpaper get-dim-amount 2>/dev/null | tr -d '\r' | grep -oE '[0-9.]+$')"
} > "$BACKUP"
echo "Saved current values to: $BACKUP"

echo "Applying no-root darkening settings..."

# De-grey the translucent panels (quick panel, volume panel, pop-ups)
"$ADB" shell settings put global accessibility_reduce_transparency 1

# Force dark on apps that do not ship a dark theme (Samsung's own engine)
"$ADB" shell settings put global pms_settings_dark_mode_enabled 1

# Render the wallpaper fully black on home and lock screens
"$ADB" shell cmd wallpaper set-dim-amount 1 >/dev/null 2>&1

# Push the pure-black wallpaper so it is available in Gallery
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/wallpapers/amoled-black-1440x3120.png" ]; then
    "$ADB" push "$SCRIPT_DIR/wallpapers/amoled-black-1440x3120.png" /sdcard/Pictures/amoled-black.png >/dev/null 2>&1
    echo "Pushed black wallpaper to Pictures/amoled-black.png"
fi

echo ""
echo "Done with the scripted part. Current state:"
echo "  reduce_transparency = $("$ADB" shell settings get global accessibility_reduce_transparency | tr -d '\r')"
echo "  force_dark_apps     = $("$ADB" shell settings get global pms_settings_dark_mode_enabled | tr -d '\r')"
echo "  wallpaper_dim       = $("$ADB" shell cmd wallpaper get-dim-amount 2>/dev/null | tr -d '\r' | grep -oE '[0-9.]+$')"
echo ""
echo "Manual steps for the rest (see THEME-PARK-GUIDE.md):"
echo "  1. Theme Park: create and apply a black-seed theme (blackens"
echo "     keyboard, home, quick panel toggles, and icons)."
echo "  2. Set Pictures/amoled-black.png as your wallpaper if you want a"
echo "     true-black image as well as the dim."
echo ""
echo "Reminder: OneUI's Settings cards stay dark grey. That surface is"
echo "root-only. See LIMITATIONS.md for the evidence."
