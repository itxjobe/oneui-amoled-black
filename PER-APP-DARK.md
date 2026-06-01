# Per-app dark mode

After the system is dark, the remaining light surfaces are usually individual
apps. Two layers handle them.

## 1. Samsung force-dark (already applied)

`apply-amoled.sh` sets `pms_settings_dark_mode_enabled=1`, which is Samsung's
"force apps to dark" engine. It darkens apps that do not ship a dark theme.
The result is dark, but apps forced this way are often dark grey rather than
pure black, because force-dark dims a light layout rather than repainting it.

You can also toggle this in the UI: Settings > Advanced features > Labs >
Dark mode apps (name varies by build).

## 2. Each app's own dark setting

Apps with a real dark theme look best when you turn that on inside the app,
instead of relying on force-dark. Common ones:

- Chrome: Settings > Theme > Dark
- WhatsApp: Settings > Chats > Theme > Dark
- Instagram: Settings > Accessibility / Theme > Dark
- Reddit, X, Discord, Spotify: dark by default or in app settings
- Gmail and other Google apps: Settings > Theme > Dark

## What stays light

A few apps hardcode light backgrounds and ignore both layers. Without root
there is no way to force those to black. They are the exception, not the rule.
