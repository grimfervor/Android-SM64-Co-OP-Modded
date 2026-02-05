build.lua — ndk-build wrapper

Overview

This repository provides `build.lua`, a small Lua wrapper to run `ndk-build` for multiple ABIs and copy resulting `.so` files into an output folder.

Defaults & Notes

- Default ABIs: `arm64-v8a`, `x86_64` (these are the ABIs supported by `Android.mk` in this project).
- Default output directory: `app/src/main/jniLibs/` (per-ABI copies go to `app/src/main/jniLibs/<ABI>/`) — convenient for Android Studio.
- `build.lua` will attempt to auto-detect the Android NDK if `ANDROID_NDK_HOME`, `ANDROID_NDK_ROOT`, `NDK_HOME`, or `ANDROID_NDK` are set; otherwise it will use `ndk-build` from PATH. You can override with `--ndk-build=/path/to/ndk-build`.

Usage

- Basic build (defaults):
  lua build.lua

- Build specific ABIs and set output folder:
  lua build.lua --abis=arm64-v8a --out=app/src/main/jniLibs

- Run a clean:
  lua build.lua --clean

- Pass jobs to ndk-build:
  lua build.lua --jobs=8

Troubleshooting

- If `ndk-build` is not found, set `NDK_BUILD` environment variable or pass `--ndk-build=/path/to/ndk-build`.
- `Android.mk` limits valid ABIs to `arm64-v8a` and `x86_64`. If you need other ABIs, update `Android.mk` accordingly.

Example

  # build for both ABIs and copy .so files into libs/
  lua build.lua --abis=arm64-v8a,x86_64 --out=libs

If you want, I can also:
- Add `chmod +x build.lua` and make it executable in the repo
- Add an entry to `Makefile` (e.g., `make android-libs`) that invokes this script
- Add a GitHub Actions workflow to build and upload `.so` artifacts automatically (added at `.github/workflows/android-libs.yml`).

