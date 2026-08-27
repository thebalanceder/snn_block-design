set moduleName process_post_spike_aer_Pipeline_LTP_LOOP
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
set C_modelName {process_post_spike_aer_Pipeline_LTP_LOOP}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict pre_traces { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict weight_memory { MEM_WIDTH 4 MEM_SIZE 843776 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ sext_ln353 int 21 regular  }
	{ CONNECTION_TABLE_src_size_load int 11 regular  }
	{ CONNECTION_TABLE_dst_size_load_cast3 int 11 regular  }
	{ zext_ln353 int 12 regular  }
	{ params_a_plus_val_cast int 16 regular  }
	{ params_learning_rate_val_cast int 16 regular  }
	{ learn_weight_ready int 1 regular  }
	{ post_id int 7 regular  }
	{ dst_group int 4 regular  }
	{ pre_traces int 8 regular {array 4890 { 1 3 } 1 1 } {global 0}  }
	{ weight_memory int 4 regular {array 843776 { 2 3 } 3 1 } {global 2}  }
	{ learn_bridge_valid int 1 regular {pointer 2} {global 2}  }
	{ learn_bridge_group int 4 regular {pointer 1} {global 1}  }
	{ learn_bridge_src int 7 regular {pointer 1} {global 1}  }
	{ learn_bridge_dst int 7 regular {pointer 1} {global 1}  }
	{ learn_bridge_data int 4 regular {pointer 1} {global 1}  }
	{ learn_bridge_exc int 1 regular {pointer 1} {global 1}  }
	{ learn_bridge_is_inter int 1 regular {pointer 1} {global 1}  }
	{ learn_bridge_dst_group int 4 regular {pointer 1} {global 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln353", "interface" : "wire", "bitwidth" : 21, "direction" : "READONLY"} , 
 	{ "Name" : "CONNECTION_TABLE_src_size_load", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "CONNECTION_TABLE_dst_size_load_cast3", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln353", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "params_a_plus_val_cast", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "params_learning_rate_val_cast", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "learn_weight_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "post_id", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "dst_group", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "pre_traces", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "weight_memory", "interface" : "memory", "bitwidth" : 4, "direction" : "READWRITE", "extern" : 0} , 
 	{ "Name" : "learn_bridge_valid", "interface" : "wire", "bitwidth" : 1, "direction" : "READWRITE", "extern" : 0} , 
 	{ "Name" : "learn_bridge_group", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_src", "interface" : "wire", "bitwidth" : 7, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_dst", "interface" : "wire", "bitwidth" : 7, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_data", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_exc", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_is_inter", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "learn_bridge_dst_group", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 40
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ sext_ln353 sc_in sc_lv 21 signal 0 } 
	{ CONNECTION_TABLE_src_size_load sc_in sc_lv 11 signal 1 } 
	{ CONNECTION_TABLE_dst_size_load_cast3 sc_in sc_lv 11 signal 2 } 
	{ zext_ln353 sc_in sc_lv 12 signal 3 } 
	{ params_a_plus_val_cast sc_in sc_lv 16 signal 4 } 
	{ params_learning_rate_val_cast sc_in sc_lv 16 signal 5 } 
	{ learn_weight_ready sc_in sc_lv 1 signal 6 } 
	{ post_id sc_in sc_lv 7 signal 7 } 
	{ dst_group sc_in sc_lv 4 signal 8 } 
	{ pre_traces_address0 sc_out sc_lv 13 signal 9 } 
	{ pre_traces_ce0 sc_out sc_logic 1 signal 9 } 
	{ pre_traces_q0 sc_in sc_lv 8 signal 9 } 
	{ weight_memory_address0 sc_out sc_lv 20 signal 10 } 
	{ weight_memory_ce0 sc_out sc_logic 1 signal 10 } 
	{ weight_memory_we0 sc_out sc_logic 1 signal 10 } 
	{ weight_memory_d0 sc_out sc_lv 4 signal 10 } 
	{ weight_memory_q0 sc_in sc_lv 4 signal 10 } 
	{ learn_bridge_valid_i sc_in sc_lv 1 signal 11 } 
	{ learn_bridge_valid_o sc_out sc_lv 1 signal 11 } 
	{ learn_bridge_valid_o_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ learn_bridge_group sc_out sc_lv 4 signal 12 } 
	{ learn_bridge_group_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ learn_bridge_src sc_out sc_lv 7 signal 13 } 
	{ learn_bridge_src_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ learn_bridge_dst sc_out sc_lv 7 signal 14 } 
	{ learn_bridge_dst_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ learn_bridge_data sc_out sc_lv 4 signal 15 } 
	{ learn_bridge_data_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ learn_bridge_exc sc_out sc_lv 1 signal 16 } 
	{ learn_bridge_exc_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ learn_bridge_is_inter sc_out sc_lv 1 signal 17 } 
	{ learn_bridge_is_inter_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ learn_bridge_dst_group sc_out sc_lv 4 signal 18 } 
	{ learn_bridge_dst_group_ap_vld sc_out sc_logic 1 outvld 18 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "sext_ln353", "direction": "in", "datatype": "sc_lv", "bitwidth":21, "type": "signal", "bundle":{"name": "sext_ln353", "role": "default" }} , 
 	{ "name": "CONNECTION_TABLE_src_size_load", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_src_size_load", "role": "default" }} , 
 	{ "name": "CONNECTION_TABLE_dst_size_load_cast3", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_dst_size_load_cast3", "role": "default" }} , 
 	{ "name": "zext_ln353", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "zext_ln353", "role": "default" }} , 
 	{ "name": "params_a_plus_val_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "params_a_plus_val_cast", "role": "default" }} , 
 	{ "name": "params_learning_rate_val_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "params_learning_rate_val_cast", "role": "default" }} , 
 	{ "name": "learn_weight_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_ready", "role": "default" }} , 
 	{ "name": "post_id", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "post_id", "role": "default" }} , 
 	{ "name": "dst_group", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst_group", "role": "default" }} , 
 	{ "name": "pre_traces_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "pre_traces", "role": "address0" }} , 
 	{ "name": "pre_traces_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_traces", "role": "ce0" }} , 
 	{ "name": "pre_traces_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_traces", "role": "q0" }} , 
 	{ "name": "weight_memory_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":20, "type": "signal", "bundle":{"name": "weight_memory", "role": "address0" }} , 
 	{ "name": "weight_memory_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weight_memory", "role": "ce0" }} , 
 	{ "name": "weight_memory_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weight_memory", "role": "we0" }} , 
 	{ "name": "weight_memory_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "weight_memory", "role": "d0" }} , 
 	{ "name": "weight_memory_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "weight_memory", "role": "q0" }} , 
 	{ "name": "learn_bridge_valid_i", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_bridge_valid", "role": "i" }} , 
 	{ "name": "learn_bridge_valid_o", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_bridge_valid", "role": "o" }} , 
 	{ "name": "learn_bridge_valid_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_valid", "role": "o_ap_vld" }} , 
 	{ "name": "learn_bridge_group", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_bridge_group", "role": "default" }} , 
 	{ "name": "learn_bridge_group_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_group", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_src", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "learn_bridge_src", "role": "default" }} , 
 	{ "name": "learn_bridge_src_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_src", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_dst", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "learn_bridge_dst", "role": "default" }} , 
 	{ "name": "learn_bridge_dst_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_dst", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_data", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_bridge_data", "role": "default" }} , 
 	{ "name": "learn_bridge_data_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_data", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_exc", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_bridge_exc", "role": "default" }} , 
 	{ "name": "learn_bridge_exc_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_exc", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_is_inter", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_bridge_is_inter", "role": "default" }} , 
 	{ "name": "learn_bridge_is_inter_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_is_inter", "role": "ap_vld" }} , 
 	{ "name": "learn_bridge_dst_group", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_bridge_dst_group", "role": "default" }} , 
 	{ "name": "learn_bridge_dst_group_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "learn_bridge_dst_group", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4"],
		"CDFG" : "process_post_spike_aer_Pipeline_LTP_LOOP",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2355", "EstimateLatencyMax" : "12291",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sext_ln353", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_size_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_size_load_cast3", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln353", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_a_plus_val_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_learning_rate_val_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "post_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "dst_group", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "learn_bridge_group", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_src", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_dst", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_data", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_exc", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_is_inter", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "learn_bridge_dst_group", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LTP_LOOP", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_4ns_8ns_12_3_1_U91", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_12ns_16s_28_4_1_U92", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_12s_16s_28_4_1_U93", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	process_post_spike_aer_Pipeline_LTP_LOOP {
		sext_ln353 {Type I LastRead 0 FirstWrite -1}
		CONNECTION_TABLE_src_size_load {Type I LastRead 0 FirstWrite -1}
		CONNECTION_TABLE_dst_size_load_cast3 {Type I LastRead 0 FirstWrite -1}
		zext_ln353 {Type I LastRead 0 FirstWrite -1}
		params_a_plus_val_cast {Type I LastRead 0 FirstWrite -1}
		params_learning_rate_val_cast {Type I LastRead 0 FirstWrite -1}
		learn_weight_ready {Type I LastRead 0 FirstWrite -1}
		post_id {Type I LastRead 0 FirstWrite -1}
		dst_group {Type I LastRead 0 FirstWrite -1}
		pre_traces {Type I LastRead 0 FirstWrite -1}
		weight_memory {Type IO LastRead 1 FirstWrite 12}
		learn_bridge_valid {Type IO LastRead 1 FirstWrite 1}
		learn_bridge_group {Type O LastRead -1 FirstWrite 1}
		learn_bridge_src {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 1}
		learn_bridge_data {Type O LastRead -1 FirstWrite 12}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 12}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2355", "Max" : "12291"}
	, {"Name" : "Interval", "Min" : "2355", "Max" : "12291"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln353 { ap_none {  { sext_ln353 in_data 0 21 } } }
	CONNECTION_TABLE_src_size_load { ap_none {  { CONNECTION_TABLE_src_size_load in_data 0 11 } } }
	CONNECTION_TABLE_dst_size_load_cast3 { ap_none {  { CONNECTION_TABLE_dst_size_load_cast3 in_data 0 11 } } }
	zext_ln353 { ap_none {  { zext_ln353 in_data 0 12 } } }
	params_a_plus_val_cast { ap_none {  { params_a_plus_val_cast in_data 0 16 } } }
	params_learning_rate_val_cast { ap_none {  { params_learning_rate_val_cast in_data 0 16 } } }
	learn_weight_ready { ap_none {  { learn_weight_ready in_data 0 1 } } }
	post_id { ap_none {  { post_id in_data 0 7 } } }
	dst_group { ap_none {  { dst_group in_data 0 4 } } }
	pre_traces { ap_memory {  { pre_traces_address0 mem_address 1 13 }  { pre_traces_ce0 mem_ce 1 1 }  { pre_traces_q0 mem_dout 0 8 } } }
	weight_memory { ap_memory {  { weight_memory_address0 mem_address 1 20 }  { weight_memory_ce0 mem_ce 1 1 }  { weight_memory_we0 mem_we 1 1 }  { weight_memory_d0 mem_din 1 4 }  { weight_memory_q0 mem_dout 0 4 } } }
	learn_bridge_valid { ap_ovld {  { learn_bridge_valid_i in_data 0 1 }  { learn_bridge_valid_o out_data 1 1 }  { learn_bridge_valid_o_ap_vld out_vld 1 1 } } }
	learn_bridge_group { ap_vld {  { learn_bridge_group out_data 1 4 }  { learn_bridge_group_ap_vld out_vld 1 1 } } }
	learn_bridge_src { ap_vld {  { learn_bridge_src out_data 1 7 }  { learn_bridge_src_ap_vld out_vld 1 1 } } }
	learn_bridge_dst { ap_vld {  { learn_bridge_dst out_data 1 7 }  { learn_bridge_dst_ap_vld out_vld 1 1 } } }
	learn_bridge_data { ap_vld {  { learn_bridge_data out_data 1 4 }  { learn_bridge_data_ap_vld out_vld 1 1 } } }
	learn_bridge_exc { ap_vld {  { learn_bridge_exc out_data 1 1 }  { learn_bridge_exc_ap_vld out_vld 1 1 } } }
	learn_bridge_is_inter { ap_vld {  { learn_bridge_is_inter out_data 1 1 }  { learn_bridge_is_inter_ap_vld out_vld 1 1 } } }
	learn_bridge_dst_group { ap_vld {  { learn_bridge_dst_group out_data 1 4 }  { learn_bridge_dst_group_ap_vld out_vld 1 1 } } }
}
