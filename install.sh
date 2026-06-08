#!/usr/bin/env bash
set -e

REPO="mhawkins000/mikes-command-center"
DMG_NAME="Mikes-Command-Center-mac-arm64.dmg"

echo "Downloading Mike's Command Center..."
DOWNLOAD_URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep "browser_download_url.*$DMG_NAME" | cut -d '"' -f 4)
curl -L -o "/tmp/$DMG_NAME" "$DOWNLOAD_URL"

echo "Mounting disk image..."
MOUNT=$(hdiutil attach "/tmp/$DMG_NAME" -nobrowse | grep Volumes | awk '{print $3}')

echo "Installing to /Applications..."
cp -R "$MOUNT/Mike's Command Center.app" /Applications/
xattr -cr "/Applications/Mike's Command Center.app"
hdiutil detach "$MOUNT" -quiet

rm "/tmp/$DMG_NAME"
echo "Installed! Open Mike's Command Center from Applications or Spotlight."
