#!/usr/bin/env bash
set -e

REPO="miha0001963/mikes-command-center"
DMG_NAME="Mikes-Command-Center-mac-arm64.dmg"
APP_NAME="MikesCommandCenter.app"

echo "Downloading Mike's Command Center..."
DOWNLOAD_URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep "browser_download_url.*$DMG_NAME" | cut -d '"' -f 4)
curl -L -o "/tmp/$DMG_NAME" "$DOWNLOAD_URL"

echo "Mounting disk image..."
MOUNT=$(hdiutil attach "/tmp/$DMG_NAME" -nobrowse | grep "/Volumes/" | sed 's/.*\(\/Volumes\/.*\)/\1/')

echo "Installing to /Applications..."
rm -rf "/Applications/$APP_NAME"
cp -R "$MOUNT/$APP_NAME" /Applications/
xattr -cr "/Applications/$APP_NAME"
codesign --force --deep --sign - "/Applications/$APP_NAME" 2>/dev/null || true
hdiutil detach "$MOUNT" -quiet

rm "/tmp/$DMG_NAME"
echo "Installed! Open Mike's Command Center from Applications or Spotlight."
