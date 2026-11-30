#!/bin/sh
# Cross-builds the TV binary (armv7 soft-float ABI, webOS NDK sysroot), after
# Luma's tools/build-webos.sh. Run tools/setup-webos-sdk.mjs once first.
#   tools/build-webos.sh [cargo options]          builds the binary
#   tools/build-webos.sh clippy [cargo options]   lints the TV code (src/webos, which the
#                                                 host builds leave out), warnings as errors
set -eu
CMD=build
if [ "${1:-}" = clippy ]; then CMD=clippy; shift; fi
ROOT=$(dirname "$(dirname "$(realpath "$0")")")
WEBOS_NDK=${WEBOS_NDK:-$ROOT/.build/toolchain/arm-webos-linux-gnueabi_sdk-buildroot}
CC="$WEBOS_NDK/bin/arm-webos-linux-gnueabi-gcc"
[ -x "$CC" ] || { echo "Missing webOS compiler: $CC (run: node tools/setup-webos-sdk.mjs)" >&2; exit 1; }
SYSROOT=$("$CC" -print-sysroot)
[ -f "$SYSROOT/usr/include/stdint.h" ] || SYSROOT="$WEBOS_NDK/arm-webos-linux-gnueabi/sysroot"
node "$ROOT/tools/webos-runtime.mjs"
export CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABI_LINKER="$CC"
# Size first (it runs on a TV): no panic locations, dead sections dropped,
# only the libraries actually used linked in.
export CARGO_TARGET_ARMV7_UNKNOWN_LINUX_GNUEABI_RUSTFLAGS="-C target-cpu=cortex-a9 -C target-feature=-neon,-soft-float,+thumb-mode -C link-arg=--sysroot=$SYSROOT -C link-arg=-Wl,-rpath,\$ORIGIN/lib -Zlocation-detail=none -Zfmt-debug=none -Zunstable-options -Cpanic=immediate-abort -C link-arg=-Wl,--gc-sections -C link-arg=-Wl,--as-needed -C link-arg=-Wl,-O1 -C link-arg=-Wl,-z,max-page-size=4096"
export CC_armv7_unknown_linux_gnueabi="$CC"
export AR_armv7_unknown_linux_gnueabi="$WEBOS_NDK/bin/arm-webos-linux-gnueabi-ar"
export CFLAGS_armv7_unknown_linux_gnueabi="--sysroot=$SYSROOT"
export PKG_CONFIG_ALLOW_CROSS=1
export PKG_CONFIG_PATH=
export PKG_CONFIG_SYSROOT_DIR=/
export PKG_CONFIG_LIBDIR="$ROOT/.build/sdl-webos/pkgconfig"
# The standard library is rebuilt with the same size settings and its
# optimize_for_size feature (smaller algorithms, no backtrace support), and panics
# abort at once without formatting messages (nightly). opt-level "z" for the
# dependencies was tried and came out larger than "s" (2 033 584 vs 1 968 060 bytes).
# Clippy takes the same flags, so it shares the build's standard library and dependencies.
[ "$CMD" = clippy ] && set -- "$@" -- -D warnings
exec cargo "$CMD" --manifest-path "$ROOT/Cargo.toml" --target armv7-unknown-linux-gnueabi --no-default-features --features webos --release \
  -Z build-std=std,panic_abort -Z build-std-features=optimize_for_size "$@"
