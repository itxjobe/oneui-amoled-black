#!/bin/bash
# Revert the no-root AMOLED darkening settings applied by apply-amoled.sh.
# Restores the values saved at apply time, or falls back to stock defaults.

ADB="${ADB:-adb}"

if ! command -v "$ADB" >/dev/null 2>&1; then
    echo "Error: adb not found. Set ADB=/path/to/adb or add it to PATH."
    exit 1
fi

if ! "$ADB" devices | grep -q "device$"; then
    echo "Error: no device connected."
    exit 1
fi

BACKUP="$HOME/oneui-amoled-backups/amoled-backup.txt"

# Stock defaults
rt=0
fd=0
dim=0

if [ -f "$BACKUP" ]; then
    echo "Restoring values from: $BACKUP"
    while IFS='=' read -r k v; do
        case "$k" in
            reduce_transparency) [ "$v" != "null" ] && rt="$v" ;;
            force_dark_apps)     [ "$v" != "null" ] && fd="$v" ;;
            wallpaper_dim)       [ -n "$v" ] && dim="$v" ;;
        esac
    done < "$BACKUP"
else
    echo "No backup found, reverting to stock defaults (0)."
fi

"$ADB" shell settings put global accessibility_reduce_transparency "$rt"
"$ADB" shell settings put global pms_settings_dark_mode_enabled "$fd"
"$ADB" shell cmd wallpaper set-dim-amount "$dim" >/dev/null 2>&1

echo "Reverted:"
echo "  reduce_transparency = $("$ADB" shell settings get global accessibility_reduce_transparency | tr -d '\r')"
echo "  force_dark_apps     = $("$ADB" shell settings get global pms_settings_dark_mode_enabled | tr -d '\r')"
echo "  wallpaper_dim       = $("$ADB" shell cmd wallpaper get-dim-amount 2>/dev/null | tr -d '\r' | grep -oE '[0-9.]+$')"
echo ""
echo "To remove the Theme Park theme: Settings > Themes > Menu > My stuff,"
echo "then apply the Default theme."
