#!/bin/bash
set -e

for target in \
  packages/backend/assets/apple-touch-icon.png \
  packages/backend/assets/icons/192.png \
  packages/backend/assets/icons/512.png \
  packages/frontend/assets/about-icon.png \
  packages/backend/assets/favicon.ico \
  packages/backend/assets/favicon.png; do
  test -f "src/$target"
done
cp -f overlay/branding/icons/256.png src/packages/backend/assets/apple-touch-icon.png
cp -f overlay/branding/icons/192.png src/packages/backend/assets/icons/192.png
cp -f overlay/branding/icons/512.png src/packages/backend/assets/icons/512.png
cp -f overlay/branding/icons/512.png src/packages/frontend/assets/about-icon.png
cp -f overlay/branding/icons/favicon.ico src/packages/backend/assets/favicon.ico
cp -f overlay/branding/icons/favicon.png src/packages/backend/assets/favicon.png
