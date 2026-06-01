# Limitations: what does not work without root

Short version: OneUI's grey card and panel surfaces cannot be forced to pure
`#000000` without root. This was tested three ways on a real Galaxy S26 Ultra
(SM-S948U1, OneUI 8.5). All three failed at the same point: OneUI's tonal
surface system.

## 1. Fabricated overlays (the "rootless theme" trick) are root-gated

Android 12+ has a Fabricated Overlay API. On Pixel and AOSP, the shell user
(and therefore Shizuku) can create overlays that override resource colors,
which is how rootless theming works there.

On Samsung it is blocked:

```
$ adb shell cmd overlay fabricate --target android --name test \
      android:color/system_surface_container_dark 0xff000000
Error: must be root to fabricate overlays through the shell
```

Shizuku runs at the same shell privilege level (UID 2000), so Shizuku cannot
do this either. Installing a custom overlay APK does not help, because a
user-installed overlay will not be trusted or enabled without the platform
signature or a system partition write, both of which need root.

## 2. The AOSP Material You palette is ignored by OneUI

OneUI's grey cards map to dynamic tokens such as
`@color/system_surface_container_dark`. Setting the AOSP palette seed to black
through the writable secure setting had zero visual effect, even after forcing
a theme recompute:

```
$ adb shell settings put secure theme_customization_overlay_packages \
  '{"android.theme.customization.system_palette":"ff000000", ...}'
# cards stayed grey; accent colors did not change either
```

OneUI does not drive these surfaces from the AOSP theme customization setting.
It uses its own theming engine.

## 3. Theme Park reaches some surfaces, but not the Settings cards

Theme Park is Samsung's own theming tool, so it does change real surfaces
(quick panel toggles, keyboard, home, icons). But it cannot make the Settings
cards pure black. With the Theme Park custom color set to literally `000000`,
the quick-panel and card previews still rendered grey. The seed color is
black and the surfaces are still grey, which is the tonal floor of OneUI's
surface system.

## Why root would fix it

With root you can write fabricated overlays (or place signed RROs in a system
partition) that pin `system_surface_container_*` and the related OneUI surface
colors to `#000000`. That is the only way to override OneUI's tonal surfaces.

## Why root is not available here

US Snapdragon Galaxy phones (for example the S26 Ultra, SM-S948U1) ship with a
locked bootloader that Samsung does not allow users to unlock. The only paid
"unlock" services trip Knox and break Samsung Pay, Pass, and Secure Folder, so
they are not a real option. International Exynos variants sometimes allow an
unlock; on those, an overlay-based theme could go all the way to black.
