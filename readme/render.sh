#!/bin/sh
# Renders the README hero, dark and light, at 2x from hero.html, into this folder.
set -e
cd "$(dirname "$0")"
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for t in dark light; do
  "$C" --headless=new --hide-scrollbars --allow-file-access-from-files --force-device-scale-factor=2 --force-color-profile=srgb \
    --virtual-time-budget=5000 --window-size=1280,700 --screenshot="$PWD/hero-$t.png" "file://$PWD/hero.html#$t" 2>/dev/null
  sips -m "/System/Library/ColorSync/Profiles/sRGB Profile.icc" "hero-$t.png" >/dev/null
  sips -s format jpeg -s formatOptions 92 "hero-$t.png" --out "hero-$t.jpg" >/dev/null
  rm -f "hero-$t.png"
done
echo "wrote hero-dark.jpg and hero-light.jpg"
