#!/usr/bin/env bash
set -euo pipefail

for command_name in jq zip; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        printf 'Required command not found: %s\n' "$command_name" >&2
        exit 1
    fi
done

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$root_dir/extension/src"
manifest="$root_dir/extension/chromium-based/manifest.json"
archive="$root_dir/qualitytube-chrome-$(jq -r '.version' "$manifest").zip"

temp_dir="$(mktemp -d)"
trap 'rm -rf "$temp_dir"' EXIT

mkdir "$temp_dir/extension"
cp -R "$source_dir/." "$temp_dir/extension/"
cp "$manifest" "$temp_dir/extension/manifest.json"

(
    cd "$temp_dir/extension"
    zip -qr "$temp_dir/extension.zip" .
)

mv -f "$temp_dir/extension.zip" "$archive"

printf 'Created %s\n' "$archive"
