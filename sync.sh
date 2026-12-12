#!/bin/sh
# Copy the Airthings integration from the checked out branch of a Home Assistant
# core checkout into custom_components/airthings.
#
# Usage: ./sync.sh [core checkout] [pyAirthings branch]
set -eu

core="${1:-../home-assistant_core}"
library_branch="${2:-home-assistant}"
component=homeassistant/components/airthings
destination="$(cd "$(dirname "$0")" && pwd)/custom_components/airthings"

if ! git -C "$core" diff --quiet HEAD -- "$component"; then
    echo "$core has uncommitted changes in $component" >&2
    exit 1
fi

# Custom integrations need the translations that core generates from strings.json
(cd "$core" && uv run --no-sync python -m script.translations develop --integration airthings)

rm -rf "$destination"
mkdir -p "$destination/translations"
git -C "$core" ls-files "$component" | while read -r file; do
    cp "$core/$file" "$destination/"
done
cp "$core/$component/translations/en.json" "$destination/translations/"

python3 - "$destination/manifest.json" "$library_branch" "$(date +%Y.%-m.%-d)" <<'EOF'
import re
import sys

path, library_branch, version = sys.argv[1:]
with open(path, encoding="utf-8") as file:
    manifest = file.read()
manifest, count = re.subn(
    r'"requirements": \["airthings-cloud==[^"]*"\]',
    '"requirements": [\n'
    f'    "airthings-cloud@git+https://github.com/wmorland/pyAirthings.git@{library_branch}"\n'
    "  ],\n"
    f'  "version": "{version}",\n'
    '  "issue_tracker": "https://github.com/wmorland/ha-airthings/issues"',
    manifest,
)
if count != 1:
    sys.exit("requirements line not found in manifest.json")
with open(path, "w", encoding="utf-8") as file:
    file.write(manifest)
EOF

echo "Synced $(git -C "$core" rev-parse --abbrev-ref HEAD) at $(git -C "$core" rev-parse --short HEAD)"
