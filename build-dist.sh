#!/usr/bin/env bash
# Builds dist/submerge-<version>.tar.gz: the wallpaper, Plasma style, colour scheme, global
# theme (with splash) and fonts, plus install/uninstall scripts for whoever downloads it.
set -euo pipefail
cd "$(dirname "$0")"
VERSION=2.0
OUT=dist/submerge-$VERSION
rm -rf "$OUT" && mkdir -p "$OUT"/{wallpaper,desktoptheme,look-and-feel,color-schemes,fonts}

./install.sh --compile-only
cp -r package "$OUT/wallpaper/org.submerge.wallpaper"
python3 plasma-style/build.py "$OUT/desktoptheme/submerge" >/dev/null
cp -r theme/look-and-feel/org.submerge.desktop "$OUT/look-and-feel/"
cp plasma-style/colors "$OUT/color-schemes/Submerge.colors"
cp /usr/share/fonts/truetype/ibm-plex/IBMPlexMono-{Light,Regular,Medium}.ttf \
   /usr/share/fonts/truetype/ibm-plex/IBMPlexSansCondensed-{ExtraLight,Light,Regular}.ttf "$OUT/fonts/"
cp /usr/share/doc/fonts-ibm-plex/copyright "$OUT/fonts/IBM-Plex-LICENSE.txt"

# previews shown in System Settings
python3 - "$OUT" <<'PY'
import sys
from PIL import Image
out = sys.argv[1] + "/look-and-feel/org.submerge.desktop/contents/previews/"
im = Image.open("theme/screenshot.png").convert("RGB")
im.resize((1920, int(1920 * im.height / im.width))).save(out + "fullscreenpreview.jpg", quality=88)
im.resize((512, int(512 * im.height / im.width))).save(out + "preview.png")
PY

cat > "$OUT/install.sh" <<'SH'
#!/usr/bin/env bash
# Installs Submerge for the current user. Run with --apply to switch to it straight away.
set -euo pipefail
cd "$(dirname "$0")"
D="${XDG_DATA_HOME:-$HOME/.local/share}"
mkdir -p "$D/plasma/wallpapers" "$D/plasma/desktoptheme" "$D/plasma/look-and-feel" "$D/color-schemes" "$D/fonts/submerge"
rm -rf "$D/plasma/wallpapers/org.submerge.wallpaper" "$D/plasma/desktoptheme/submerge" "$D/plasma/look-and-feel/org.submerge.desktop"
cp -r wallpaper/org.submerge.wallpaper "$D/plasma/wallpapers/"
cp -r desktoptheme/submerge "$D/plasma/desktoptheme/"
cp -r look-and-feel/org.submerge.desktop "$D/plasma/look-and-feel/"
cp color-schemes/Submerge.colors "$D/color-schemes/"
cp fonts/*.ttf "$D/fonts/submerge/"
fc-cache -f "$D/fonts/submerge" >/dev/null 2>&1 || true
echo "Submerge installed."
if [ "${1:-}" = "--apply" ]; then
    # the apply tools exit with an error when the theme is already selected, which would stop
    # an upgrade here before the lock screen settings below
    if [ "$(kreadconfig6 --file kdeglobals --group KDE --key LookAndFeelPackage)" != org.submerge.desktop ]; then
        plasma-apply-lookandfeel -a org.submerge.desktop
    fi
    if [ "$(kreadconfig6 --file plasmarc --group Theme --key name)" != submerge ]; then
        plasma-apply-desktoptheme submerge
    fi
    if [ "$(kreadconfig6 --file kdeglobals --group General --key ColorScheme)" != Submerge ]; then
        plasma-apply-colorscheme Submerge
    fi
    # the pond on the lock screen too, with its own centred clock in place of Plasma's
    kwriteconfig6 --file kscreenlockerrc --group Greeter --key WallpaperPlugin org.submerge.wallpaper
    kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.submerge.wallpaper --group General --key LockScreen true
    kwriteconfig6 --file kscreenlockerrc --group Greeter --group LnF --group General --key alwaysShowClock true
    kwriteconfig6 --file kscreenlockerrc --group Greeter --group LnF --group General --key hideClockWhenIdle true
    echo "Applied. If the wallpaper doesn't switch, pick 'Submerge' under Desktop Wallpaper settings."
else
    echo "Apply it in System Settings > Colours & Themes > Global Theme > Submerge,"
    echo "or run: ./install.sh --apply"
fi
SH
cat > "$OUT/uninstall.sh" <<'SH'
#!/usr/bin/env bash
# Removes Submerge. Switch to another global theme and wallpaper first.
set -euo pipefail
D="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -rf "$D/plasma/wallpapers/org.submerge.wallpaper" "$D/plasma/desktoptheme/submerge" \
       "$D/plasma/look-and-feel/org.submerge.desktop" "$D/color-schemes/Submerge.colors" "$D/fonts/submerge"
echo "Submerge removed."
SH
chmod +x "$OUT/install.sh" "$OUT/uninstall.sh"
cp theme/README.md "$OUT/README.md"
cp LICENSE ART-LICENSE.md "$OUT/"
cp -r sddm "$OUT/sddm"
tar -C dist -czf "dist/submerge-$VERSION.tar.gz" "submerge-$VERSION"

# separate archives for the KDE Store, one per item
mkdir -p dist/store
tar -C "$OUT/wallpaper" -czf "dist/store/submerge-wallpaper-$VERSION.tar.gz" org.submerge.wallpaper
tar -C "$OUT/desktoptheme" -czf "dist/store/submerge-plasma-style-$VERSION.tar.gz" submerge
tar -C "$OUT/look-and-feel" -czf "dist/store/submerge-global-theme-$VERSION.tar.gz" org.submerge.desktop
cp "$OUT/color-schemes/Submerge.colors" dist/store/
echo "built dist/submerge-$VERSION.tar.gz ($(du -h "dist/submerge-$VERSION.tar.gz" | cut -f1))"
