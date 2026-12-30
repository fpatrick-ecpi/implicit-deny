#!/bin/sh
# Builds Implicit Deny.app (macOS 15 or later, Apple silicon). Needs Blood 0.0.26 on PATH.
set -eu
cd "$(dirname "$0")"
app="Implicit Deny.app"
rm -rf "$app"
mkdir -p "$app/Contents/MacOS"
blood build jrpg.main -o "$app/Contents/MacOS/ImplicitDeny"
cat > "$app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Implicit Deny</string>
<key>CFBundleDisplayName</key><string>Implicit Deny</string>
<key>CFBundleIdentifier</key><string>local.implicitdeny.game</string>
<key>CFBundleExecutable</key><string>ImplicitDeny</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$app"
echo "Built $app"
