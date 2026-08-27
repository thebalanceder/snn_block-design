#!/bin/bash
# Automated Petalinux Build Script for KV260 SNN
# 
# Usage: ./build_petalinux.sh /path/to/kv_master.xsa
#
# Prerequisites:
#   - Petalinux 2024.2 installed
#   - XSA exported from Vivado

set -e

XSA_PATH="${1:?Usage: $0 <path-to-kv_master.xsa>}"
PROJECT_NAME="kv_master_petalinux"
PROJECT_DIR="/mnt/c/Users/USER-PC/kv_master/${PROJECT_NAME}"

echo "=== KV260 SNN Petalinux Build ==="
echo "XSA: $XSA_PATH"
echo "Project: $PROJECT_DIR"

# Source Petalinux environment
if [ -f /opt/petalinux/2024.2/settings.sh ]; then
    source /opt/petalinux/2024.2/settings.sh
elif [ -f /opt/pkg/petalinux/2024.2/settings.sh ]; then
    source /opt/pkg/petalinux/2024.2/settings.sh
else
    echo "ERROR: Petalinux not found. Please source settings.sh manually."
    exit 1
fi

# Create project if it doesn't exist
if [ ! -d "$PROJECT_DIR" ]; then
    echo "[1/6] Creating Petalinux project..."
    petalinux-create --type project --template zynqMP --name "$PROJECT_NAME"
fi

cd "$PROJECT_DIR"

# Configure with hardware
echo "[2/6] Configuring with hardware description..."
petalinux-config --get-hw-description="$(dirname "$XSA_PATH")" --oldconfig

# Apply default configuration
echo "[3/6] Applying default configuration..."
petalinux-config --get-hw-description="$(dirname "$XSA_PATH")"

# Build
echo "[4/6] Building Petalinux..."
petalinux-build

# Package boot files
echo "[5/6] Packaging boot files..."
petalinux-package --boot --fsbl ./images/linux/BOOT.bif \
    --fpga ./images/linux/${PROJECT_NAME}.xbr \
    --u-boot

# Build SNN test application
echo "[6/6] Building SNN test application..."
if [ -f "/mnt/c/Users/USER-PC/kv_master/kv_master.srcs/sources_1/new/snn_test.c" ]; then
    CROSS_COMPILE=aarch64-linux-gnu- \
    make -C /mnt/c/Users/USER-PC/kv_master/kv_master.srcs/sources_1/new \
        CROSS_COMPILE=aarch64-linux-gnu- all-arm64
    echo "SNN test binary: snn_test (aarch64)"
fi

echo ""
echo "=== Build Complete ==="
echo "Output files:"
echo "  BOOT.BIN:    $PROJECT_DIR/images/linux/BOOT.BIN"
echo "  Image:       $PROJECT_DIR/images/linux/Image"
echo "  *.dtb:       $PROJECT_DIR/images/linux/"
echo "  rootfs.cpio.gz: $PROJECT_DIR/images/linux/"
echo "  snn_test:    /mnt/c/Users/USER-PC/kv_master/kv_master.srcs/sources_1/new/snn_test"
echo ""
echo "To flash to SD card:"
echo "  dd if=$PROJECT_DIR/images/linux/BOOT.BIN of=/dev/mmcblk0 bs=1M seek=2 conv=fsync"
echo "  dd if=$PROJECT_DIR/images/linux/Image of=/dev/mmcblk0 bs=1M seek=1 conv=fsync"
echo ""
echo "On KV260:"
echo "  ./snn_test -v    # Test connection"
echo "  ./snn_test -r    # Run SNN"
