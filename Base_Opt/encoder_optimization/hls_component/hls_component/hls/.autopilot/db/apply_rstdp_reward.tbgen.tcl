set moduleName apply_rstdp_reward
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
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
set C_modelName {apply_rstdp_reward}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict CONNECTION_TABLE_src_size { MEM_WIDTH 11 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict pre_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict post_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict weight_memory { MEM_WIDTH 4 MEM_SIZE 843776 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ reward_signal int 8 regular  }
	{ params_rstdp_enable_val int 1 regular  }
	{ params_reward_scale_val int 16 regular  }
	{ learn_weight_ready int 1 regular  }
	{ CONNECTION_TABLE_src_size int 11 regular {array 8 { 1 } 1 1 } {global 0}  }
	{ pre_eligibility int 8 regular {array 4890 { 1 3 } 1 1 } {global 0}  }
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
	{ "Name" : "reward_signal", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "params_rstdp_enable_val", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "params_reward_scale_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "learn_weight_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "CONNECTION_TABLE_src_size", "interface" : "memory", "bitwidth" : 11, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "pre_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY", "extern" : 0} , 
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
set portNum 43
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ reward_signal sc_in sc_lv 8 signal 0 } 
	{ params_rstdp_enable_val sc_in sc_lv 1 signal 1 } 
	{ params_reward_scale_val sc_in sc_lv 16 signal 2 } 
	{ learn_weight_ready sc_in sc_lv 1 signal 3 } 
	{ CONNECTION_TABLE_src_size_address0 sc_out sc_lv 3 signal 4 } 
	{ CONNECTION_TABLE_src_size_ce0 sc_out sc_logic 1 signal 4 } 
	{ CONNECTION_TABLE_src_size_q0 sc_in sc_lv 11 signal 4 } 
	{ pre_eligibility_address0 sc_out sc_lv 13 signal 5 } 
	{ pre_eligibility_ce0 sc_out sc_logic 1 signal 5 } 
	{ pre_eligibility_q0 sc_in sc_lv 8 signal 5 } 
	{ post_eligibility_address0 sc_out sc_lv 13 signal 6 } 
	{ post_eligibility_ce0 sc_out sc_logic 1 signal 6 } 
	{ post_eligibility_q0 sc_in sc_lv 8 signal 6 } 
	{ weight_memory_address0 sc_out sc_lv 20 signal 7 } 
	{ weight_memory_ce0 sc_out sc_logic 1 signal 7 } 
	{ weight_memory_we0 sc_out sc_logic 1 signal 7 } 
	{ weight_memory_d0 sc_out sc_lv 4 signal 7 } 
	{ weight_memory_address1 sc_out sc_lv 20 signal 7 } 
	{ weight_memory_ce1 sc_out sc_logic 1 signal 7 } 
	{ weight_memory_q1 sc_in sc_lv 4 signal 7 } 
	{ learn_bridge_valid_i sc_in sc_lv 1 signal 8 } 
	{ learn_bridge_valid_o sc_out sc_lv 1 signal 8 } 
	{ learn_bridge_valid_o_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ learn_bridge_group sc_out sc_lv 4 signal 9 } 
	{ learn_bridge_group_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ learn_bridge_src sc_out sc_lv 7 signal 10 } 
	{ learn_bridge_src_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ learn_bridge_dst sc_out sc_lv 7 signal 11 } 
	{ learn_bridge_dst_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ learn_bridge_data sc_out sc_lv 4 signal 12 } 
	{ learn_bridge_data_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ learn_bridge_exc sc_out sc_lv 1 signal 13 } 
	{ learn_bridge_exc_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ learn_bridge_is_inter sc_out sc_lv 1 signal 14 } 
	{ learn_bridge_is_inter_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ learn_bridge_dst_group sc_out sc_lv 4 signal 15 } 
	{ learn_bridge_dst_group_ap_vld sc_out sc_logic 1 outvld 15 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "reward_signal", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "reward_signal", "role": "default" }} , 
 	{ "name": "params_rstdp_enable_val", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "params_rstdp_enable_val", "role": "default" }} , 
 	{ "name": "params_reward_scale_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "params_reward_scale_val", "role": "default" }} , 
 	{ "name": "learn_weight_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_ready", "role": "default" }} , 
 	{ "name": "CONNECTION_TABLE_src_size_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_src_size", "role": "address0" }} , 
 	{ "name": "CONNECTION_TABLE_src_size_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_src_size", "role": "ce0" }} , 
 	{ "name": "CONNECTION_TABLE_src_size_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "CONNECTION_TABLE_src_size", "role": "q0" }} , 
 	{ "name": "pre_eligibility_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "address0" }} , 
 	{ "name": "pre_eligibility_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "ce0" }} , 
 	{ "name": "pre_eligibility_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "q0" }} , 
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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "10", "11"],
		"CDFG" : "apply_rstdp_reward",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "8503321",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "reward_signal", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_rstdp_enable_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_reward_scale_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_weight_offset", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pre_eligibility", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "post_eligibility", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "weight_memory", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_valid", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_src", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_src", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_dst", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_data", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_data", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_exc", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_exc", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_is_inter", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "5", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]}],
		"Loop" : [
			{"Name" : "RSTDP_OUTER", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "RSTDP_CONN_LOOP", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_src_id_start_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_weight_offset_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_dst_size_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_dst_id_start_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Parent" : "0", "Child" : ["6", "7", "8", "9"],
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
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.mul_8s_8s_16_3_1_U129", "Parent" : "5"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.sparsemux_9_3_7_1_1_U130", "Parent" : "5"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.mul_7s_16s_23_3_1_U131", "Parent" : "5"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.flow_control_loop_pipe_sequential_init_U", "Parent" : "5"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_2_1_1_U156", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_11ns_10ns_20ns_21_4_1_U157", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	apply_rstdp_reward {
		reward_signal {Type I LastRead 0 FirstWrite -1}
		params_rstdp_enable_val {Type I LastRead 0 FirstWrite -1}
		params_reward_scale_val {Type I LastRead 0 FirstWrite -1}
		learn_weight_ready {Type I LastRead 0 FirstWrite -1}
		CONNECTION_TABLE_src_size {Type I LastRead 1 FirstWrite -1}
		CONNECTION_TABLE_src_id_start {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_weight_offset {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_size {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_id_start {Type I LastRead -1 FirstWrite -1}
		pre_eligibility {Type I LastRead 3 FirstWrite -1}
		post_eligibility {Type I LastRead 0 FirstWrite -1}
		weight_memory {Type IO LastRead 2 FirstWrite 5}
		learn_bridge_valid {Type IO LastRead 1 FirstWrite 1}
		learn_bridge_group {Type O LastRead -1 FirstWrite 1}
		learn_bridge_src {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 1}
		learn_bridge_data {Type O LastRead -1 FirstWrite 5}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 5}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}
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
	{"Name" : "Latency", "Min" : "1", "Max" : "8503321"}
	, {"Name" : "Interval", "Min" : "1", "Max" : "8503321"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	reward_signal { ap_none {  { reward_signal in_data 0 8 } } }
	params_rstdp_enable_val { ap_none {  { params_rstdp_enable_val in_data 0 1 } } }
	params_reward_scale_val { ap_none {  { params_reward_scale_val in_data 0 16 } } }
	learn_weight_ready { ap_none {  { learn_weight_ready in_data 0 1 } } }
	CONNECTION_TABLE_src_size { ap_memory {  { CONNECTION_TABLE_src_size_address0 mem_address 1 3 }  { CONNECTION_TABLE_src_size_ce0 mem_ce 1 1 }  { CONNECTION_TABLE_src_size_q0 mem_dout 0 11 } } }
	pre_eligibility { ap_memory {  { pre_eligibility_address0 mem_address 1 13 }  { pre_eligibility_ce0 mem_ce 1 1 }  { pre_eligibility_q0 mem_dout 0 8 } } }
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
