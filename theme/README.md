# Submerge

A late-night koi pond for KDE Plasma 5, styled like a PS2-era game loading screen.

![screenshot](look-and-feel/org.submerge.desktop/contents/previews/fullscreenpreview.jpg)

## What's included

- **Live wallpaper**: koi and goldfish that swim in bursts and glides, a real water simulation
  for ripples, light caustics along the top, and two or three big blurry glitching goldfish
  drifting past the glass.
- **HUD**: big clock, live CPU / GPU / memory / network / storage readouts, system status.
- **Tank monitor**: brackets that lock onto fish (and follow your cursor), a depth ruler,
  and tank conditions that are rerolled every time you boot. The conditions decide which
  fish thrive: warm water brings out goldfish, acidic water teal koi, alkaline water violet
  koi, and low oxygen more juveniles.
- **Plasma style** for the panel and task manager, a matching **colour scheme**, and a
  **splash screen**.
- IBM Plex Mono and IBM Plex Sans Condensed fonts (SIL Open Font License).

## Install

Needs KDE Plasma 5.27.

```sh
tar xzf submerge-2.0-plasma5.tar.gz
cd submerge-2.0-plasma5
./install.sh --apply
```

Without `--apply` it just installs; pick **Submerge** under
System Settings > Colours & Themes > Global Theme. Tick "Desktop and window layout" there if
you also want the wallpaper switched automatically, or choose **Submerge** under
Desktop Wallpaper. `--apply` also sets up Submerge on the lock screen.

Wallpaper settings (right-click the desktop > Configure Desktop and Wallpaper) let you change
the number of fish, size, speed, title, user name, and turn off any of the effects.

## Remove

```sh
./uninstall.sh
```

## Credits

Fish, water and caustic artwork by MossyFish, from
[Still Waters](https://github.com/MossyFish/Still-Waters).

## Performance

The pond defaults to 20 fps, dropping to 10 fps on battery or while you're using a window.
Moving the cursor over the desktop wakes the pond and moves the specimen scanner. Animation
pauses behind a maximized or fullscreen window on that screen, and holds a still frame on
battery while you're using a window. Both rates and these options are under Performance, along
with a manual pause, an always-freeze-on-battery option and an option to animate only the
screen in use.

## Lock screen and sign-in screen

- **Lock screen:** in `~/.config/kscreenlockerrc` set `[Greeter] WallpaperPlugin=org.submerge.wallpaper`
  and `[Greeter][Wallpaper][org.submerge.wallpaper][General] LockScreen=true` (the lock screen
  hides every window, so the cover and battery caps are skipped there). Set
  `[Greeter][LnF][General] alwaysShowClock=false` to avoid two clocks while the screen is idle.
- **Sign-in screen (SDDM):** from the release folder, `sudo sddm/install.sh` builds
  `/usr/share/sddm/themes/submerge` from the installed Breeze theme with the pond behind it (no
  HUD: its readouts need services that only run after login) and selects it in
  `/etc/sddm.conf.d/30-submerge-theme.conf`. Undo with `sudo sddm/install.sh --remove`.
