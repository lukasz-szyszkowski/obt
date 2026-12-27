#!/bin/sh
# Buduje dist/obt-macos-arm64 i dist/obt-linux-x64 (bez AVX2). Uruchamiaj na macOS arm64.
# BLOOD: kompilator Blood 0.0.25. LINUX_CLANG: wrapper o nazwie `clang` z sysrootem Linuksa.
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
  echo "Pomijam Linux: brak wrappera clang ($LINUX_CLANG)" >&2
fi
