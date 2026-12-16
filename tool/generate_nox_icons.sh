#!/usr/bin/env bash
# Generates raster Nox icons from the committed SVGs in assets/brand/.
# The adaptive Android icon and the iOS .icon are vector and need no
# generation; this covers legacy mipmaps and store/preview rasters.
set -euo pipefail
cd "$(dirname "$0")/.."

ICON_SVG="assets/brand/nox-icon.svg"
MARK_SVG="assets/brand/nox-mark.svg"
test -s "$ICON_SVG"
test -s "$MARK_SVG"

command -v rsvg-convert >/dev/null || { echo "rsvg-convert required" >&2; exit 1; }
command -v cwebp >/dev/null || { echo "cwebp required" >&2; exit 1; }

# Android legacy mipmaps (ic_launcher + round)
declare -A SIZES=( [mdpi]=48 [hdpi]=72 [xhdpi]=96 [xxhdpi]=144 [xxxhdpi]=192 )
for density in "${!SIZES[@]}"; do
  size="${SIZES[$density]}"
  dir="android/app/src/main/res/mipmap-${density}"
  mkdir -p "$dir"
  rsvg-convert -w "$size" -h "$size" "$ICON_SVG" -o "/tmp/nox-${size}.png"
  cwebp -quiet "/tmp/nox-${size}.png" -o "${dir}/ic_launcher.webp"
  if command -v magick >/dev/null; then
    magick "/tmp/nox-${size}.png" \
      \( +clone -alpha extract -draw "fill black polygon 0,0 0,${size} ${size},0 fill white circle $((size/2)),$((size/2)) $((size/2)),0" \) \
      -alpha off -compose CopyOpacity -composite "/tmp/nox-round-${size}.png"
    cwebp -quiet "/tmp/nox-round-${size}.png" -o "${dir}/ic_launcher_round.webp"
  fi
  test -s "${dir}/ic_launcher.webp"
done

# Play Store icon + previews
rsvg-convert -w 512 -h 512 "$ICON_SVG" -o /tmp/nox-512.png
for out in \
  "android/app/src/main/ic_launcher-playstore.png" \
  "assets/images/app_icon_previews/android/default.png" \
  "assets/images/app_icon_previews/ios/default.png" \
  "fastlane/metadata/android/en-US/images/icon.png"; do
  mkdir -p "$(dirname "$out")"
  cp /tmp/nox-512.png "$out"
  test -s "$out"
done

echo "Nox raster icons generated."
