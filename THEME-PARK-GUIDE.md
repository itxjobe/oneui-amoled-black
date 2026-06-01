# Theme Park: black-seed theme

Theme Park is the only no-root way to blacken OneUI's own surfaces (quick
panel toggles, keyboard, home, icons). It will not touch the Settings cards
(see LIMITATIONS.md), but it is still the biggest single visual win here.

Theme Park is a free Good Lock module. Install Good Lock from the Galaxy
Store, then add Theme Park inside it.

## Steps

1. Put a pure black image on the phone. `apply-amoled.sh` pushes one to
   `Pictures/amoled-black.png`. You can also use
   `wallpapers/amoled-black-1440x3120.png` from this repo.
2. Open **Theme Park** and tap **Create new** (Theme tab).
3. On **Select wallpaper**, tap **Gallery** and pick the black image, then
   **Next**. Theme Park derives the theme palette from this image, so a black
   image gives the darkest starting palette.
4. On the color step, open the custom color editor (the pencil at the end of
   the color row) and set the hex to **000000**, then **OK**.
5. Save the theme (the save icon, top right). Name it `amoled`.
6. Open the saved `amoled` theme and tap **Apply**.

## What it changes

After applying, expect:

- Quick panel toggle circles and tiles: black
- Samsung Keyboard: black
- Home screen and folders: black
- App icons: monochrome dark

The brightness and volume slider tracks stay grey, and the Settings cards stay
dark grey. Those are the root-only surfaces.

## Removing it

Settings > Themes > Menu > My stuff, then apply the **Default** theme.
