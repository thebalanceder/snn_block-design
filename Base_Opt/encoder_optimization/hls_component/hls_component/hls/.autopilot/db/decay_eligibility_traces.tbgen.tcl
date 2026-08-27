set moduleName decay_eligibility_traces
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
set C_modelName {decay_eligibility_traces}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict pre_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict post_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ pre_eligibility int 8 regular {array 4890 { 1 0 } 1 1 } {global 2}  }
	{ post_eligibility int 8 regular {array 4890 { 1 0 } 1 1 } {global 2}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "pre_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "READWRITE", "extern" : 0} , 
 	{ "Name" : "post_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "READWRITE", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 20
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ pre_eligibility_address0 sc_out sc_lv 13 signal 0 } 
	{ pre_eligibility_ce0 sc_out sc_logic 1 signal 0 } 
	{ pre_eligibility_q0 sc_in sc_lv 8 signal 0 } 
	{ pre_eligibility_address1 sc_out sc_lv 13 signal 0 } 
	{ pre_eligibility_ce1 sc_out sc_logic 1 signal 0 } 
	{ pre_eligibility_we1 sc_out sc_logic 1 signal 0 } 
	{ pre_eligibility_d1 sc_out sc_lv 8 signal 0 } 
	{ post_eligibility_address0 sc_out sc_lv 13 signal 1 } 
	{ post_eligibility_ce0 sc_out sc_logic 1 signal 1 } 
	{ post_eligibility_q0 sc_in sc_lv 8 signal 1 } 
	{ post_eligibility_address1 sc_out sc_lv 13 signal 1 } 
	{ post_eligibility_ce1 sc_out sc_logic 1 signal 1 } 
	{ post_eligibility_we1 sc_out sc_logic 1 signal 1 } 
	{ post_eligibility_d1 sc_out sc_lv 8 signal 1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "pre_eligibility_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "address0" }} , 
 	{ "name": "pre_eligibility_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "ce0" }} , 
 	{ "name": "pre_eligibility_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "q0" }} , 
 	{ "name": "pre_eligibility_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "address1" }} , 
 	{ "name": "pre_eligibility_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "ce1" }} , 
 	{ "name": "pre_eligibility_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "we1" }} , 
 	{ "name": "pre_eligibility_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "d1" }} , 
 	{ "name": "post_eligibility_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "post_eligibility", "role": "address0" }} , 
 	{ "name": "post_eligibility_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "ce0" }} , 
 	{ "name": "post_eligibility_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "post_eligibility", "role": "q0" }} , 
 	{ "name": "post_eligibility_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "post_eligibility", "role": "address1" }} , 
 	{ "name": "post_eligibility_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "ce1" }} , 
 	{ "name": "post_eligibility_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "we1" }} , 
 	{ "name": "post_eligibility_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "post_eligibility", "role": "d1" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3"],
		"CDFG" : "decay_eligibility_traces",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4893", "EstimateLatencyMax" : "4893",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "pre_eligibility", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16", "Port" : "pre_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22", "Port" : "post_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "decay_eligibility_traces_Pipeline_DECAY_PRE",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4892", "EstimateLatencyMax" : "4892",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "pre_eligibility", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "DECAY_PRE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22", "Parent" : "0", "Child" : ["4"],
		"CDFG" : "decay_eligibility_traces_Pipeline_DECAY_POST",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4892", "EstimateLatencyMax" : "4892",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "DECAY_POST", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"}]}


set ArgLastReadFirstWriteLatency {
	decay_eligibility_traces {
		pre_eligibility {Type IO LastRead 0 FirstWrite 1}
		post_eligibility {Type IO LastRead 0 FirstWrite 1}}
	decay_eligibility_traces_Pipeline_DECAY_PRE {
		pre_eligibility {Type IO LastRead 0 FirstWrite 1}}
	decay_eligibility_traces_Pipeline_DECAY_POST {
		post_eligibility {Type IO LastRead 0 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4893", "Max" : "4893"}
	, {"Name" : "Interval", "Min" : "4893", "Max" : "4893"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	pre_eligibility { ap_memory {  { pre_eligibility_address0 mem_address 1 13 }  { pre_eligibility_ce0 mem_ce 1 1 }  { pre_eligibility_q0 mem_dout 0 8 }  { pre_eligibility_address1 MemPortADDR2 1 13 }  { pre_eligibility_ce1 MemPortCE2 1 1 }  { pre_eligibility_we1 MemPortWE2 1 1 }  { pre_eligibility_d1 MemPortDIN2 1 8 } } }
	post_eligibility { ap_memory {  { post_eligibility_address0 mem_address 1 13 }  { post_eligibility_ce0 mem_ce 1 1 }  { post_eligibility_q0 mem_dout 0 8 }  { post_eligibility_address1 MemPortADDR2 1 13 }  { post_eligibility_ce1 MemPortCE2 1 1 }  { post_eligibility_we1 MemPortWE2 1 1 }  { post_eligibility_d1 MemPortDIN2 1 8 } } }
}
