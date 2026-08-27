set moduleName snn_top_hls_Pipeline_ENCODER_LOOP
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 22
set C_modelName {snn_top_hls_Pipeline_ENCODER_LOOP}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict p_ZL13encoder_frame_0 { MEM_WIDTH 8 MEM_SIZE 392 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict p_ZL17encoder_phase_acc_0 { MEM_WIDTH 16 MEM_SIZE 784 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict p_ZL13encoder_frame_1 { MEM_WIDTH 8 MEM_SIZE 392 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict p_ZL17encoder_phase_acc_1 { MEM_WIDTH 16 MEM_SIZE 784 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ encoder_spike_counter_flag_2 int 1 regular  }
	{ encoder_spike_counter_new_2 int 32 regular  }
	{ encoder_spike_counter_loc_2 int 32 regular  }
	{ encoder_config_num_channels int 16 regular  }
	{ encoder_config_delta_decay int 16 regular  }
	{ encoder_config_delta_threshold int 16 regular  }
	{ encoder_spikes int 41 regular {fifo 1 volatile }  }
	{ time_r int 11 regular  }
	{ encoder_config_default_weight int 8 regular  }
	{ empty int 4 regular  }
	{ encoder_spike_counter_flag_3_out int 1 regular {pointer 1}  }
	{ encoder_spike_counter_new_3_out int 32 regular {pointer 1}  }
	{ encoder_spike_counter_loc_3_out int 32 regular {pointer 1}  }
	{ p_ZL13encoder_frame_0 int 8 regular {array 392 { 1 3 } 1 1 } {global 0}  }
	{ p_ZL17encoder_phase_acc_0 int 16 regular {array 392 { 1 0 } 1 1 } {global 2}  }
	{ p_ZL13encoder_frame_1 int 8 regular {array 392 { 1 3 } 1 1 } {global 0}  }
	{ p_ZL17encoder_phase_acc_1 int 16 regular {array 392 { 1 0 } 1 1 } {global 2}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "encoder_spike_counter_flag_2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_spike_counter_new_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_spike_counter_loc_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_config_num_channels", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_config_delta_decay", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_config_delta_threshold", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_spikes", "interface" : "fifo", "bitwidth" : 41, "direction" : "WRITEONLY"} , 
 	{ "Name" : "time_r", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_config_default_weight", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "encoder_spike_counter_flag_3_out", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "encoder_spike_counter_new_3_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "encoder_spike_counter_loc_3_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_ZL13encoder_frame_0", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "p_ZL17encoder_phase_acc_0", "interface" : "memory", "bitwidth" : 16, "direction" : "READWRITE", "extern" : 0} , 
 	{ "Name" : "p_ZL13encoder_frame_1", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "p_ZL17encoder_phase_acc_1", "interface" : "memory", "bitwidth" : 16, "direction" : "READWRITE", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 44
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ encoder_spikes_din sc_out sc_lv 41 signal 6 } 
	{ encoder_spikes_full_n sc_in sc_logic 1 signal 6 } 
	{ encoder_spikes_write sc_out sc_logic 1 signal 6 } 
	{ encoder_spike_counter_flag_2 sc_in sc_lv 1 signal 0 } 
	{ encoder_spike_counter_new_2 sc_in sc_lv 32 signal 1 } 
	{ encoder_spike_counter_loc_2 sc_in sc_lv 32 signal 2 } 
	{ encoder_config_num_channels sc_in sc_lv 16 signal 3 } 
	{ encoder_config_delta_decay sc_in sc_lv 16 signal 4 } 
	{ encoder_config_delta_threshold sc_in sc_lv 16 signal 5 } 
	{ time_r sc_in sc_lv 11 signal 7 } 
	{ encoder_config_default_weight sc_in sc_lv 8 signal 8 } 
	{ empty sc_in sc_lv 4 signal 9 } 
	{ encoder_spike_counter_flag_3_out sc_out sc_lv 1 signal 10 } 
	{ encoder_spike_counter_flag_3_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ encoder_spike_counter_new_3_out sc_out sc_lv 32 signal 11 } 
	{ encoder_spike_counter_new_3_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ encoder_spike_counter_loc_3_out sc_out sc_lv 32 signal 12 } 
	{ encoder_spike_counter_loc_3_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ p_ZL13encoder_frame_0_address0 sc_out sc_lv 9 signal 13 } 
	{ p_ZL13encoder_frame_0_ce0 sc_out sc_logic 1 signal 13 } 
	{ p_ZL13encoder_frame_0_q0 sc_in sc_lv 8 signal 13 } 
	{ p_ZL17encoder_phase_acc_0_address0 sc_out sc_lv 9 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_ce0 sc_out sc_logic 1 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_q0 sc_in sc_lv 16 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_address1 sc_out sc_lv 9 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_ce1 sc_out sc_logic 1 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_we1 sc_out sc_logic 1 signal 14 } 
	{ p_ZL17encoder_phase_acc_0_d1 sc_out sc_lv 16 signal 14 } 
	{ p_ZL13encoder_frame_1_address0 sc_out sc_lv 9 signal 15 } 
	{ p_ZL13encoder_frame_1_ce0 sc_out sc_logic 1 signal 15 } 
	{ p_ZL13encoder_frame_1_q0 sc_in sc_lv 8 signal 15 } 
	{ p_ZL17encoder_phase_acc_1_address0 sc_out sc_lv 9 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_ce0 sc_out sc_logic 1 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_q0 sc_in sc_lv 16 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_address1 sc_out sc_lv 9 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_ce1 sc_out sc_logic 1 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_we1 sc_out sc_logic 1 signal 16 } 
	{ p_ZL17encoder_phase_acc_1_d1 sc_out sc_lv 16 signal 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "encoder_spikes_din", "direction": "out", "datatype": "sc_lv", "bitwidth":41, "type": "signal", "bundle":{"name": "encoder_spikes", "role": "din" }} , 
 	{ "name": "encoder_spikes_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "encoder_spikes", "role": "full_n" }} , 
 	{ "name": "encoder_spikes_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "encoder_spikes", "role": "write" }} , 
 	{ "name": "encoder_spike_counter_flag_2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "encoder_spike_counter_flag_2", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_new_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "encoder_spike_counter_new_2", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_loc_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "encoder_spike_counter_loc_2", "role": "default" }} , 
 	{ "name": "encoder_config_num_channels", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "encoder_config_num_channels", "role": "default" }} , 
 	{ "name": "encoder_config_delta_decay", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "encoder_config_delta_decay", "role": "default" }} , 
 	{ "name": "encoder_config_delta_threshold", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "encoder_config_delta_threshold", "role": "default" }} , 
 	{ "name": "time_r", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "time_r", "role": "default" }} , 
 	{ "name": "encoder_config_default_weight", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "encoder_config_default_weight", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_flag_3_out", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "encoder_spike_counter_flag_3_out", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_flag_3_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "encoder_spike_counter_flag_3_out", "role": "ap_vld" }} , 
 	{ "name": "encoder_spike_counter_new_3_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "encoder_spike_counter_new_3_out", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_new_3_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "encoder_spike_counter_new_3_out", "role": "ap_vld" }} , 
 	{ "name": "encoder_spike_counter_loc_3_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "encoder_spike_counter_loc_3_out", "role": "default" }} , 
 	{ "name": "encoder_spike_counter_loc_3_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "encoder_spike_counter_loc_3_out", "role": "ap_vld" }} , 
 	{ "name": "p_ZL13encoder_frame_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_0", "role": "address0" }} , 
 	{ "name": "p_ZL13encoder_frame_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_0", "role": "ce0" }} , 
 	{ "name": "p_ZL13encoder_frame_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_0", "role": "q0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "address0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "ce0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "q0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "address1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "ce1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "we1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_0_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_0", "role": "d1" }} , 
 	{ "name": "p_ZL13encoder_frame_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_1", "role": "address0" }} , 
 	{ "name": "p_ZL13encoder_frame_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_1", "role": "ce0" }} , 
 	{ "name": "p_ZL13encoder_frame_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_ZL13encoder_frame_1", "role": "q0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "address0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "ce0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "q0" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "address1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "ce1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "we1" }} , 
 	{ "name": "p_ZL17encoder_phase_acc_1_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_ZL17encoder_phase_acc_1", "role": "d1" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "snn_top_hls_Pipeline_ENCODER_LOOP",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "788", "EstimateLatencyMax" : "788",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "1",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "encoder_spike_counter_flag_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_spike_counter_new_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_spike_counter_loc_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_config_num_channels", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_config_delta_decay", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_config_delta_threshold", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_spikes", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "encoder_spikes_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "time_r", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_config_default_weight", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_spike_counter_flag_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "encoder_spike_counter_new_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "encoder_spike_counter_loc_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_ZL13encoder_frame_0", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "p_ZL17encoder_phase_acc_0", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "p_ZL13encoder_frame_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "p_ZL17encoder_phase_acc_1", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "ENCODER_LOOP", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	snn_top_hls_Pipeline_ENCODER_LOOP {
		encoder_spike_counter_flag_2 {Type I LastRead 0 FirstWrite -1}
		encoder_spike_counter_new_2 {Type I LastRead 0 FirstWrite -1}
		encoder_spike_counter_loc_2 {Type I LastRead 0 FirstWrite -1}
		encoder_config_num_channels {Type I LastRead 0 FirstWrite -1}
		encoder_config_delta_decay {Type I LastRead 0 FirstWrite -1}
		encoder_config_delta_threshold {Type I LastRead 0 FirstWrite -1}
		encoder_spikes {Type O LastRead 3 FirstWrite 2}
		time_r {Type I LastRead 0 FirstWrite -1}
		encoder_config_default_weight {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		encoder_spike_counter_flag_3_out {Type O LastRead -1 FirstWrite 2}
		encoder_spike_counter_new_3_out {Type O LastRead -1 FirstWrite 2}
		encoder_spike_counter_loc_3_out {Type O LastRead -1 FirstWrite 2}
		p_ZL13encoder_frame_0 {Type I LastRead 0 FirstWrite -1}
		p_ZL17encoder_phase_acc_0 {Type IO LastRead 0 FirstWrite 1}
		p_ZL13encoder_frame_1 {Type I LastRead 0 FirstWrite -1}
		p_ZL17encoder_phase_acc_1 {Type IO LastRead 0 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "788", "Max" : "788"}
	, {"Name" : "Interval", "Min" : "788", "Max" : "788"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	encoder_spike_counter_flag_2 { ap_none {  { encoder_spike_counter_flag_2 in_data 0 1 } } }
	encoder_spike_counter_new_2 { ap_none {  { encoder_spike_counter_new_2 in_data 0 32 } } }
	encoder_spike_counter_loc_2 { ap_none {  { encoder_spike_counter_loc_2 in_data 0 32 } } }
	encoder_config_num_channels { ap_none {  { encoder_config_num_channels in_data 0 16 } } }
	encoder_config_delta_decay { ap_none {  { encoder_config_delta_decay in_data 0 16 } } }
	encoder_config_delta_threshold { ap_none {  { encoder_config_delta_threshold in_data 0 16 } } }
	encoder_spikes { ap_fifo {  { encoder_spikes_din fifo_data_in 1 41 }  { encoder_spikes_full_n fifo_status 0 1 }  { encoder_spikes_write fifo_port_we 1 1 } } }
	time_r { ap_none {  { time_r in_data 0 11 } } }
	encoder_config_default_weight { ap_none {  { encoder_config_default_weight in_data 0 8 } } }
	empty { ap_none {  { empty in_data 0 4 } } }
	encoder_spike_counter_flag_3_out { ap_vld {  { encoder_spike_counter_flag_3_out out_data 1 1 }  { encoder_spike_counter_flag_3_out_ap_vld out_vld 1 1 } } }
	encoder_spike_counter_new_3_out { ap_vld {  { encoder_spike_counter_new_3_out out_data 1 32 }  { encoder_spike_counter_new_3_out_ap_vld out_vld 1 1 } } }
	encoder_spike_counter_loc_3_out { ap_vld {  { encoder_spike_counter_loc_3_out out_data 1 32 }  { encoder_spike_counter_loc_3_out_ap_vld out_vld 1 1 } } }
	p_ZL13encoder_frame_0 { ap_memory {  { p_ZL13encoder_frame_0_address0 mem_address 1 9 }  { p_ZL13encoder_frame_0_ce0 mem_ce 1 1 }  { p_ZL13encoder_frame_0_q0 mem_dout 0 8 } } }
	p_ZL17encoder_phase_acc_0 { ap_memory {  { p_ZL17encoder_phase_acc_0_address0 mem_address 1 9 }  { p_ZL17encoder_phase_acc_0_ce0 mem_ce 1 1 }  { p_ZL17encoder_phase_acc_0_q0 mem_dout 0 16 }  { p_ZL17encoder_phase_acc_0_address1 MemPortADDR2 1 9 }  { p_ZL17encoder_phase_acc_0_ce1 MemPortCE2 1 1 }  { p_ZL17encoder_phase_acc_0_we1 MemPortWE2 1 1 }  { p_ZL17encoder_phase_acc_0_d1 MemPortDIN2 1 16 } } }
	p_ZL13encoder_frame_1 { ap_memory {  { p_ZL13encoder_frame_1_address0 mem_address 1 9 }  { p_ZL13encoder_frame_1_ce0 mem_ce 1 1 }  { p_ZL13encoder_frame_1_q0 mem_dout 0 8 } } }
	p_ZL17encoder_phase_acc_1 { ap_memory {  { p_ZL17encoder_phase_acc_1_address0 mem_address 1 9 }  { p_ZL17encoder_phase_acc_1_ce0 mem_ce 1 1 }  { p_ZL17encoder_phase_acc_1_q0 mem_dout 0 16 }  { p_ZL17encoder_phase_acc_1_address1 MemPortADDR2 1 9 }  { p_ZL17encoder_phase_acc_1_ce1 MemPortCE2 1 1 }  { p_ZL17encoder_phase_acc_1_we1 MemPortWE2 1 1 }  { p_ZL17encoder_phase_acc_1_d1 MemPortDIN2 1 16 } } }
}
