#!/usr/bin/env bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

VIDEO_DIR="${1:-$DIR/movs}"

exec mpv \
    --no-config \
    --fullscreen \
    --loop-playlist=inf \
    --shuffle \
    --no-audio \
    --no-osc \
    --osd-level=0 \
    --cursor-autohide=always \
    --hwdec=auto \
    --stop-screensaver=no \
    --input-default-bindings=no \
    --input-conf="$DIR/mpv.conf" \
    "$VIDEO_DIR"
