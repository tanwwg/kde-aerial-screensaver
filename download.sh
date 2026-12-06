#!/usr/bin/env bash
set -euo pipefail

quality=${1:-}
if [[ $# -ne 1 || ! ${quality^^} =~ ^(4K|1080)-(HDR|SDR)$ ]]; then
    echo "Usage: ${0##*/} {4K-SDR|4K-HDR|1080-HDR|1080-SDR}" >&2
    exit 2
fi
quality=${quality^^}

if ! command -v jq >/dev/null; then
    echo "download.sh requires jq." >&2
    exit 1
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
temp_dir="$(mktemp -d)"
trap 'rm -rf -- "$temp_dir"' EXIT

curl --insecure -fL https://sylvan.apple.com/Aerials/resources.tar -o "$temp_dir/resources.tar"
tar -xOf "$temp_dir/resources.tar" entries.json |
    jq -r --arg key "url-$quality" '.assets[] | .[$key] // empty' |
    sort -u > "$temp_dir/urls.txt"

if [[ ! -s "$temp_dir/urls.txt" ]]; then
    echo "No videos found for $quality." >&2
    exit 1
fi

mkdir -p -- "$script_dir/movs"
cd -- "$script_dir/movs"
wget --no-check-certificate -c -i "$temp_dir/urls.txt"
