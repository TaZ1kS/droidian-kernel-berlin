#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

usage() {
    cat <<'EOF'
Usage: build.sh [--config-only | --prepare-only] [--help]

Environment variables:
  ARCH                 Target architecture (default: arm64)
  SUBARCH              Target sub-architecture (default: arm64)
  DEFCONFIG            Defconfig under arch/<ARCH>/configs (default: droidian_berlin_defconfig)
  OUT_DIR              Output directory (default: ./out)
  TOOLCHAIN_DIR        Optional clang toolchain directory (bin/ is added to PATH)
  LLVM                 LLVM flag for make (default: 1)
  CC                   C compiler (default: clang)
  CROSS_COMPILE        Optional cross-compiler prefix
  CROSS_COMPILE_ARM32  Optional 32-bit compat cross-compiler prefix
  JOBS                 Parallel make jobs (default: nproc)
  TARGETS              Make targets (default: "Image modules")
EOF
}

MODE="build"
for arg in "$@"; do
    case "$arg" in
        --config-only) MODE="config" ;;
        --prepare-only) MODE="prepare" ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
    esac
done

ARCH="${ARCH:-arm64}"
SUBARCH="${SUBARCH:-arm64}"
DEFCONFIG="${DEFCONFIG:-droidian_berlin_defconfig}"
OUT_DIR="${OUT_DIR:-$PWD/out}"
LLVM="${LLVM:-1}"
CC="${CC:-clang}"
JOBS="${JOBS:-$(nproc)}"
TARGETS="${TARGETS:-Image modules}"

if [ -n "${TOOLCHAIN_DIR:-}" ]; then
    if [ -d "$TOOLCHAIN_DIR/bin" ]; then
        PATH="$TOOLCHAIN_DIR/bin:$PATH"
    else
        PATH="$TOOLCHAIN_DIR:$PATH"
    fi
    export PATH
fi

mkdir -p "$OUT_DIR"

make_args=(
    -C "$ROOT_DIR"
    O="$OUT_DIR"
    ARCH="$ARCH"
    SUBARCH="$SUBARCH"
    LLVM="$LLVM"
    CC="$CC"
)
[ -n "${CROSS_COMPILE:-}" ] && make_args+=(CROSS_COMPILE="$CROSS_COMPILE")
[ -n "${CROSS_COMPILE_ARM32:-}" ] && make_args+=(CROSS_COMPILE_ARM32="$CROSS_COMPILE_ARM32")

make "${make_args[@]}" "$DEFCONFIG"
make "${make_args[@]}" olddefconfig

if [ "$MODE" = "config" ]; then
    exit 0
fi

if [ "$MODE" = "prepare" ]; then
    make "${make_args[@]}" -j"$JOBS" modules_prepare
    exit 0
fi

# shellcheck disable=SC2086
make "${make_args[@]}" -j"$JOBS" $TARGETS
