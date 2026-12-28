#!/bin/sh
set -eu

cd "$CHEZMOI_SOURCE_DIR"
added=dot_pi/agent/settings.json
shared=.chezmoitemplates/pi-settings.json

[ -f "$added" ] || exit 0

jq -S 'del(.deviceId, .lastChangelogVersion, .extensionChangelogVersions)' "$added" > "$shared.tmp"
mv "$shared.tmp" "$shared"
rm "$added"
git restore dot_pi/agent/modify_settings.json
