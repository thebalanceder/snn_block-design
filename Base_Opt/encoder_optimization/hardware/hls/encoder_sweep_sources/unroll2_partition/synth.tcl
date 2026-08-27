open_project -reset {C:/hls_encoder_sweep/unroll2_partition}
file mkdir {C:/hls_encoder_sweep/unroll2_partition/src}
file mkdir {C:/hls_encoder_sweep/unroll2_partition/include}
file copy -force {C:/Users/96898/Desktop/Event-Driven-Spiking-Neural-Network-Accelerator-for-FPGA-unroll-array-partition/hardware/hls/src/snn_top_hls.cpp} {C:/hls_encoder_sweep/unroll2_partition/src/snn_top_hls.cpp}
foreach h [glob -nocomplain {C:/Users/96898/Desktop/Event-Driven-Spiking-Neural-Network-Accelerator-for-FPGA-unroll-array-partition/hardware/hls/include/*.h}] { file copy -force $h {C:/hls_encoder_sweep/unroll2_partition/include} }
foreach h [glob -nocomplain {C:/Users/96898/Desktop/Event-Driven-Spiking-Neural-Network-Accelerator-for-FPGA-unroll-array-partition/config/generated/*.h}] { file copy -force $h {C:/hls_encoder_sweep/unroll2_partition/include} }
set_top snn_top_hls
add_files {C:/hls_encoder_sweep/unroll2_partition/src/snn_top_hls.cpp}
cd {C:/hls_encoder_sweep}
open_solution -reset solution1 -flow_target vivado
set_part {xc7z020clg400-1}
create_clock -period 10 -name default
csynth_design
exit
