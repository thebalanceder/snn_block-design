# Vivado GUI Walkthrough: Running add_snn_wrapper_to_bd.tcl
#
# Follow these steps to add the SNN wrapper to your Block Design.

# ============================================================================
# STEP 1: Open the Project
# ============================================================================
# 1. Open Vivado 2024.2
# 2. Click "Open Project"
# 3. Navigate to: C:\Users\USER-PC\kv_master\
# 4. Select: kv_master.xpr
# 5. Click "Open"
# 6. Wait for the project to load (may take 30-60 seconds)

# ============================================================================
# STEP 2: Open the TCL Console
# ============================================================================
# 1. In the Vivado menu bar, go to View -> Tcl Console
# 2. The console panel should appear at the bottom
# 3. Confirm you see the prompt: Tcl Console>

# ============================================================================
# STEP 3: Navigate to the Project Directory
# ============================================================================
# Type this in the Tcl Console and press Enter:
#   cd C:/Users/USER-PC/kv_master
#
# This changes the working directory so the script can find its files.

# ============================================================================
# STEP 4: Run the Script
# ============================================================================
# Type this in the Tcl Console and press Enter:
#   source add_snn_wrapper_to_bd.tcl
#
# The script will:
#   1. Open the project and BD
#   2. Create the PL_IRQ[0] port
#   3. Add the snn_top_wrapper module
#   4. Connect all signals
#   5. Assign address 0xA0000000
#   6. Validate the design
#   7. Save the BD
#
# Wait for the script to finish. You should see output like:
#   ==========================================
#     SNN Wrapper Added to Block Design
#   ==========================================

# ============================================================================
# STEP 5: Open the Block Design in GUI
# ============================================================================
# 1. In the Flow Navigator (left panel), expand "OPENED DESIGN"
# 2. Click on "design_1" under "Block Designs"
# 3. The BD canvas should open showing your design
#
# You should now see:
#   - zynq_ultra_ps_e_0 (Zynq PS)
#   - axi_smc (SmartConnect)
#   - rst_ps8_0_99M (Reset block)
#   - snn_top_wrapper_0 (NEW - your SNN wrapper)
#   - PL_IRQ[0] port (NEW - output port)
#
# Connections to verify:
#   - zynq_ultra_ps_e_0/M_AXI_HPM0_FPD  ->  axi_smc/S00_AXI
#   - axi_smc/M00_AXI  ->  snn_top_wrapper_0/s_axi_ctrl
#   - zynq_ultra_ps_e_0/pl_clk0  ->  snn_top_wrapper_0/ap_clk
#   - rst_ps8_0_99M/peripheral_aresetn  ->  snn_top_wrapper_0/ap_rst_n
#   - snn_top_wrapper_0/interrupt  ->  PL_IRQ[0]

# ============================================================================
# STEP 6: Check for DRC Errors
# ============================================================================
# 1. In the Flow Navigator, click "RUN SYNTHESIS" (hammer icon)
# 2. If you see DRC errors, click "Validate Design" (checkmark icon) at top
#    of the BD canvas
# 3. Check the Messages window for any errors
#
# Common DRC warnings you can ignore:
#   [BD 41-237] FREQ_HZ mismatch — this is expected, ignore
#   [BD 41-238] Missing clock property — ignore
#
# If you see [BD 41-50] or [BD 41-595] errors, stop and let me know.

# ============================================================================
# STEP 7: Generate Output Products
# ============================================================================
# Type in Tcl Console:
#   generate_target all [get_ips]
#
# Or click: Flow -> Run Synthesis -> Set Output Products -> Generate

# ============================================================================
# STEP 8: Run Synthesis
# ============================================================================
# Type in Tcl Console:
#   synth_design
#
# Or click: Flow -> Run Synthesis (hammer icon)
# This may take 5-15 minutes.

# ============================================================================
# STEP 9: Export Hardware
# ============================================================================
# When synthesis completes:
# 1. Click: File -> Export -> Export Hardware
# 2. Check "Include bitstream" (optional, for full XSA)
# 3. Click "OK"
# 4. When prompted, click "OK" to launch MERGE step
# 5. This creates: kv_master.xsa
#
# Save the path to kv_master.xsa — you'll need it for Petalinux.

# ============================================================================
# STEP 10: Create Petalinux Project (Future)
# ============================================================================
# Once you have the .xsa, run:
#   petalinux-create --type project --template zynq --name kv_master_petalinux
#   cd kv_master_petalinux
#   petalinux-config --get-hw-description=/path/to/kv_master
#
# Then follow the deployment guide at:
#   kv_master.srcs/sources_1/new/DEPLOYMENT_GUIDE.md

# ============================================================================
# TROUBLESHOOTING
# ============================================================================
#
# If you see "Could not find module snn_top_wrapper":
#   1. Check that snn_top_wrapper.v exists at:
#      C:\Users\USER-PC\kv_master\kv_master.srcs\sources_1\new\snn_top_wrapper.v
#   2. Check that hls_rtl folder exists with snn_top_hls.v
#   3. Re-run the script
#
# If you see DRC errors about unconnected ports:
#   1. Click "Validate Design" in the BD toolbar
#   2. Check the Messages window for details
#   3. Some warnings are expected and can be ignored
#
# If the BD won't open:
#   1. Close Vivado
#   2. Delete the .backup folder in kv_master.srcs/sources_1/bd/design_1/
#   3. Reopen the project
#   4. Re-run the script
#
# If TCL console shows "command not found":
#   1. Make sure you're in the correct directory (Step 3)
#   2. Try: cd C:/Users/USER-PC/kv_master
#   3. Then re-run: source add_snn_wrapper_to_bd.tcl
