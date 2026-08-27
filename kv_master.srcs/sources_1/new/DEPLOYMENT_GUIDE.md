# Complete Step-by-Step Guide: KV260 SNN Deployment
# =================================================
# From Vivado Block Design to running SNN on KV260

## STEP 1: Finalize Block Design in Vivado

1. Open kv_master.xpr in Vivado 2024.2
2. Open Block Design (design_1.bd)
3. Add the wrapper:
   - Right-click -> Add Module
   - Module file: kv_master.srcs/sources_1/new/snn_top_wrapper.v
   - Module name: snn_top_wrapper
   - Connect to the same nets as snn_top_hls_0 was connected
4. In the BD, remove snn_top_hls_0 and add snn_top_wrapper_0
5. Connect the wrapper's interrupt output to zynq_ultra_ps_e_0/PL_IRQ[0]
6. Run Connection Automation for the AXI Lite interface (if not auto-done)
7. Validate the design: Diagram -> Validate Design
8. Generate Output Products: Flow -> Run Synthesis (wait for it)
   Then: File -> Export -> Export Hardware -> Include bitstream

## STEP 2: Export XSA

In Vivado Tcl Console:
  write_verilog -force ./kv_master.xdc
  export_design -format ip_catalog -transfer_mode offline
  File -> Export -> Export Hardware -> Check "Include bitstream"

This creates kv_master.xsa in the project directory.

## STEP 3: Create Petalinux Project

```bash
# Source Petalinux environment
source /opt/petalinux/2024.2/settings.sh

# Create project from XSA
petalinux-create --type project --template zynqMP --name kv_master_petalinux
cd kv_master_petalinux

# Configure with hardware
petalinux-config --get-hw-description=/path/to/kv_master
```

## STEP 4: Petalinux Configuration

```bash
petalinux-config
```

Navigate to:
- Subsystem AUTO Hardware Settings -> Advanced bootable images storage settings
  - Boot device: SD card
- Image Packaging Configuration
  - Root filesystem type: SD card
  - Check "Create SD card image"

## STEP 5: Add Device Tree Overlay

Create: project-spec/meta-user/recipes-bsp/device-tree/files/system-user.dtsi

```dts
/include/ "system.dts"

/ {
    snn_node: snn {
        compatible = "xlnx,snn-top-hls-1.0";
        reg = <0x0 0xA0000000 0x0 0x10000>;
        interrupt-parent = <&gic>;
        interrupts = <0 89 4>;
    };
};
```

## STEP 6: Build Petalinux

```bash
petalinux-build
```

This creates images/linux/ directory with:
- BOOT.bif
- boot.bin
- image.ub or Image
- rootfs.cpio.gz
- system.dtb

## STEP 7: Create BOOT.BIN

```bash
petalinux-package --boot --format BIN --fsbl ./images/linux/BOOT.bif \
    --fpga ./images/linux/kv_master.xbr --u-boot
```

Or manually create BOOT.BIN with:
```bash
# Create BOOT.bif file
cat > BOOT.bif << 'EOF'
the_ROM_image:
{
    [bootloader] ./images/linux/boot.bin
    ./images/linux/pmufw.elf
    ./images/linux/ubl.elf
}
EOF

petalinux-package --boot --fsbl ./images/linux/BOOT.bif
```

## STEP 8: Copy Files to SD Card

```bash
# Format SD card with two partitions:
#   Partition 1: FAT32 (boot)
#   Partition 2: ext4 (rootfs)

# Copy boot files to FAT32 partition
cp images/linux/BOOT.BIN /media/$USER/boot/
cp images/linux/Image       /media/$USER/boot/
cp images/linux/*.dtb       /media/$USER/boot/
cp images/linux/rootfs.cpio.gz /media/$USER/boot/

# Copy rootfs to ext4 partition
sudo cp -r /opt/petalinux/build/tmp/work/aarch64-xilinx-linux/petalinux-rootfs/... \
    /media/$USER/rootfs/
```

Or use dd for a full SD image:
```bash
dd if=images/linux/boot.bin of=/dev/mmcblk0 bs=1M seek=2 conv=fsync
dd if=images/linux/Image    of=/dev/mmcblk0 bs=1M seek=1 conv=fsync
```

## STEP 9: Boot KV260 and Test

1. Insert SD card, power on KV260
2. Connect via serial (115200 8N1) on ttyPS0
3. Login: root (no password)
4. Compile and run the SNN test:

```bash
# Cross-compile the test program on your host
aarch64-linux-gnu-gcc -O2 -static -o snn_test snn_test.c

# Copy to KV260
scp snn_test root@192.168.1.10:/opt/snn/

# On KV260:
mkdir -p /opt/snn
cd /opt/snn
./snn_test -v    # Test: read version
./snn_test -s    # Test: read status
./snn_test -c    # Configure with defaults
./snn_test -r    # Run inference
./snn_test -r -t 500 -m 1  # Run with custom params
./snn_test -r -w weights.bin  # Run with loaded weights
```

## Register Map Reference

| Offset  | Register       | Access  | Description                    |
|---------|----------------|---------|--------------------------------|
| 0x0000  | CTRL           | R/W     | ap_start, ap_done, ap_idle, ap_ready |
| 0x0004  | GIER           | R/W     | Global Interrupt Enable        |
| 0x0008  | IP_IER         | R/W     | IP Interrupt Enable            |
| 0x000C  | IP_ISR         | R/W     | IP Interrupt Status            |
| 0x0010  | ctrl_reg       | R/W     | Control register               |
| 0x0018  | config_reg     | R/W     | Configuration register         |
| 0x0020  | mode_reg       | R/W     | Operating mode                 |
| 0x0028  | time_steps_reg | R/W     | Simulation time steps          |
| 0x0030  | learning_params_1 | R/W  | Learning param 1               |
| 0x0034  | learning_params_2 | R/W  | Learning param 2               |
| 0x0038  | learning_params_3 | R/W  | Learning param 3               |
| 0x003C  | learning_params_4 | R/W  | Learning param 4               |
| 0x0040  | learning_params_5 | R/W  | Learning param 5               |
| 0x0048  | encoder_config_1 | R/W  | Encoder config 1               |
| 0x004C  | encoder_config_2 | R/W  | Encoder config 2               |
| 0x0050  | encoder_config_3 | R/W  | Encoder config 3               |
| 0x0058  | status_reg     | R       | SNN status                     |
| 0x005C  | status_reg_ctrl | R/W   | Status register control        |
| 0x0068  | spike_count_reg | R     | Spike count                    |
| 0x006C  | spike_count_reg_ctrl | R/W | Spike count control (reset) |
| 0x0078  | weight_sum_reg | R       | Weight sum                     |
| 0x007C  | weight_sum_reg_ctrl | R/W | Weight sum control (reset) |
| 0x0088  | version_reg    | R       | IP version                     |
| 0x008C  | version_reg_ctrl | R/W  | Version control                |
| 0x0098  | reward_signal  | W       | Reward signal input            |

## Troubleshooting

### SNN not responding (version read = 0)
- Check that the bitstream is loaded correctly
- Verify the base address 0xA0000000 is correct in your BD
- Check that the AXI SMC address assignment is correct

### Interrupt not firing
- The interrupt line must be connected in the BD: snn_top_hls/interrupt -> zynq_ultra_ps_e/PL_IRQ[0]
- Check GIC configuration in Petalinux
- Verify interrupts are enabled: snn_irq_enable()

### Timeout waiting for completion
- Check that AP_START is being written correctly
- Verify time_steps is reasonable (not too large)
- Check if the SNN is actually running (AP_IDLE should be 0 when running)
