# OneUI 8.5 AMOLED Black (no root)

![Status: verified on Galaxy S26 Ultra](https://img.shields.io/badge/status-verified%20on%20S26%20Ultra-orange) ![No root](https://img.shields.io/badge/root-not%20required-brightgreen)

Make a Samsung Galaxy on OneUI 8.5 (Android 16) as close to true AMOLED black
as is possible without root, and be honest about where the hard ceiling is.

OneUI 8.5 changed dark mode: deep blacks were replaced with a washed-out grey
on cards, the quick panel, the dialer, and several Google apps. This repo
collects the no-root levers that genuinely help, with on-device evidence for
what works and what does not.

Verified on a Galaxy S26 Ultra (SM-S948U1, OneUI 8.5 / Android 16).

## Screenshots

<!-- TODO: add docs/images/before-after.png (stock OneUI 8.5 dark vs. after) and link it here. -->
_Before and after screenshots are coming. Until then, [LIMITATIONS.md](LIMITATIONS.md) has the on-device evidence for each lever._

## Status

Verified on one device (Galaxy S26 Ultra, OneUI 8.5). Other Galaxy models on OneUI 8.x should behave
the same for the scripted settings, but that is not tested here. Both scripts back up the values they
change and can be reverted.

## What you get

- Page backgrounds: already true black on OneUI dark mode
- Quick panel toggles and tiles: black (via the Theme Park theme)
- Keyboard, home, app icons: black / monochrome (via the Theme Park theme)
- Translucent panels: de-greyed (`reduce_transparency`)
- Apps with no dark theme: forced dark (`pms_settings_dark_mode_enabled`)
- Wallpaper: rendered fully black on home and lock (wallpaper dim)

## The honest ceiling

**OneUI's Settings cards and some surfaces stay dark grey. That is root-only.**
Every no-root path to recolor those surfaces was tested and failed (see
[LIMITATIONS.md](LIMITATIONS.md) for the evidence). US Snapdragon Galaxy
phones cannot unlock the bootloader, so root is not an option on them. This
repo does not pretend otherwise.

## Quick start

1. Enable Wireless debugging (Settings > Developer options) and connect:
   ```
   adb connect <phone-ip>:<port>
   ```
2. Run the scripted settings:
   ```
   ./apply-amoled.sh
   ```
3. Apply the black theme by hand: see [THEME-PARK-GUIDE.md](THEME-PARK-GUIDE.md).
4. Optional per-app dark: see [PER-APP-DARK.md](PER-APP-DARK.md).

To undo the scripted settings:
```
./revert-amoled.sh
```

## What each lever does

| Lever | Reaches | Scripted? |
|-------|---------|-----------|
| `accessibility_reduce_transparency=1` | Translucent panels go solid/darker | Yes |
| `pms_settings_dark_mode_enabled=1` | Forces dark on apps without a dark theme | Yes |
| `cmd wallpaper set-dim-amount 1` | Wallpaper renders black (home + lock) | Yes |
| Theme Park black-seed theme | Quick panel, keyboard, home, icons | No (manual) |
| Per-app dark settings | Individual apps | No (manual) |

## Files

- `apply-amoled.sh` - applies the scripted settings, backs up originals
- `revert-amoled.sh` - restores the saved values
- `THEME-PARK-GUIDE.md` - create and apply the black theme
- `PER-APP-DARK.md` - per-app dark checklist
- `LIMITATIONS.md` - what does not work no-root, with evidence
- `wallpapers/amoled-black-1440x3120.png` - pure black wallpaper

## Requirements

- A Galaxy device on OneUI 8.5 (most steps also apply to OneUI 8.x)
- Theme Park (Good Lock module, free from the Galaxy Store)
- adb on a computer, or any wireless-debugging setup

## Follow along

Maintained by [itxjobe](https://github.com/itxjobe). Updates on [@jobe_io on X](https://x.com/jobe_io).

## License

MIT, see [LICENSE](LICENSE).
