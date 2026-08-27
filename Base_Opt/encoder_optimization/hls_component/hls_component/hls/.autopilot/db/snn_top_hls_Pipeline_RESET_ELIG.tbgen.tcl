set moduleName snn_top_hls_Pipeline_RESET_ELIG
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
set C_modelName {snn_top_hls_Pipeline_RESET_ELIG}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict pre_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict post_eligibility { MEM_WIDTH 8 MEM_SIZE 4890 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ pre_eligibility int 8 regular {array 4890 { 3 0 } 0 1 } {global 1}  }
	{ post_eligibility int 8 regular {array 4890 { 3 0 } 0 1 } {global 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "pre_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "post_eligibility", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 14
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ pre_eligibility_address1 sc_out sc_lv 13 signal 0 } 
	{ pre_eligibility_ce1 sc_out sc_logic 1 signal 0 } 
	{ pre_eligibility_we1 sc_out sc_logic 1 signal 0 } 
	{ pre_eligibility_d1 sc_out sc_lv 8 signal 0 } 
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
 	{ "name": "pre_eligibility_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "address1" }} , 
 	{ "name": "pre_eligibility_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "ce1" }} , 
 	{ "name": "pre_eligibility_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "we1" }} , 
 	{ "name": "pre_eligibility_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "pre_eligibility", "role": "d1" }} , 
 	{ "name": "post_eligibility_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "post_eligibility", "role": "address1" }} , 
 	{ "name": "post_eligibility_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "ce1" }} , 
 	{ "name": "post_eligibility_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "post_eligibility", "role": "we1" }} , 
 	{ "name": "post_eligibility_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "post_eligibility", "role": "d1" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "snn_top_hls_Pipeline_RESET_ELIG",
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
			{"Name" : "pre_eligibility", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "RESET_ELIG", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	snn_top_hls_Pipeline_RESET_ELIG {
		pre_eligibility {Type O LastRead -1 FirstWrite 0}
		post_eligibility {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4892", "Max" : "4892"}
	, {"Name" : "Interval", "Min" : "4892", "Max" : "4892"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	pre_eligibility { ap_memory {  { pre_eligibility_address1 MemPortADDR2 1 13 }  { pre_eligibility_ce1 MemPortCE2 1 1 }  { pre_eligibility_we1 MemPortWE2 1 1 }  { pre_eligibility_d1 MemPortDIN2 1 8 } } }
	post_eligibility { ap_memory {  { post_eligibility_address1 MemPortADDR2 1 13 }  { post_eligibility_ce1 MemPortCE2 1 1 }  { post_eligibility_we1 MemPortWE2 1 1 }  { post_eligibility_d1 MemPortDIN2 1 8 } } }
}
