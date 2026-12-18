#!/usr/bin/env bash
# Take the stock Cuttlefish images Harmonia keeps (kernel, vendor ramdisk and
# the vendor-owned partitions) into vendor/google/cuttlefish/images, where
# BoardConfig.mk's BOARD_PREBUILT_*IMAGE point.
#
# usage: extract-files.sh <dir with stock images, e.g. cvd fetch output>
set -euo pipefail
DEVICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP="$(cd "$DEVICE_DIR/../../.." && pwd)"
STOCK="$(cd "${1:?usage: extract-files.sh <stock image dir>}" && pwd)"
DEST="$TOP/vendor/google/cuttlefish/images"
LPUNPACK="${LPUNPACK:-$TOP/.build/host/bin/lpunpack}"

IMAGES="boot vendor_boot"
SUPER_IMAGES="vendor odm vendor_dlkm odm_dlkm system_dlkm"

rm -rf "$DEST"
mkdir -p "$DEST"
for img in $IMAGES; do
	cp --sparse=always "$STOCK/$img.img" "$DEST/$img.img"
done

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"$LPUNPACK" --slot=0 "$STOCK/super.img" "$tmp"
for img in $SUPER_IMAGES; do
	mv "$tmp/${img}_a.img" "$DEST/$img.img"
done
ls -la "$DEST"
