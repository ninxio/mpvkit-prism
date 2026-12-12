#!/bin/bash
# libplacebo 7.387 + MPVKit (mpv 0.42, libcurl off) for macOS and iOS (+ simulator).
set -eu
E=$(cd "$(dirname "$0")" && pwd)
cd "$E/libplacebo-build" && make build platform=macos,ios > "$E/placebo-build2.log" 2>&1
D="$E/MPVKit/dist/libplacebo-7.387.0-local"
rm -rf "$D" "$E/MPVKit/dist/libplacebo" "$E/MPVKit/dist/libmpv" "$E/MPVKit/dist/libmpv-v0.42.0"/build* 2>/dev/null || true
mkdir -p "$D" && cp "$E/libplacebo-build/dist/release/libplacebo-all.zip" "$D/libplacebo.zip" && (cd "$D" && unzip -q -o libplacebo.zip)
cd "$E/MPVKit" && make build platform=macos,ios > "$E/mpvkit-build2.log" 2>&1
echo done
