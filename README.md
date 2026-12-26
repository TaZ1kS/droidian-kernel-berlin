# Linux 5.4.302 kernel for Motorola Edge 20 (berlin)

Kernel source tree for the unofficial Droidian (Debian / Phosh / Halium 13) A/B dual-boot port on the Motorola Edge 20 (`berlin`, model `XT2143-1`, Qualcomm SM7325 / Snapdragon 778G).

Kernel version: `5.4.302-moto+`

Userspace scripts, initramfs helpers, systemd units, and overlays live in [droidian-adaptation-berlin](https://github.com/TaZ1kS/droidian-adaptation-berlin).

## Building & GPLv2 Info

- Branch: `berlin`
- Release tag: `v35`
- Defconfig: `arch/arm64/configs/droidian_berlin_defconfig`
- Full `.config` snapshot: `configs/berlin.config` in `droidian-adaptation-berlin`
- Toolchain: AOSP Clang `r596125` (`clang 22.0.2`, `LLD 22.0.2`, build `15071444`, LLVM commit `de03d430485c884861198b25459851f429cbdbad`)
- Toolchain source: `https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/`
- Build script: `build.sh`

### Using build.sh

```sh
export TOOLCHAIN_DIR=/path/to/clang-r596125
export OUT_DIR="$PWD/out"
./build.sh
```

Supported environment variables:
- `ARCH` (default: `arm64`)
- `SUBARCH` (default: `arm64`)
- `DEFCONFIG` (default: `droidian_berlin_defconfig`)
- `OUT_DIR` (default: `./out`)
- `TOOLCHAIN_DIR` (optional; `bin/` is prepended to `PATH`)
- `LLVM` (default: `1`)
- `CC` (default: `clang`)
- `CROSS_COMPILE` / `CROSS_COMPILE_ARM32` (optional)
- `JOBS` (default: `nproc`)
- `TARGETS` (default: `Image modules`)

Config and header checks without a full compile:

```sh
./build.sh --config-only
./build.sh --prepare-only
```

### Direct make command

```sh
export PATH="/path/to/clang-r596125/bin:$PATH"
make O="$PWD/out" ARCH=arm64 SUBARCH=arm64 LLVM=1 CC=clang droidian_berlin_defconfig
make O="$PWD/out" ARCH=arm64 SUBARCH=arm64 LLVM=1 CC=clang -j"$(nproc)" Image modules
```

## Downloads

- Kernel releases: `https://github.com/TaZ1kS/droidian-kernel-berlin/releases`
- Adaptation releases: `https://github.com/TaZ1kS/droidian-adaptation-berlin/releases`
- XDA thread: `https://xdaforums.com/t/unoffical-wip-droidian-early-bring-up.4813151/`

## Support & Issues

- XDA thread: `https://xdaforums.com/t/unoffical-wip-droidian-early-bring-up.4813151/`
- Kernel issues: `https://github.com/TaZ1kS/droidian-kernel-berlin/issues`
- Adaptation issues: `https://github.com/TaZ1kS/droidian-adaptation-berlin/issues`

Attach `dmesg` or `journalctl` output when reporting bugs.

## Credits

- Linux kernel contributors
- Motorola Mobility / Lenovo for the SM7325 kernel base
- Qualcomm Innovation Center / Code Aurora Forum
- LineageOS (`LineageOS/android_kernel_motorola_sm7325`) maintainers and contributors, including Nolen Johnson, Andrew Hexen, Tashfin Shakeer Rhythm, and Wiktor Jozwiak
- Droidian Project and Halium developers

## License

This kernel tree is distributed under the GNU General Public License v2.0. See `COPYING`, `LICENSE`, and `LICENSES/preferred/GPL-2.0`. Individual drivers and subsystems keep their upstream license headers as marked in source files.
