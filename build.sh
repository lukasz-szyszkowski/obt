#!/bin/sh
# Builds dist/obt-macos-arm64 and dist/obt-linux-x64 (no AVX2). Run on macOS arm64.
# BLOOD: Blood 0.0.25 compiler. LINUX_CLANG: wrapper named `clang` with a Linux sysroot.
set -eu
cd "$(dirname "$0")"
T="../toolchain"
if [ -d "$T" ]; then T="$(cd "$T" && pwd)"; fi
if [ -z "${BLOOD:-}" ]; then
  if [ -x "$T/bin/blood" ]; then BLOOD="$T/bin/blood"; else BLOOD=blood; fi
fi
LINUX_CLANG="${LINUX_CLANG:-$T/linux/clang}"
mkdir -p dist
"$BLOOD" build obt.main --release -o dist/obt-macos-arm64
if [ -x "$LINUX_CLANG" ]; then
  BLOOD_CPU=generic BLOOD_CC="$LINUX_CLANG" "$BLOOD" build obt.main --release --target linux-x64 -o dist/obt-linux-x64
else
  echo "Skipping Linux: no clang wrapper ($LINUX_CLANG)" >&2
fi
