set moduleName apply_rstdp_reward_Pipeline_RSTDP_INNER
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
set C_modelName {apply_rstdp_reward_Pipeline_RSTDP_INNER}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict post_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict weight_memory { MEM_WIDTH 4 MEM_SIZE 843776 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ add_ln452 int 21 regular  }
	{ add_ln441_1 int 21 regular  }
	{ CONNECTION_TABLE_dst_id_start_load int 13 regular  }
	{ pre_elig_cast int 8 regular  }
	{ shift_sel int 2 regular  }
	{ sext_ln437 int 16 regular  }
	{ empty_80 int 1 regular  }
	{ learn_weight_ready int 1 regular  }
	{ pre_id int 7 regular  }
	{ src_group int 4 regular  }
	{ empty int 2 regular  }
	{ post_eligibility int 8 regular {array 4890 { 1 3 } 1 1 } {global 0}  }
	{ weight_memory int 4 regular {array 843776 { 0 1 } 3 1 } {global 2}  }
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
	{ "Name" : "add_ln452", "interface" : "wire", "bitwidth" : 21, "direction" : "READONLY"} , 
 	{ "Name" : "add_ln441_1", "interface" : "wire", "bitwidth" : 21, "direction" : "READONLY"} , 
 	{ "Name" : "CONNECTION_TABLE_dst_id_start_load", "interface" : "wire", "bitwidth" : 13, "direction" : "READONLY"} , 
 	{ "Name" : "pre_elig_cast", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "shift_sel", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "sext_ln437", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "empty_80", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "learn_weight_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "pre_id", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "src_group", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "post_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY", "extern" : 0} , 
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
set portNum 44
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ add_ln452 sc_in sc_lv 21 signal 0 } 
	{ add_ln441_1 sc_in sc_lv 21 signal 1 } 
	{ CONNECTION_TABLE_dst_id_start_load sc_in sc_lv 13 signal 2 } 
	{ pre_elig_cast sc_in sc_lv 8 signal 3 } 
	{ shift_sel sc_in sc_lv 2 signal 4 } 
	{ sext_ln437 sc_in sc_lv 16 signal 5 } 
	{ empty_80 sc_in sc_lv 1 signal 6 } 
	{ learn_weight_ready sc_in sc_lv 1 signal 7 } 
	{ pre_id sc_in sc_lv 7 signal 8 } 
	{ src_group sc_in sc_lv 4 signal 9 } 
	{ empty sc_in sc_lv 2 signal 10 } 
	{ post_eligibility_address0 sc_out sc_lv 13 signal 11 } 
	{ post_eligibility_ce0 sc_out sc_logic 1 signal 11 } 
	{ post_eligibility_q0 sc_in sc_lv 8 signal 11 } 
	{ weight_memory_address0 sc_out sc_lv 20 signal 12 } 
	{ weight_memory_ce0 sc_out sc_logic 1 signal 12 } 
	{ weight_memory_we0 sc_out sc_logic 1 signal 12 } 
	{ weight_memory_d0 sc_out sc_lv 4 signal 12 } 
	{ weight_memory_address1 sc_out sc_lv 20 signal 12 } 
	{ weight_memory_ce1 sc_out sc_logic 1 signal 12 } 
	{ weight_memory_q1 sc_in sc_lv 4 signal 12 } 
	{ learn_bridge_valid_i sc_in sc_lv 1 signal 13 } 
	{ learn_bridge_valid_o sc_out sc_lv 1 signal 13 } 
	{ learn_bridge_valid_o_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ learn_bridge_group sc_out sc_lv 4 signal 14 } 
	{ learn_bridge_group_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ learn_bridge_src sc_out sc_lv 7 signal 15 } 
	{ learn_bridge_src_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ learn_bridge_dst sc_out sc_lv 7 signal 16 } 
	{ learn_bridge_dst_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ learn_bridge_data sc_out sc_lv 4 signal 17 } 
	{ learn_bridge_data_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ learn_bridge_exc sc_out sc_lv 1 signal 18 } 
	{ learn_bridge_exc_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ learn_bridge_is_inter sc_out sc_lv 1 signal 19 } 
	{ learn_bridge_is_inter_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ learn_bridge_dst_group sc_out sc_lv 4 signal 20 } 
	{ learn_bridge_dst_group_ap_vld sc_out sc_logic 1 outvld 20 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "add_ln452", "direction": "in", "datatype": "sc_lv", "bitwidth":21, "type": "signal", "bundle":{"name": "add_ln452", "role": "default" }} , 
 	{ "name": "add_ln441_1", "direction": "in", "datatype": "sc_lv", "bitwidth":21, "type": "signal", "bundle":{"name": "add_ln441_1", "role": "default" }} , 
 	{ "name": "CONNECTION_TABLE_dst_id_start_load", "direction": "in", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_dst_id_start_load", "role": "default" }} , 
 	{ "name": "pre_elig_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_elig_cast", "role": "default" }} , 
 	{ "name": "shift_sel", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "shift_sel", "role": "default" }} , 
 	{ "name": "sext_ln437", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "sext_ln437", "role": "default" }} , 
 	{ "name": "empty_80", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "empty_80", "role": "default" }} , 
 	{ "name": "learn_weight_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_ready", "role": "default" }} , 
 	{ "name": "pre_id", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "pre_id", "role": "default" }} , 
 	{ "name": "src_group", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "src_group", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "post_eligibility_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "post_eligibility", "role": "address0" }} , 
 	{ "name": "post_eligibility_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "ce0" }} , 
 	{ "name": "post_eligibility_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "post_eligibility", "role": "q0" }} , 
 	{ "name": "weight_memory_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":20, "type": "signal", "bundle":{"name": "weight_memory", "role": "address0" }} , 
 	{ "name": "weight_memory_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weight_memory", "role": "ce0" }} , 
 	{ "name": "weight_memory_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weight_memory", "role": "we0" }} , 
 	{ "name": "weight_memory_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "weight_memory", "role": "d0" }} , 
 	{ "name": "weight_memory_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":20, "type": "signal", "bundle":{"name": "weight_memory", "role": "address1" }} , 
 	{ "name": "weight_memory_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weight_memory", "role": "ce1" }} , 
 	{ "name": "weight_memory_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "weight_memory", "role": "q1" }} , 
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
		"CDFG" : "apply_rstdp_reward_Pipeline_RSTDP_INNER",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "17", "EstimateLatencyMax" : "1031",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "add_ln452", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln441_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_id_start_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_elig_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "shift_sel", "Type" : "None", "Direction" : "I"},
			{"Name" : "sext_ln437", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty_80", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "src_group", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "I"},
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
			{"Name" : "RSTDP_INNER", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter6", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter6", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_8s_8s_16_3_1_U129", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_3_7_1_1_U130", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_7s_16s_23_3_1_U131", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	apply_rstdp_reward_Pipeline_RSTDP_INNER {
		add_ln452 {Type I LastRead 0 FirstWrite -1}
		add_ln441_1 {Type I LastRead 0 FirstWrite -1}
		CONNECTION_TABLE_dst_id_start_load {Type I LastRead 0 FirstWrite -1}
		pre_elig_cast {Type I LastRead 0 FirstWrite -1}
		shift_sel {Type I LastRead 0 FirstWrite -1}
		sext_ln437 {Type I LastRead 0 FirstWrite -1}
		empty_80 {Type I LastRead 0 FirstWrite -1}
		learn_weight_ready {Type I LastRead 0 FirstWrite -1}
		pre_id {Type I LastRead 0 FirstWrite -1}
		src_group {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		post_eligibility {Type I LastRead 0 FirstWrite -1}
		weight_memory {Type IO LastRead 2 FirstWrite 5}
		learn_bridge_valid {Type IO LastRead 1 FirstWrite 1}
		learn_bridge_group {Type O LastRead -1 FirstWrite 1}
		learn_bridge_src {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 1}
		learn_bridge_data {Type O LastRead -1 FirstWrite 5}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 5}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "17", "Max" : "1031"}
	, {"Name" : "Interval", "Min" : "17", "Max" : "1031"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	add_ln452 { ap_none {  { add_ln452 in_data 0 21 } } }
	add_ln441_1 { ap_none {  { add_ln441_1 in_data 0 21 } } }
	CONNECTION_TABLE_dst_id_start_load { ap_none {  { CONNECTION_TABLE_dst_id_start_load in_data 0 13 } } }
	pre_elig_cast { ap_none {  { pre_elig_cast in_data 0 8 } } }
	shift_sel { ap_none {  { shift_sel in_data 0 2 } } }
	sext_ln437 { ap_none {  { sext_ln437 in_data 0 16 } } }
	empty_80 { ap_none {  { empty_80 in_data 0 1 } } }
	learn_weight_ready { ap_none {  { learn_weight_ready in_data 0 1 } } }
	pre_id { ap_none {  { pre_id in_data 0 7 } } }
	src_group { ap_none {  { src_group in_data 0 4 } } }
	empty { ap_none {  { empty in_data 0 2 } } }
	post_eligibility { ap_memory {  { post_eligibility_address0 mem_address 1 13 }  { post_eligibility_ce0 mem_ce 1 1 }  { post_eligibility_q0 mem_dout 0 8 } } }
	weight_memory { ap_memory {  { weight_memory_address0 mem_address 1 20 }  { weight_memory_ce0 mem_ce 1 1 }  { weight_memory_we0 mem_we 1 1 }  { weight_memory_d0 mem_din 1 4 }  { weight_memory_address1 MemPortADDR2 1 20 }  { weight_memory_ce1 MemPortCE2 1 1 }  { weight_memory_q1 MemPortDOUT2 0 4 } } }
	learn_bridge_valid { ap_ovld {  { learn_bridge_valid_i in_data 0 1 }  { learn_bridge_valid_o out_data 1 1 }  { learn_bridge_valid_o_ap_vld out_vld 1 1 } } }
	learn_bridge_group { ap_vld {  { learn_bridge_group out_data 1 4 }  { learn_bridge_group_ap_vld out_vld 1 1 } } }
	learn_bridge_src { ap_vld {  { learn_bridge_src out_data 1 7 }  { learn_bridge_src_ap_vld out_vld 1 1 } } }
	learn_bridge_dst { ap_vld {  { learn_bridge_dst out_data 1 7 }  { learn_bridge_dst_ap_vld out_vld 1 1 } } }
	learn_bridge_data { ap_vld {  { learn_bridge_data out_data 1 4 }  { learn_bridge_data_ap_vld out_vld 1 1 } } }
	learn_bridge_exc { ap_vld {  { learn_bridge_exc out_data 1 1 }  { learn_bridge_exc_ap_vld out_vld 1 1 } } }
	learn_bridge_is_inter { ap_vld {  { learn_bridge_is_inter out_data 1 1 }  { learn_bridge_is_inter_ap_vld out_vld 1 1 } } }
	learn_bridge_dst_group { ap_vld {  { learn_bridge_dst_group out_data 1 4 }  { learn_bridge_dst_group_ap_vld out_vld 1 1 } } }
}
