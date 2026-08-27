# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_ctrl {
ctrl_reg { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 16
	offset_end 23
}
config_reg { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 24
	offset_end 31
}
mode_reg { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 32
	offset_end 39
}
time_steps_reg { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 40
	offset_end 47
}
learning_params { 
	dir I
	width 144
	depth 1
	mode ap_none
	offset 48
	offset_end 71
}
encoder_config { 
	dir I
	width 80
	depth 1
	mode ap_none
	offset 72
	offset_end 87
}
status_reg { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 88
	offset_end 95
}
spike_count_reg { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 104
	offset_end 111
}
weight_sum_reg { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 120
	offset_end 127
}
version_reg { 
	dir O
	width 32
	depth 1
	mode ap_vld
	offset 136
	offset_end 143
}
reward_signal { 
	dir I
	width 8
	depth 1
	mode ap_none
	offset 152
	offset_end 159
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
interrupt {
}
}
dict set axilite_register_dict ctrl $port_ctrl


