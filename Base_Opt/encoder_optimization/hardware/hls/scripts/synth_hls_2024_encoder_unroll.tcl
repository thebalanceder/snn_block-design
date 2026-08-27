open_project -reset hls_output_encoder_unroll
set_top snn_top_hls
add_files src/snn_top_hls.cpp
open_solution -reset solution1 -flow_target vivado
set_part {xc7z020clg400-1}
create_clock -period 10 -name default
csynth_design
exit
