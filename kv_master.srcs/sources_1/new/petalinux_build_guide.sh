# Petalinux Project Creation Script for KV260 SNN
# Run this from the kv_master directory after exporting the XSA
#
# Usage:
#   source /opt/Xilinx/Vitis_HLS/2024.2/settings64.sh
#   source /opt/Xilinx/Settings2024.2.sh
#   petalinux-create --type project --template zynqMP --name kv_master_petalinux
#   cd kv_master_petalinux
#   petalinux-config --get-hw-description=<path_to_xsa>
#
# Then configure and build:
#   petalinux-config                    # Interactive config
#   petalinux-build                    # Build everything
#   petalinux-package --boot --fsbl ./build/debug/fsbl/xboot.elf \
#                       --fpga ./build/images/linux/kv_master.xbr \
#                       --u-boot                               # Create BOOT.BIN
#   cp images/linux/*.xma boot/   # Copy kernel image
#   cp images/linux/*.dtb boot/   # Copy device tree
#   cp images/linux/Image boot/   # Copy kernel
#   cp images/linux/rootfs.cpio.gz boot/  # Copy rootfs
#
# Then flash to SD card:
#   dd if=BOOT.BIN of=/dev/mmcblk0 bs=1M seek=2 conv=fsync
#   dd if=Image of=/dev/mmcblk0 bs=1M seek=... conv=fsync

# Step 1: Export Hardware from Vivado
# In Vivado Tcl Console:
#   write_verilog -force ./kv_master.xdc
#   export_design -format ip_catalog -transfer_mode offline
#   File -> Export -> Export Hardware -> Include bitstream

# Step 2: Create Petalinux Project
#   petalinux-create --type project --template zynqMP --name kv_master_petalinux
#   cd kv_master_petalinux

# Step 3: Configure with Hardware Description
#   petalinux-config --get-hw-description=/path/to/exported_xsa

# Step 4: Enable required components
#   petalinux-config
#     -> Image Packaging Configuration
#       -> Root filesystem type: SD card
#       -> SD card raw image settings: enable
#     -> Subsystem AUTO Hardware Settings
#       -> Advanced bootable images storage settings
#         -> Boot device: SD
#     -> Filesystem packages
#       -> misc -> busybox -> bb-sysinfo (optional)
#       -> development -> gcc, g++, make (for compiling drivers)

# Step 5: Add SNN device tree overlay
# Create components/yocto/layers/meta-custom/recipes-kernel/device-tree/files/kv_master-snn.dtsi
# with:
#   / {
#       snn_device {
#           compatible = "xlnx,snn-top-hls-1.0";
#           reg = <0x0 0xA0000000 0x0 0x10000>;
#       };
#   };
# Then add to system-user.dtsi:
#   /dts-v1/;
#   /plugin/;
#   &snn_device { };

# Step 6: Build
#   petalinux-build

# Step 7: Package
#   petalinux-package --boot --fsbl ./images/linux/BOOT.bif
#   # Create BOOT.bif:
#   # the_ROM_image:
#   # {
#   #   [bootloader] ./images/linux/BOOT.bif
#   #   ./images/linux/pmufw.elf
#   #   ./images/linux/ubl.elf
#   #   ./images/linux/pmuboot.elf
#   # }

# Step 8: Flash to SD
#   dd if=BOOT.BIN of=/dev/sdX bs=1M seek=2 conv=fsync
#   dd if=Image of=/dev/sdX bs=1M seek=... conv=fsync

# Step 9: On KV260, run the SNN
#   mkdir -p /opt/snn
#   cp snn_test /opt/snn/
#   cd /opt/snn
#   ./snn_test -v    # Test connection
#   ./snn_test -r   # Run inference
