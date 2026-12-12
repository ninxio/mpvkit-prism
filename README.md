# mpvkit-prism

Prebuilt libraries for the mpv route of [Prism](https://prism.ninxio.com): [MPVKit](https://github.com/mpvkit/MPVKit) 1.1.0-n9.0.2 (LGPL product), rebuilt with **mpv 0.42.0** and **libplacebo 7.387.0**. MPVKit has no release with mpv 0.42 yet; mpv 0.42 needs libplacebo ≥ 7.387.0 (Dolby Vision profile 7 FEL among others).

The release assets are the nine libraries that differ from MPVKit 1.1.0. Every other dependency (OpenSSL, GnuTLS, libass, libdovi, MoltenVK, dav1d, …) is MPVKit 1.1.0's own release download, unchanged.

| Asset | Contents |
|---|---|
| `Libmpv.xcframework.zip` | mpv v0.42.0 (`-Dgpl=false`, `-Dlibcurl=disabled`) |
| `Libplacebo.xcframework.zip` | libplacebo v7.387.0 |
| `Libavcodec`, `Libavdevice`, `Libavfilter`, `Libavformat`, `Libavutil`, `Libswresample`, `Libswscale` `.xcframework.zip` | FFmpeg n9.0.2, LGPL version 3 or later (`CONFIG_GPL 0`, `CONFIG_NONFREE 0`), rebuilt against the new libplacebo |

Platforms: macOS (arm64, x86_64), iOS (arm64), iOS Simulator (arm64, x86_64). SHA-256 of each asset (also the SwiftPM checksum): `SHA256SUMS.txt`.

## Source and how it was built

1. `git clone https://github.com/mpvkit/MPVKit.git` at tag `1.1.0-n9.0.2`, apply `patches/MPVKit-1.1.0-n9.0.2.patch` (mpv v0.42.0, libplacebo version `7.387.0-local`, mpv built with `-Dlibcurl=disabled`, a missing upstream checksum file tolerated).
2. `git clone https://github.com/mpvkit/libplacebo-build.git` at the commit in `patches/libplacebo-build.commit`, apply `patches/libplacebo-build.patch` (libplacebo v7.387.0).
3. Put both clones next to `patches/build-all.sh` and run it. It builds libplacebo, places its `libplacebo-all.zip` where MPVKit's scripts take the `7.387.0-local` version from, and builds MPVKit for `platform=macos,ios`.
4. The assets are `MPVKit/dist/release/Lib{mpv,avcodec,avdevice,avfilter,avformat,avutil,swresample,swscale}.xcframework.zip` and `libplacebo-build/dist/release/Libplacebo.xcframework.zip`.

The sources themselves are the upstream projects at the versions above: mpv v0.42.0, libplacebo v7.387.0, FFmpeg n9.0.2.

## Licence

mpv (built without GPL parts), libplacebo and FFmpeg (as configured) are under the LGPL; MPVKit's build scripts under LGPL-3.0 (`LICENSE`). You may replace any of these libraries with your own build of the same library; Prism's relink kit for each release explains how to relink Prism with them.
