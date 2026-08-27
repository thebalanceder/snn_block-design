set moduleName snn_top_hls
set isTopModule 1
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
set C_modelName {snn_top_hls}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ ctrl_reg int 32 regular {axi_slave 0}  }
	{ config_reg int 32 regular {axi_slave 0}  }
	{ mode_reg int 32 regular {axi_slave 0}  }
	{ time_steps_reg int 32 regular {axi_slave 0}  }
	{ learning_params int 144 regular {axi_slave 0}  }
	{ encoder_config int 80 regular {axi_slave 0}  }
	{ status_reg int 32 regular {axi_slave 1}  }
	{ spike_count_reg int 32 regular {axi_slave 1}  }
	{ weight_sum_reg int 32 regular {axi_slave 1}  }
	{ version_reg int 32 regular {axi_slave 1}  }
	{ s_axis_spikes_V_data_V int 32 regular {axi_s 0 volatile  { s_axis_spikes Data } }  }
	{ s_axis_spikes_V_keep_V int 4 regular {axi_s 0 volatile  { s_axis_spikes Keep } }  }
	{ s_axis_spikes_V_strb_V int 4 regular {axi_s 0 volatile  { s_axis_spikes Strb } }  }
	{ s_axis_spikes_V_user_V int 1 regular {axi_s 0 volatile  { s_axis_spikes User } }  }
	{ s_axis_spikes_V_last_V int 1 regular {axi_s 0 volatile  { s_axis_spikes Last } }  }
	{ s_axis_spikes_V_id_V int 1 regular {axi_s 0 volatile  { s_axis_spikes ID } }  }
	{ s_axis_spikes_V_dest_V int 1 regular {axi_s 0 volatile  { s_axis_spikes Dest } }  }
	{ s_axis_data_V_data_V int 32 regular {axi_s 0 volatile  { s_axis_data Data } }  }
	{ s_axis_data_V_keep_V int 4 regular {axi_s 0 volatile  { s_axis_data Keep } }  }
	{ s_axis_data_V_strb_V int 4 regular {axi_s 0 volatile  { s_axis_data Strb } }  }
	{ s_axis_data_V_user_V int 1 regular {axi_s 0 volatile  { s_axis_data User } }  }
	{ s_axis_data_V_last_V int 1 regular {axi_s 0 volatile  { s_axis_data Last } }  }
	{ s_axis_data_V_id_V int 1 regular {axi_s 0 volatile  { s_axis_data ID } }  }
	{ s_axis_data_V_dest_V int 1 regular {axi_s 0 volatile  { s_axis_data Dest } }  }
	{ s_axis_weights_V_data_V int 32 regular {axi_s 0 volatile  { s_axis_weights Data } }  }
	{ s_axis_weights_V_keep_V int 4 regular {axi_s 0 volatile  { s_axis_weights Keep } }  }
	{ s_axis_weights_V_strb_V int 4 regular {axi_s 0 volatile  { s_axis_weights Strb } }  }
	{ s_axis_weights_V_user_V int 1 regular {axi_s 0 volatile  { s_axis_weights User } }  }
	{ s_axis_weights_V_last_V int 1 regular {axi_s 0 volatile  { s_axis_weights Last } }  }
	{ s_axis_weights_V_id_V int 1 regular {axi_s 0 volatile  { s_axis_weights ID } }  }
	{ s_axis_weights_V_dest_V int 1 regular {axi_s 0 volatile  { s_axis_weights Dest } }  }
	{ m_axis_spikes_V_data_V int 32 regular {axi_s 1 volatile  { m_axis_spikes Data } }  }
	{ m_axis_spikes_V_keep_V int 4 regular {axi_s 1 volatile  { m_axis_spikes Keep } }  }
	{ m_axis_spikes_V_strb_V int 4 regular {axi_s 1 volatile  { m_axis_spikes Strb } }  }
	{ m_axis_spikes_V_user_V int 1 regular {axi_s 1 volatile  { m_axis_spikes User } }  }
	{ m_axis_spikes_V_last_V int 1 regular {axi_s 1 volatile  { m_axis_spikes Last } }  }
	{ m_axis_spikes_V_id_V int 1 regular {axi_s 1 volatile  { m_axis_spikes ID } }  }
	{ m_axis_spikes_V_dest_V int 1 regular {axi_s 1 volatile  { m_axis_spikes Dest } }  }
	{ m_axis_weights_V_data_V int 32 regular {axi_s 1 volatile  { m_axis_weights Data } }  }
	{ m_axis_weights_V_keep_V int 4 regular {axi_s 1 volatile  { m_axis_weights Keep } }  }
	{ m_axis_weights_V_strb_V int 4 regular {axi_s 1 volatile  { m_axis_weights Strb } }  }
	{ m_axis_weights_V_user_V int 1 regular {axi_s 1 volatile  { m_axis_weights User } }  }
	{ m_axis_weights_V_last_V int 1 regular {axi_s 1 volatile  { m_axis_weights Last } }  }
	{ m_axis_weights_V_id_V int 1 regular {axi_s 1 volatile  { m_axis_weights ID } }  }
	{ m_axis_weights_V_dest_V int 1 regular {axi_s 1 volatile  { m_axis_weights Dest } }  }
	{ reward_signal int 8 regular {axi_slave 0}  }
	{ spike_in_valid int 1 regular {pointer 1}  }
	{ spike_in_neuron_id int 11 regular {pointer 1}  }
	{ spike_in_weight int 8 regular {pointer 1}  }
	{ spike_in_ready int 1 regular  }
	{ spike_out_valid int 1 regular  }
	{ spike_out_neuron_id int 11 regular  }
	{ spike_out_weight int 8 regular  }
	{ spike_out_ready int 1 regular {pointer 1}  }
	{ learn_weight_valid int 1 regular {pointer 1}  }
	{ learn_weight_group int 4 regular {pointer 1}  }
	{ learn_weight_src int 7 regular {pointer 1}  }
	{ learn_weight_dst int 7 regular {pointer 1}  }
	{ learn_weight_data int 8 regular {pointer 1}  }
	{ learn_weight_exc int 1 regular {pointer 1}  }
	{ learn_weight_is_inter int 1 regular {pointer 1}  }
	{ learn_weight_dst_group int 4 regular {pointer 1}  }
	{ learn_weight_fanout_idx int 4 regular {pointer 1}  }
	{ learn_weight_ready int 1 regular  }
	{ snn_enable int 1 regular {pointer 1}  }
	{ snn_reset int 1 regular {pointer 1}  }
	{ threshold_out int 16 regular {pointer 1}  }
	{ leak_rate_out int 16 regular {pointer 1}  }
	{ snn_ready int 1 regular  }
	{ snn_busy int 1 regular  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "ctrl_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":23}} , 
 	{ "Name" : "config_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":24}, "offset_end" : {"in":31}} , 
 	{ "Name" : "mode_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":32}, "offset_end" : {"in":39}} , 
 	{ "Name" : "time_steps_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":40}, "offset_end" : {"in":47}} , 
 	{ "Name" : "learning_params", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 144, "direction" : "READONLY", "offset" : {"in":48}, "offset_end" : {"in":71}} , 
 	{ "Name" : "encoder_config", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 80, "direction" : "READONLY", "offset" : {"in":72}, "offset_end" : {"in":87}} , 
 	{ "Name" : "status_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":88}, "offset_end" : {"out":95}} , 
 	{ "Name" : "spike_count_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":104}, "offset_end" : {"out":111}} , 
 	{ "Name" : "weight_sum_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":120}, "offset_end" : {"out":127}} , 
 	{ "Name" : "version_reg", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":136}, "offset_end" : {"out":143}} , 
 	{ "Name" : "s_axis_spikes_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_keep_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_strb_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_spikes_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_keep_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_strb_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_data_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_keep_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_strb_V", "interface" : "axis", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s_axis_weights_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "m_axis_spikes_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_keep_V", "interface" : "axis", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_strb_V", "interface" : "axis", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_spikes_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_data_V", "interface" : "axis", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_keep_V", "interface" : "axis", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_strb_V", "interface" : "axis", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "m_axis_weights_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "reward_signal", "interface" : "axi_slave", "bundle":"ctrl","type":"ap_none","bitwidth" : 8, "direction" : "READONLY", "offset" : {"in":152}, "offset_end" : {"in":159}} , 
 	{ "Name" : "spike_in_valid", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spike_in_neuron_id", "interface" : "wire", "bitwidth" : 11, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spike_in_weight", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spike_in_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "spike_out_valid", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "spike_out_neuron_id", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "spike_out_weight", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "spike_out_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_valid", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_group", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_src", "interface" : "wire", "bitwidth" : 7, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_dst", "interface" : "wire", "bitwidth" : 7, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_data", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_exc", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_is_inter", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_dst_group", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_fanout_idx", "interface" : "wire", "bitwidth" : 4, "direction" : "WRITEONLY"} , 
 	{ "Name" : "learn_weight_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "snn_enable", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "snn_reset", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "threshold_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "leak_rate_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "snn_ready", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "snn_busy", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 89
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ s_axis_spikes_TDATA sc_in sc_lv 32 signal 10 } 
	{ s_axis_spikes_TVALID sc_in sc_logic 1 invld 16 } 
	{ s_axis_spikes_TREADY sc_out sc_logic 1 inacc 16 } 
	{ s_axis_spikes_TKEEP sc_in sc_lv 4 signal 11 } 
	{ s_axis_spikes_TSTRB sc_in sc_lv 4 signal 12 } 
	{ s_axis_spikes_TUSER sc_in sc_lv 1 signal 13 } 
	{ s_axis_spikes_TLAST sc_in sc_lv 1 signal 14 } 
	{ s_axis_spikes_TID sc_in sc_lv 1 signal 15 } 
	{ s_axis_spikes_TDEST sc_in sc_lv 1 signal 16 } 
	{ s_axis_data_TDATA sc_in sc_lv 32 signal 17 } 
	{ s_axis_data_TVALID sc_in sc_logic 1 invld 23 } 
	{ s_axis_data_TREADY sc_out sc_logic 1 inacc 23 } 
	{ s_axis_data_TKEEP sc_in sc_lv 4 signal 18 } 
	{ s_axis_data_TSTRB sc_in sc_lv 4 signal 19 } 
	{ s_axis_data_TUSER sc_in sc_lv 1 signal 20 } 
	{ s_axis_data_TLAST sc_in sc_lv 1 signal 21 } 
	{ s_axis_data_TID sc_in sc_lv 1 signal 22 } 
	{ s_axis_data_TDEST sc_in sc_lv 1 signal 23 } 
	{ s_axis_weights_TDATA sc_in sc_lv 32 signal 24 } 
	{ s_axis_weights_TVALID sc_in sc_logic 1 invld 30 } 
	{ s_axis_weights_TREADY sc_out sc_logic 1 inacc 30 } 
	{ s_axis_weights_TKEEP sc_in sc_lv 4 signal 25 } 
	{ s_axis_weights_TSTRB sc_in sc_lv 4 signal 26 } 
	{ s_axis_weights_TUSER sc_in sc_lv 1 signal 27 } 
	{ s_axis_weights_TLAST sc_in sc_lv 1 signal 28 } 
	{ s_axis_weights_TID sc_in sc_lv 1 signal 29 } 
	{ s_axis_weights_TDEST sc_in sc_lv 1 signal 30 } 
	{ m_axis_spikes_TDATA sc_out sc_lv 32 signal 31 } 
	{ m_axis_spikes_TVALID sc_out sc_logic 1 outvld 37 } 
	{ m_axis_spikes_TREADY sc_in sc_logic 1 outacc 37 } 
	{ m_axis_spikes_TKEEP sc_out sc_lv 4 signal 32 } 
	{ m_axis_spikes_TSTRB sc_out sc_lv 4 signal 33 } 
	{ m_axis_spikes_TUSER sc_out sc_lv 1 signal 34 } 
	{ m_axis_spikes_TLAST sc_out sc_lv 1 signal 35 } 
	{ m_axis_spikes_TID sc_out sc_lv 1 signal 36 } 
	{ m_axis_spikes_TDEST sc_out sc_lv 1 signal 37 } 
	{ m_axis_weights_TDATA sc_out sc_lv 32 signal 38 } 
	{ m_axis_weights_TVALID sc_out sc_logic 1 outvld 44 } 
	{ m_axis_weights_TREADY sc_in sc_logic 1 outacc 44 } 
	{ m_axis_weights_TKEEP sc_out sc_lv 4 signal 39 } 
	{ m_axis_weights_TSTRB sc_out sc_lv 4 signal 40 } 
	{ m_axis_weights_TUSER sc_out sc_lv 1 signal 41 } 
	{ m_axis_weights_TLAST sc_out sc_lv 1 signal 42 } 
	{ m_axis_weights_TID sc_out sc_lv 1 signal 43 } 
	{ m_axis_weights_TDEST sc_out sc_lv 1 signal 44 } 
	{ spike_in_valid sc_out sc_lv 1 signal 46 } 
	{ spike_in_neuron_id sc_out sc_lv 11 signal 47 } 
	{ spike_in_weight sc_out sc_lv 8 signal 48 } 
	{ spike_in_ready sc_in sc_lv 1 signal 49 } 
	{ spike_out_valid sc_in sc_lv 1 signal 50 } 
	{ spike_out_neuron_id sc_in sc_lv 11 signal 51 } 
	{ spike_out_weight sc_in sc_lv 8 signal 52 } 
	{ spike_out_ready sc_out sc_lv 1 signal 53 } 
	{ learn_weight_valid sc_out sc_lv 1 signal 54 } 
	{ learn_weight_group sc_out sc_lv 4 signal 55 } 
	{ learn_weight_src sc_out sc_lv 7 signal 56 } 
	{ learn_weight_dst sc_out sc_lv 7 signal 57 } 
	{ learn_weight_data sc_out sc_lv 8 signal 58 } 
	{ learn_weight_exc sc_out sc_lv 1 signal 59 } 
	{ learn_weight_is_inter sc_out sc_lv 1 signal 60 } 
	{ learn_weight_dst_group sc_out sc_lv 4 signal 61 } 
	{ learn_weight_fanout_idx sc_out sc_lv 4 signal 62 } 
	{ learn_weight_ready sc_in sc_lv 1 signal 63 } 
	{ snn_enable sc_out sc_lv 1 signal 64 } 
	{ snn_reset sc_out sc_lv 1 signal 65 } 
	{ threshold_out sc_out sc_lv 16 signal 66 } 
	{ leak_rate_out sc_out sc_lv 16 signal 67 } 
	{ snn_ready sc_in sc_lv 1 signal 68 } 
	{ snn_busy sc_in sc_lv 1 signal 69 } 
	{ s_axi_ctrl_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_AWADDR sc_in sc_lv 8 signal -1 } 
	{ s_axi_ctrl_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_ctrl_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_ctrl_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_ARADDR sc_in sc_lv 8 signal -1 } 
	{ s_axi_ctrl_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_ctrl_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_ctrl_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_ctrl_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_ctrl_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "ctrl", "role": "AWADDR" },"address":[{"name":"snn_top_hls","role":"start","value":"0","valid_bit":"0"},{"name":"snn_top_hls","role":"continue","value":"0","valid_bit":"4"},{"name":"snn_top_hls","role":"auto_start","value":"0","valid_bit":"7"},{"name":"ctrl_reg","role":"data","value":"16"},{"name":"config_reg","role":"data","value":"24"},{"name":"mode_reg","role":"data","value":"32"},{"name":"time_steps_reg","role":"data","value":"40"},{"name":"learning_params","role":"data","value":"48"},{"name":"encoder_config","role":"data","value":"72"},{"name":"reward_signal","role":"data","value":"152"}] },
	{ "name": "s_axi_ctrl_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWVALID" } },
	{ "name": "s_axi_ctrl_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "AWREADY" } },
	{ "name": "s_axi_ctrl_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WVALID" } },
	{ "name": "s_axi_ctrl_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "WREADY" } },
	{ "name": "s_axi_ctrl_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "WDATA" } },
	{ "name": "s_axi_ctrl_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "ctrl", "role": "WSTRB" } },
	{ "name": "s_axi_ctrl_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "ctrl", "role": "ARADDR" },"address":[{"name":"snn_top_hls","role":"start","value":"0","valid_bit":"0"},{"name":"snn_top_hls","role":"done","value":"0","valid_bit":"1"},{"name":"snn_top_hls","role":"idle","value":"0","valid_bit":"2"},{"name":"snn_top_hls","role":"ready","value":"0","valid_bit":"3"},{"name":"snn_top_hls","role":"auto_start","value":"0","valid_bit":"7"},{"name":"status_reg","role":"data","value":"88"}, {"name":"status_reg","role":"valid","value":"92","valid_bit":"0"},{"name":"spike_count_reg","role":"data","value":"104"}, {"name":"spike_count_reg","role":"valid","value":"108","valid_bit":"0"},{"name":"weight_sum_reg","role":"data","value":"120"}, {"name":"weight_sum_reg","role":"valid","value":"124","valid_bit":"0"},{"name":"version_reg","role":"data","value":"136"}, {"name":"version_reg","role":"valid","value":"140","valid_bit":"0"}] },
	{ "name": "s_axi_ctrl_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARVALID" } },
	{ "name": "s_axi_ctrl_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "ARREADY" } },
	{ "name": "s_axi_ctrl_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RVALID" } },
	{ "name": "s_axi_ctrl_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "RREADY" } },
	{ "name": "s_axi_ctrl_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ctrl", "role": "RDATA" } },
	{ "name": "s_axi_ctrl_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "RRESP" } },
	{ "name": "s_axi_ctrl_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BVALID" } },
	{ "name": "s_axi_ctrl_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "BREADY" } },
	{ "name": "s_axi_ctrl_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "ctrl", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "ctrl", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "s_axis_spikes_V_data_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "s_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "s_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_spikes_V_keep_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_spikes_V_strb_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_spikes_V_user_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_spikes_V_last_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_spikes_V_id_V", "role": "default" }} , 
 	{ "name": "s_axis_spikes_TDEST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "s_axis_data_V_data_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "s_axis_data_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "s_axis_data_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_data_V_keep_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_data_V_strb_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_data_V_user_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_data_V_last_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_data_V_id_V", "role": "default" }} , 
 	{ "name": "s_axis_data_TDEST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_data_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "s_axis_weights_V_data_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "invld", "bundle":{"name": "s_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "inacc", "bundle":{"name": "s_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TKEEP", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_weights_V_keep_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s_axis_weights_V_strb_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_weights_V_user_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TLAST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_weights_V_last_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_weights_V_id_V", "role": "default" }} , 
 	{ "name": "s_axis_weights_TDEST", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "m_axis_spikes_V_data_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "m_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "m_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "m_axis_spikes_V_keep_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "m_axis_spikes_V_strb_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_spikes_V_user_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_spikes_V_last_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_spikes_V_id_V", "role": "default" }} , 
 	{ "name": "m_axis_spikes_TDEST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_spikes_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "m_axis_weights_V_data_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "m_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "m_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "m_axis_weights_V_keep_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "m_axis_weights_V_strb_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_weights_V_user_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_weights_V_last_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_weights_V_id_V", "role": "default" }} , 
 	{ "name": "m_axis_weights_TDEST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "m_axis_weights_V_dest_V", "role": "default" }} , 
 	{ "name": "spike_in_valid", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "spike_in_valid", "role": "default" }} , 
 	{ "name": "spike_in_neuron_id", "direction": "out", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "spike_in_neuron_id", "role": "default" }} , 
 	{ "name": "spike_in_weight", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spike_in_weight", "role": "default" }} , 
 	{ "name": "spike_in_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "spike_in_ready", "role": "default" }} , 
 	{ "name": "spike_out_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "spike_out_valid", "role": "default" }} , 
 	{ "name": "spike_out_neuron_id", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "spike_out_neuron_id", "role": "default" }} , 
 	{ "name": "spike_out_weight", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spike_out_weight", "role": "default" }} , 
 	{ "name": "spike_out_ready", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "spike_out_ready", "role": "default" }} , 
 	{ "name": "learn_weight_valid", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_valid", "role": "default" }} , 
 	{ "name": "learn_weight_group", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_weight_group", "role": "default" }} , 
 	{ "name": "learn_weight_src", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "learn_weight_src", "role": "default" }} , 
 	{ "name": "learn_weight_dst", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "learn_weight_dst", "role": "default" }} , 
 	{ "name": "learn_weight_data", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "learn_weight_data", "role": "default" }} , 
 	{ "name": "learn_weight_exc", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_exc", "role": "default" }} , 
 	{ "name": "learn_weight_is_inter", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_is_inter", "role": "default" }} , 
 	{ "name": "learn_weight_dst_group", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_weight_dst_group", "role": "default" }} , 
 	{ "name": "learn_weight_fanout_idx", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "learn_weight_fanout_idx", "role": "default" }} , 
 	{ "name": "learn_weight_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "learn_weight_ready", "role": "default" }} , 
 	{ "name": "snn_enable", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "snn_enable", "role": "default" }} , 
 	{ "name": "snn_reset", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "snn_reset", "role": "default" }} , 
 	{ "name": "threshold_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "threshold_out", "role": "default" }} , 
 	{ "name": "leak_rate_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "leak_rate_out", "role": "default" }} , 
 	{ "name": "snn_ready", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "snn_ready", "role": "default" }} , 
 	{ "name": "snn_busy", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "snn_busy", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "17", "19", "21", "23", "25", "32", "34", "36", "47", "57", "69", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114"],
		"CDFG" : "snn_top_hls",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "5", "EstimateLatencyMax" : "564955081163",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "1",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "ctrl_reg", "Type" : "None", "Direction" : "I"},
			{"Name" : "config_reg", "Type" : "None", "Direction" : "I"},
			{"Name" : "mode_reg", "Type" : "None", "Direction" : "I"},
			{"Name" : "time_steps_reg", "Type" : "None", "Direction" : "I"},
			{"Name" : "learning_params", "Type" : "None", "Direction" : "I"},
			{"Name" : "encoder_config", "Type" : "None", "Direction" : "I"},
			{"Name" : "status_reg", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "spike_count_reg", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "weight_sum_reg", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "version_reg", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "s_axis_spikes_V_data_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes",
				"BlockSignal" : [
					{"Name" : "s_axis_spikes_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_axis_spikes_V_keep_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_spikes_V_strb_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_spikes_V_user_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_spikes_V_last_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_spikes_V_id_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_spikes_V_dest_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_spikes"},
			{"Name" : "s_axis_data_V_data_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_data_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_keep_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_keep_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_strb_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_strb_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_user_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_user_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_last_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_last_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_id_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_id_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_data_V_dest_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "s_axis_data_V_dest_V", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "s_axis_weights_V_data_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights",
				"BlockSignal" : [
					{"Name" : "s_axis_weights_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_axis_weights_V_keep_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "s_axis_weights_V_strb_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "s_axis_weights_V_user_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "s_axis_weights_V_last_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "s_axis_weights_V_id_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "s_axis_weights_V_dest_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_weights"},
			{"Name" : "m_axis_spikes_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes",
				"BlockSignal" : [
					{"Name" : "m_axis_spikes_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "m_axis_spikes_V_keep_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_spikes_V_strb_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_spikes_V_user_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_spikes_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_spikes_V_id_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_spikes_V_dest_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_spikes"},
			{"Name" : "m_axis_weights_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights",
				"BlockSignal" : [
					{"Name" : "m_axis_weights_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "m_axis_weights_V_keep_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "m_axis_weights_V_strb_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "m_axis_weights_V_user_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "m_axis_weights_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "m_axis_weights_V_id_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "m_axis_weights_V_dest_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "m_axis_weights"},
			{"Name" : "reward_signal", "Type" : "None", "Direction" : "I"},
			{"Name" : "spike_in_valid", "Type" : "None", "Direction" : "O"},
			{"Name" : "spike_in_neuron_id", "Type" : "None", "Direction" : "O"},
			{"Name" : "spike_in_weight", "Type" : "None", "Direction" : "O"},
			{"Name" : "spike_in_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "spike_out_valid", "Type" : "None", "Direction" : "I"},
			{"Name" : "spike_out_neuron_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "spike_out_weight", "Type" : "None", "Direction" : "I"},
			{"Name" : "spike_out_ready", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_valid", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_group", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_src", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_dst", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_data", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_exc", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_is_inter", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_dst_group", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_fanout_idx", "Type" : "None", "Direction" : "O"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "snn_enable", "Type" : "None", "Direction" : "O"},
			{"Name" : "snn_reset", "Type" : "None", "Direction" : "O"},
			{"Name" : "threshold_out", "Type" : "None", "Direction" : "O"},
			{"Name" : "leak_rate_out", "Type" : "None", "Direction" : "O"},
			{"Name" : "snn_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "snn_busy", "Type" : "None", "Direction" : "I"},
			{"Name" : "initialized", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "encoder_spike_counter", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "last_mode", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "encoder_frame_loaded", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "timestamp", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "spike_counter", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "update_counter", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "checkpoint_idx", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "checkpoint_chunk_pos", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_valid", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_valid", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_valid", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_group", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_group", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_group", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_group", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_src", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_src", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_src", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_src", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_dst", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_dst", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_dst", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_dst", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_data", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_data", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_data", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_data", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_exc", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_exc", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_exc", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_exc", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_is_inter", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "learn_bridge_dst_group", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "first_spike_sent", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "first_spike_pending", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "first_spike_pending_id", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "first_spike_pending_weight", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "spike_out_ack_toggle", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "pre_eligibility", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1414", "Port" : "pre_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "pre_eligibility", "Inst_start_state" : "22", "Inst_end_state" : "23"},
					{"ID" : "69", "SubInstance" : "grp_decay_eligibility_traces_fu_1627", "Port" : "pre_eligibility", "Inst_start_state" : "24", "Inst_end_state" : "25"}]},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "15", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1414", "Port" : "post_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "post_eligibility", "Inst_start_state" : "22", "Inst_end_state" : "23"},
					{"ID" : "69", "SubInstance" : "grp_decay_eligibility_traces_fu_1627", "Port" : "post_eligibility", "Inst_start_state" : "24", "Inst_end_state" : "25"}]},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1422", "Port" : "pre_traces", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "25", "SubInstance" : "grp_decay_all_traces_fu_1466", "Port" : "pre_traces", "Inst_start_state" : "11", "Inst_end_state" : "12"},
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "pre_traces", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "pre_traces", "Inst_start_state" : "20", "Inst_end_state" : "21"}]},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1422", "Port" : "post_traces", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "25", "SubInstance" : "grp_decay_all_traces_fu_1466", "Port" : "post_traces", "Inst_start_state" : "11", "Inst_end_state" : "12"},
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "post_traces", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "post_traces", "Inst_start_state" : "20", "Inst_end_state" : "21"}]},
			{"Name" : "p_ZL17encoder_phase_acc_0", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "19", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1430", "Port" : "p_ZL17encoder_phase_acc_0", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "34", "SubInstance" : "grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482", "Port" : "p_ZL17encoder_phase_acc_0", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "p_ZL17encoder_phase_acc_1", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "19", "SubInstance" : "grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1430", "Port" : "p_ZL17encoder_phase_acc_1", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "34", "SubInstance" : "grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482", "Port" : "p_ZL17encoder_phase_acc_1", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "21", "SubInstance" : "grp_snn_top_hls_Pipeline_INIT_WEIGHT_fu_1438", "Port" : "weight_memory", "Inst_start_state" : "2", "Inst_end_state" : "3"},
					{"ID" : "32", "SubInstance" : "grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1475", "Port" : "weight_memory", "Inst_start_state" : "11", "Inst_end_state" : "31"},
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "weight_memory", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "weight_memory", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "weight_memory", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "CONNECTION_TABLE_src_id_start", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "CONNECTION_TABLE_src_id_start", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "CONNECTION_TABLE_src_id_start", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "CONNECTION_TABLE_src_id_start", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "CONNECTION_TABLE_dst_id_start", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "CONNECTION_TABLE_dst_id_start", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "CONNECTION_TABLE_dst_id_start", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "CONNECTION_TABLE_dst_id_start", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "CONNECTION_TABLE_weight_offset", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "CONNECTION_TABLE_weight_offset", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "CONNECTION_TABLE_weight_offset", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "CONNECTION_TABLE_weight_offset", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "CONNECTION_TABLE_dst_size", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "CONNECTION_TABLE_dst_size", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "CONNECTION_TABLE_dst_size", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "CONNECTION_TABLE_dst_size", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "p_ZL13encoder_frame_0", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "p_ZL13encoder_frame_0", "Inst_start_state" : "9", "Inst_end_state" : "10"},
					{"ID" : "34", "SubInstance" : "grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482", "Port" : "p_ZL13encoder_frame_0", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "p_ZL13encoder_frame_1", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Port" : "p_ZL13encoder_frame_1", "Inst_start_state" : "9", "Inst_end_state" : "10"},
					{"ID" : "34", "SubInstance" : "grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482", "Port" : "p_ZL13encoder_frame_1", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "CONNECTION_TABLE_src_size", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "36", "SubInstance" : "grp_process_pre_spike_aer_fu_1507", "Port" : "CONNECTION_TABLE_src_size", "Inst_start_state" : "15", "Inst_end_state" : "16"},
					{"ID" : "47", "SubInstance" : "grp_process_post_spike_aer_fu_1547", "Port" : "CONNECTION_TABLE_src_size", "Inst_start_state" : "20", "Inst_end_state" : "21"},
					{"ID" : "57", "SubInstance" : "grp_apply_rstdp_reward_fu_1587", "Port" : "CONNECTION_TABLE_src_size", "Inst_start_state" : "22", "Inst_end_state" : "23"}]},
			{"Name" : "weight_sum_shadow", "Type" : "OVld", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "TIME_LOOP", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "32", "FirstState" : "ap_ST_fsm_state11", "LastState" : ["ap_ST_fsm_state30"], "QuitState" : ["ap_ST_fsm_state11"], "PreState" : ["ap_ST_fsm_state10"], "PostState" : ["ap_ST_fsm_state31", "ap_ST_fsm_state32"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pre_eligibility_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.post_eligibility_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.pre_traces_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.post_traces_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.p_ZL17encoder_phase_acc_0_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.p_ZL17encoder_phase_acc_1_U", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.weight_memory_U", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_src_id_start_U", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_dst_id_start_U", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_weight_offset_U", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_dst_size_U", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.p_ZL13encoder_frame_0_U", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.p_ZL13encoder_frame_1_U", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.CONNECTION_TABLE_src_size_U", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1414", "Parent" : "0", "Child" : ["16"],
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
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1414.flow_control_loop_pipe_sequential_init_U", "Parent" : "15"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1422", "Parent" : "0", "Child" : ["18"],
		"CDFG" : "snn_top_hls_Pipeline_RESET_TRACES",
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
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "RESET_TRACES", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1422.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1430", "Parent" : "0", "Child" : ["20"],
		"CDFG" : "snn_top_hls_Pipeline_RESET_ENCODER",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "786", "EstimateLatencyMax" : "786",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_ZL17encoder_phase_acc_0", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "p_ZL17encoder_phase_acc_1", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "RESET_ENCODER", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1430.flow_control_loop_pipe_sequential_init_U", "Parent" : "19"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_INIT_WEIGHT_fu_1438", "Parent" : "0", "Child" : ["22"],
		"CDFG" : "snn_top_hls_Pipeline_INIT_WEIGHT",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "843778", "EstimateLatencyMax" : "843778",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "INIT_WEIGHT", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_INIT_WEIGHT_fu_1438.flow_control_loop_pipe_sequential_init_U", "Parent" : "21"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444", "Parent" : "0", "Child" : ["24"],
		"CDFG" : "snn_top_hls_Pipeline_LOAD_FRAME",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "198",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "1",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_axis_data_V_data_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data",
				"BlockSignal" : [
					{"Name" : "s_axis_data_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_axis_data_V_keep_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "s_axis_data_V_strb_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "s_axis_data_V_user_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "s_axis_data_V_last_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "s_axis_data_V_id_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "s_axis_data_V_dest_V", "Type" : "Axis", "Direction" : "I", "BaseName" : "s_axis_data"},
			{"Name" : "p_ZL13encoder_frame_0", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "p_ZL13encoder_frame_1", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOAD_FRAME", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444.flow_control_loop_pipe_sequential_init_U", "Parent" : "23"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466", "Parent" : "0", "Child" : ["26", "29"],
		"CDFG" : "decay_all_traces",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4895", "EstimateLatencyMax" : "4895",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "params_trace_decay_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "26", "SubInstance" : "grp_decay_all_traces_Pipeline_DECAY_PRE_TRACE_fu_26", "Port" : "pre_traces", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_decay_all_traces_Pipeline_DECAY_POST_TRACE_fu_34", "Port" : "post_traces", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_PRE_TRACE_fu_26", "Parent" : "25", "Child" : ["27", "28"],
		"CDFG" : "decay_all_traces_Pipeline_DECAY_PRE_TRACE",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4894", "EstimateLatencyMax" : "4894",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln210", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "DECAY_PRE_TRACE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_PRE_TRACE_fu_26.mul_8ns_8ns_16_3_1_U17", "Parent" : "26"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_PRE_TRACE_fu_26.flow_control_loop_pipe_sequential_init_U", "Parent" : "26"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_POST_TRACE_fu_34", "Parent" : "25", "Child" : ["30", "31"],
		"CDFG" : "decay_all_traces_Pipeline_DECAY_POST_TRACE",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4894", "EstimateLatencyMax" : "4894",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln210", "Type" : "None", "Direction" : "I"},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "DECAY_POST_TRACE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_POST_TRACE_fu_34.mul_8ns_8ns_16_3_1_U21", "Parent" : "29"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_all_traces_fu_1466.grp_decay_all_traces_Pipeline_DECAY_POST_TRACE_fu_34.flow_control_loop_pipe_sequential_init_U", "Parent" : "29"},
	{"ID" : "32", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1475", "Parent" : "0", "Child" : ["33"],
		"CDFG" : "snn_top_hls_Pipeline_WEIGHT_SUM",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "68", "EstimateLatencyMax" : "68",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "weight_sum_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "WEIGHT_SUM", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1475.flow_control_loop_pipe_sequential_init_U", "Parent" : "32"},
	{"ID" : "34", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482", "Parent" : "0", "Child" : ["35"],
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
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482.flow_control_loop_pipe_sequential_init_U", "Parent" : "34"},
	{"ID" : "36", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507", "Parent" : "0", "Child" : ["37", "38", "39", "40", "41", "46"],
		"CDFG" : "process_pre_spike_aer",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "8370",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "pre_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_a_minus_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_learning_rate_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "CONNECTION_TABLE_src_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_weight_offset", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "post_traces", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "weight_memory", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_valid", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_src", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_src", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_dst", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_data", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_data", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_exc", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_exc", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_is_inter", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "41", "SubInstance" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]}],
		"Loop" : [
			{"Name" : "LTD_CONN_LOOP", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.CONNECTION_TABLE_src_id_start_U", "Parent" : "36"},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.CONNECTION_TABLE_weight_offset_U", "Parent" : "36"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.CONNECTION_TABLE_dst_size_U", "Parent" : "36"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.CONNECTION_TABLE_dst_id_start_U", "Parent" : "36"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210", "Parent" : "36", "Child" : ["42", "43", "44", "45"],
		"CDFG" : "process_pre_spike_aer_Pipeline_LTD_LOOP",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "24", "EstimateLatencyMax" : "1038",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "base_offset", "Type" : "None", "Direction" : "I"},
			{"Name" : "add_ln266_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_id_start_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_a_minus_val_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_learning_rate_val_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "pre_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "src_group", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "I"},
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
			{"Name" : "LTD_LOOP", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter14", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter14", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210.mul_4ns_8ns_12_3_1_U44", "Parent" : "41"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210.mul_12ns_16s_28_4_1_U45", "Parent" : "41"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210.mul_12s_16s_28_4_1_U46", "Parent" : "41"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210.flow_control_loop_pipe_sequential_init_U", "Parent" : "41"},
	{"ID" : "46", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_pre_spike_aer_fu_1507.mac_muladd_14s_11ns_20ns_24_4_1_U69", "Parent" : "36"},
	{"ID" : "47", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547", "Parent" : "0", "Child" : ["48", "49", "50", "51", "52"],
		"CDFG" : "process_post_spike_aer",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "98362",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "post_id", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_a_plus_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "params_learning_rate_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "learn_weight_ready", "Type" : "None", "Direction" : "I"},
			{"Name" : "post_traces", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "CONNECTION_TABLE_dst_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_dst_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_size", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_weight_offset", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "CONNECTION_TABLE_src_id_start", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "pre_traces", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "pre_traces", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "weight_memory", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_valid", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_group", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_src", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_src", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_dst", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_dst", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_data", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_data", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_exc", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_exc", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_is_inter", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "5", "Inst_end_state" : "6"}]},
			{"Name" : "learn_bridge_dst_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "52", "SubInstance" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}],
		"Loop" : [
			{"Name" : "LTP_CONN_LOOP", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "6", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state6"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.CONNECTION_TABLE_dst_id_start_U", "Parent" : "47"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.CONNECTION_TABLE_dst_size_U", "Parent" : "47"},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.CONNECTION_TABLE_weight_offset_U", "Parent" : "47"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.CONNECTION_TABLE_src_id_start_U", "Parent" : "47"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204", "Parent" : "47", "Child" : ["53", "54", "55", "56"],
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
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204.mul_4ns_8ns_12_3_1_U91", "Parent" : "52"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204.mul_12ns_16s_28_4_1_U92", "Parent" : "52"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204.mul_12s_16s_28_4_1_U93", "Parent" : "52"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_process_post_spike_aer_fu_1547.grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204.flow_control_loop_pipe_sequential_init_U", "Parent" : "52"},
	{"ID" : "57", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587", "Parent" : "0", "Child" : ["58", "59", "60", "61", "62", "67", "68"],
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
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "post_eligibility", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "weight_memory", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "weight_memory", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_valid", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_valid", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_src", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_src", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_dst", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_data", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_data", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_exc", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_exc", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_is_inter", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_is_inter", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "learn_bridge_dst_group", "Type" : "Vld", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Port" : "learn_bridge_dst_group", "Inst_start_state" : "9", "Inst_end_state" : "10"}]}],
		"Loop" : [
			{"Name" : "RSTDP_OUTER", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "RSTDP_CONN_LOOP", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "58", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.CONNECTION_TABLE_src_id_start_U", "Parent" : "57"},
	{"ID" : "59", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.CONNECTION_TABLE_weight_offset_U", "Parent" : "57"},
	{"ID" : "60", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.CONNECTION_TABLE_dst_size_U", "Parent" : "57"},
	{"ID" : "61", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.CONNECTION_TABLE_dst_id_start_U", "Parent" : "57"},
	{"ID" : "62", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262", "Parent" : "57", "Child" : ["63", "64", "65", "66"],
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
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.mul_8s_8s_16_3_1_U129", "Parent" : "62"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.sparsemux_9_3_7_1_1_U130", "Parent" : "62"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.mul_7s_16s_23_3_1_U131", "Parent" : "62"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262.flow_control_loop_pipe_sequential_init_U", "Parent" : "62"},
	{"ID" : "67", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.sparsemux_7_2_2_1_1_U156", "Parent" : "57"},
	{"ID" : "68", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_apply_rstdp_reward_fu_1587.mac_muladd_11ns_10ns_20ns_21_4_1_U157", "Parent" : "57"},
	{"ID" : "69", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_fu_1627", "Parent" : "0", "Child" : ["70", "72"],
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
					{"ID" : "70", "SubInstance" : "grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16", "Port" : "pre_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "post_eligibility", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22", "Port" : "post_eligibility", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "70", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_fu_1627.grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16", "Parent" : "69", "Child" : ["71"],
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
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_fu_1627.grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16.flow_control_loop_pipe_sequential_init_U", "Parent" : "70"},
	{"ID" : "72", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_fu_1627.grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22", "Parent" : "69", "Child" : ["73"],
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
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_decay_eligibility_traces_fu_1627.grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22.flow_control_loop_pipe_sequential_init_U", "Parent" : "72"},
	{"ID" : "74", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctrl_s_axi_U", "Parent" : "0"},
	{"ID" : "75", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_19_8_4_1_1_U182", "Parent" : "0"},
	{"ID" : "76", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_19_8_4_1_1_U183", "Parent" : "0"},
	{"ID" : "77", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_17_7_3_1_1_U184", "Parent" : "0"},
	{"ID" : "78", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mac_muladd_14s_11ns_14s_24_4_1_U185", "Parent" : "0"},
	{"ID" : "79", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.encoder_spikes_fifo_U", "Parent" : "0"},
	{"ID" : "80", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_data_V_U", "Parent" : "0"},
	{"ID" : "81", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_keep_V_U", "Parent" : "0"},
	{"ID" : "82", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_strb_V_U", "Parent" : "0"},
	{"ID" : "83", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_user_V_U", "Parent" : "0"},
	{"ID" : "84", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_last_V_U", "Parent" : "0"},
	{"ID" : "85", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_id_V_U", "Parent" : "0"},
	{"ID" : "86", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_spikes_V_dest_V_U", "Parent" : "0"},
	{"ID" : "87", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_data_V_U", "Parent" : "0"},
	{"ID" : "88", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_keep_V_U", "Parent" : "0"},
	{"ID" : "89", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_strb_V_U", "Parent" : "0"},
	{"ID" : "90", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_user_V_U", "Parent" : "0"},
	{"ID" : "91", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_last_V_U", "Parent" : "0"},
	{"ID" : "92", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_id_V_U", "Parent" : "0"},
	{"ID" : "93", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_data_V_dest_V_U", "Parent" : "0"},
	{"ID" : "94", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_data_V_U", "Parent" : "0"},
	{"ID" : "95", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_keep_V_U", "Parent" : "0"},
	{"ID" : "96", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_strb_V_U", "Parent" : "0"},
	{"ID" : "97", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_user_V_U", "Parent" : "0"},
	{"ID" : "98", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_last_V_U", "Parent" : "0"},
	{"ID" : "99", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_id_V_U", "Parent" : "0"},
	{"ID" : "100", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_s_axis_weights_V_dest_V_U", "Parent" : "0"},
	{"ID" : "101", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_data_V_U", "Parent" : "0"},
	{"ID" : "102", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_keep_V_U", "Parent" : "0"},
	{"ID" : "103", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_strb_V_U", "Parent" : "0"},
	{"ID" : "104", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_user_V_U", "Parent" : "0"},
	{"ID" : "105", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_last_V_U", "Parent" : "0"},
	{"ID" : "106", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_id_V_U", "Parent" : "0"},
	{"ID" : "107", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_spikes_V_dest_V_U", "Parent" : "0"},
	{"ID" : "108", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_data_V_U", "Parent" : "0"},
	{"ID" : "109", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_keep_V_U", "Parent" : "0"},
	{"ID" : "110", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_strb_V_U", "Parent" : "0"},
	{"ID" : "111", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_user_V_U", "Parent" : "0"},
	{"ID" : "112", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_last_V_U", "Parent" : "0"},
	{"ID" : "113", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_id_V_U", "Parent" : "0"},
	{"ID" : "114", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.regslice_both_m_axis_weights_V_dest_V_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	snn_top_hls {
		ctrl_reg {Type I LastRead 0 FirstWrite -1}
		config_reg {Type I LastRead 0 FirstWrite -1}
		mode_reg {Type I LastRead 0 FirstWrite -1}
		time_steps_reg {Type I LastRead 0 FirstWrite -1}
		learning_params {Type I LastRead 0 FirstWrite -1}
		encoder_config {Type I LastRead 0 FirstWrite -1}
		status_reg {Type O LastRead -1 FirstWrite 10}
		spike_count_reg {Type O LastRead -1 FirstWrite 10}
		weight_sum_reg {Type O LastRead -1 FirstWrite 12}
		version_reg {Type O LastRead -1 FirstWrite 10}
		s_axis_spikes_V_data_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_keep_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_strb_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_user_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_last_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_id_V {Type I LastRead 14 FirstWrite -1}
		s_axis_spikes_V_dest_V {Type I LastRead 14 FirstWrite -1}
		s_axis_data_V_data_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_keep_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_strb_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_user_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_last_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_id_V {Type I LastRead 7 FirstWrite -1}
		s_axis_data_V_dest_V {Type I LastRead 7 FirstWrite -1}
		s_axis_weights_V_data_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_keep_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_strb_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_user_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_last_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_id_V {Type I LastRead 2 FirstWrite -1}
		s_axis_weights_V_dest_V {Type I LastRead 2 FirstWrite -1}
		m_axis_spikes_V_data_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_keep_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_strb_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_user_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_last_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_id_V {Type O LastRead 17 FirstWrite 16}
		m_axis_spikes_V_dest_V {Type O LastRead 17 FirstWrite 16}
		m_axis_weights_V_data_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_keep_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_strb_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_user_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_last_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_id_V {Type O LastRead 24 FirstWrite 28}
		m_axis_weights_V_dest_V {Type O LastRead 24 FirstWrite 28}
		reward_signal {Type I LastRead 0 FirstWrite -1}
		spike_in_valid {Type O LastRead -1 FirstWrite 10}
		spike_in_neuron_id {Type O LastRead -1 FirstWrite 10}
		spike_in_weight {Type O LastRead -1 FirstWrite 10}
		spike_in_ready {Type I LastRead 0 FirstWrite -1}
		spike_out_valid {Type I LastRead 0 FirstWrite -1}
		spike_out_neuron_id {Type I LastRead 0 FirstWrite -1}
		spike_out_weight {Type I LastRead 0 FirstWrite -1}
		spike_out_ready {Type O LastRead -1 FirstWrite 10}
		learn_weight_valid {Type O LastRead -1 FirstWrite 0}
		learn_weight_group {Type O LastRead -1 FirstWrite 0}
		learn_weight_src {Type O LastRead -1 FirstWrite 0}
		learn_weight_dst {Type O LastRead -1 FirstWrite 0}
		learn_weight_data {Type O LastRead -1 FirstWrite 0}
		learn_weight_exc {Type O LastRead -1 FirstWrite 0}
		learn_weight_is_inter {Type O LastRead -1 FirstWrite 0}
		learn_weight_dst_group {Type O LastRead -1 FirstWrite 0}
		learn_weight_fanout_idx {Type O LastRead -1 FirstWrite 0}
		learn_weight_ready {Type I LastRead 0 FirstWrite -1}
		snn_enable {Type O LastRead -1 FirstWrite 7}
		snn_reset {Type O LastRead -1 FirstWrite 7}
		threshold_out {Type O LastRead -1 FirstWrite 7}
		leak_rate_out {Type O LastRead -1 FirstWrite 7}
		snn_ready {Type I LastRead 0 FirstWrite -1}
		snn_busy {Type I LastRead 0 FirstWrite -1}
		initialized {Type IO LastRead -1 FirstWrite -1}
		encoder_spike_counter {Type IO LastRead -1 FirstWrite -1}
		last_mode {Type IO LastRead -1 FirstWrite -1}
		encoder_frame_loaded {Type IO LastRead -1 FirstWrite -1}
		timestamp {Type IO LastRead -1 FirstWrite -1}
		spike_counter {Type IO LastRead -1 FirstWrite -1}
		update_counter {Type IO LastRead -1 FirstWrite -1}
		checkpoint_idx {Type IO LastRead -1 FirstWrite -1}
		checkpoint_chunk_pos {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_valid {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_group {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_src {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_dst {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_data {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_exc {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_is_inter {Type IO LastRead -1 FirstWrite -1}
		learn_bridge_dst_group {Type IO LastRead -1 FirstWrite -1}
		first_spike_sent {Type IO LastRead -1 FirstWrite -1}
		first_spike_pending {Type IO LastRead -1 FirstWrite -1}
		first_spike_pending_id {Type IO LastRead -1 FirstWrite -1}
		first_spike_pending_weight {Type IO LastRead -1 FirstWrite -1}
		spike_out_ack_toggle {Type IO LastRead -1 FirstWrite -1}
		pre_eligibility {Type IO LastRead -1 FirstWrite -1}
		post_eligibility {Type IO LastRead -1 FirstWrite -1}
		pre_traces {Type IO LastRead -1 FirstWrite -1}
		post_traces {Type IO LastRead -1 FirstWrite -1}
		p_ZL17encoder_phase_acc_0 {Type IO LastRead -1 FirstWrite -1}
		p_ZL17encoder_phase_acc_1 {Type IO LastRead -1 FirstWrite -1}
		weight_memory {Type IO LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_src_id_start {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_id_start {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_weight_offset {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_size {Type I LastRead -1 FirstWrite -1}
		p_ZL13encoder_frame_0 {Type IO LastRead -1 FirstWrite -1}
		p_ZL13encoder_frame_1 {Type IO LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_src_size {Type I LastRead -1 FirstWrite -1}
		weight_sum_shadow {Type IO LastRead -1 FirstWrite -1}}
	snn_top_hls_Pipeline_RESET_ELIG {
		pre_eligibility {Type O LastRead -1 FirstWrite 0}
		post_eligibility {Type O LastRead -1 FirstWrite 0}}
	snn_top_hls_Pipeline_RESET_TRACES {
		pre_traces {Type O LastRead -1 FirstWrite 0}
		post_traces {Type O LastRead -1 FirstWrite 0}}
	snn_top_hls_Pipeline_RESET_ENCODER {
		p_ZL17encoder_phase_acc_0 {Type O LastRead -1 FirstWrite 0}
		p_ZL17encoder_phase_acc_1 {Type O LastRead -1 FirstWrite 0}}
	snn_top_hls_Pipeline_INIT_WEIGHT {
		weight_memory {Type O LastRead -1 FirstWrite 0}}
	snn_top_hls_Pipeline_LOAD_FRAME {
		s_axis_data_V_data_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_keep_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_strb_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_user_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_last_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_id_V {Type I LastRead 0 FirstWrite -1}
		s_axis_data_V_dest_V {Type I LastRead 0 FirstWrite -1}
		p_ZL13encoder_frame_0 {Type O LastRead -1 FirstWrite 0}
		p_ZL13encoder_frame_1 {Type O LastRead -1 FirstWrite 0}}
	decay_all_traces {
		params_trace_decay_val {Type I LastRead 0 FirstWrite -1}
		pre_traces {Type IO LastRead 0 FirstWrite 3}
		post_traces {Type IO LastRead 0 FirstWrite 3}}
	decay_all_traces_Pipeline_DECAY_PRE_TRACE {
		zext_ln210 {Type I LastRead 0 FirstWrite -1}
		pre_traces {Type IO LastRead 0 FirstWrite 3}}
	decay_all_traces_Pipeline_DECAY_POST_TRACE {
		zext_ln210 {Type I LastRead 0 FirstWrite -1}
		post_traces {Type IO LastRead 0 FirstWrite 3}}
	snn_top_hls_Pipeline_WEIGHT_SUM {
		weight_sum_out {Type O LastRead -1 FirstWrite 2}
		weight_memory {Type I LastRead 0 FirstWrite -1}}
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
		p_ZL17encoder_phase_acc_1 {Type IO LastRead 0 FirstWrite 1}}
	process_pre_spike_aer {
		pre_id {Type I LastRead 0 FirstWrite -1}
		params_a_minus_val {Type I LastRead 1 FirstWrite -1}
		params_learning_rate_val {Type I LastRead 1 FirstWrite -1}
		learn_weight_ready {Type I LastRead 1 FirstWrite -1}
		pre_traces {Type IO LastRead 0 FirstWrite 1}
		CONNECTION_TABLE_src_id_start {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_src_size {Type I LastRead 2 FirstWrite -1}
		CONNECTION_TABLE_weight_offset {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_size {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_id_start {Type I LastRead -1 FirstWrite -1}
		post_traces {Type I LastRead 1 FirstWrite -1}
		weight_memory {Type IO LastRead 2 FirstWrite 13}
		learn_bridge_valid {Type IO LastRead 2 FirstWrite 2}
		learn_bridge_group {Type O LastRead -1 FirstWrite 2}
		learn_bridge_src {Type O LastRead -1 FirstWrite 2}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 2}
		learn_bridge_data {Type O LastRead -1 FirstWrite 13}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 13}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 2}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 2}}
	process_pre_spike_aer_Pipeline_LTD_LOOP {
		base_offset {Type I LastRead 0 FirstWrite -1}
		add_ln266_1 {Type I LastRead 0 FirstWrite -1}
		CONNECTION_TABLE_dst_id_start_load {Type I LastRead 0 FirstWrite -1}
		params_a_minus_val_cast {Type I LastRead 0 FirstWrite -1}
		params_learning_rate_val_cast {Type I LastRead 0 FirstWrite -1}
		learn_weight_ready {Type I LastRead 0 FirstWrite -1}
		pre_id {Type I LastRead 0 FirstWrite -1}
		src_group {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		post_traces {Type I LastRead 1 FirstWrite -1}
		weight_memory {Type IO LastRead 2 FirstWrite 13}
		learn_bridge_valid {Type IO LastRead 2 FirstWrite 2}
		learn_bridge_group {Type O LastRead -1 FirstWrite 2}
		learn_bridge_src {Type O LastRead -1 FirstWrite 2}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 2}
		learn_bridge_data {Type O LastRead -1 FirstWrite 13}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 13}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 2}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 2}}
	process_post_spike_aer {
		post_id {Type I LastRead 0 FirstWrite -1}
		params_a_plus_val {Type I LastRead 1 FirstWrite -1}
		params_learning_rate_val {Type I LastRead 1 FirstWrite -1}
		learn_weight_ready {Type I LastRead 1 FirstWrite -1}
		post_traces {Type IO LastRead 0 FirstWrite 1}
		CONNECTION_TABLE_dst_id_start {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_dst_size {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_src_size {Type I LastRead 3 FirstWrite -1}
		CONNECTION_TABLE_weight_offset {Type I LastRead -1 FirstWrite -1}
		CONNECTION_TABLE_src_id_start {Type I LastRead -1 FirstWrite -1}
		pre_traces {Type I LastRead 0 FirstWrite -1}
		weight_memory {Type IO LastRead 1 FirstWrite 12}
		learn_bridge_valid {Type IO LastRead 1 FirstWrite 1}
		learn_bridge_group {Type O LastRead -1 FirstWrite 1}
		learn_bridge_src {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst {Type O LastRead -1 FirstWrite 1}
		learn_bridge_data {Type O LastRead -1 FirstWrite 12}
		learn_bridge_exc {Type O LastRead -1 FirstWrite 12}
		learn_bridge_is_inter {Type O LastRead -1 FirstWrite 1}
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}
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
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}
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
		learn_bridge_dst_group {Type O LastRead -1 FirstWrite 1}}
	decay_eligibility_traces {
		pre_eligibility {Type IO LastRead 0 FirstWrite 1}
		post_eligibility {Type IO LastRead 0 FirstWrite 1}}
	decay_eligibility_traces_Pipeline_DECAY_PRE {
		pre_eligibility {Type IO LastRead 0 FirstWrite 1}}
	decay_eligibility_traces_Pipeline_DECAY_POST {
		post_eligibility {Type IO LastRead 0 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "5", "Max" : "564955081163"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "564955081164"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	s_axis_spikes_V_data_V { axis {  { s_axis_spikes_TDATA in_data 0 32 } } }
	s_axis_spikes_V_keep_V { axis {  { s_axis_spikes_TKEEP in_data 0 4 } } }
	s_axis_spikes_V_strb_V { axis {  { s_axis_spikes_TSTRB in_data 0 4 } } }
	s_axis_spikes_V_user_V { axis {  { s_axis_spikes_TUSER in_data 0 1 } } }
	s_axis_spikes_V_last_V { axis {  { s_axis_spikes_TLAST in_data 0 1 } } }
	s_axis_spikes_V_id_V { axis {  { s_axis_spikes_TID in_data 0 1 } } }
	s_axis_spikes_V_dest_V { axis {  { s_axis_spikes_TVALID in_vld 0 1 }  { s_axis_spikes_TREADY in_acc 1 1 }  { s_axis_spikes_TDEST in_data 0 1 } } }
	s_axis_data_V_data_V { axis {  { s_axis_data_TDATA in_data 0 32 } } }
	s_axis_data_V_keep_V { axis {  { s_axis_data_TKEEP in_data 0 4 } } }
	s_axis_data_V_strb_V { axis {  { s_axis_data_TSTRB in_data 0 4 } } }
	s_axis_data_V_user_V { axis {  { s_axis_data_TUSER in_data 0 1 } } }
	s_axis_data_V_last_V { axis {  { s_axis_data_TLAST in_data 0 1 } } }
	s_axis_data_V_id_V { axis {  { s_axis_data_TID in_data 0 1 } } }
	s_axis_data_V_dest_V { axis {  { s_axis_data_TVALID in_vld 0 1 }  { s_axis_data_TREADY in_acc 1 1 }  { s_axis_data_TDEST in_data 0 1 } } }
	s_axis_weights_V_data_V { axis {  { s_axis_weights_TDATA in_data 0 32 } } }
	s_axis_weights_V_keep_V { axis {  { s_axis_weights_TKEEP in_data 0 4 } } }
	s_axis_weights_V_strb_V { axis {  { s_axis_weights_TSTRB in_data 0 4 } } }
	s_axis_weights_V_user_V { axis {  { s_axis_weights_TUSER in_data 0 1 } } }
	s_axis_weights_V_last_V { axis {  { s_axis_weights_TLAST in_data 0 1 } } }
	s_axis_weights_V_id_V { axis {  { s_axis_weights_TID in_data 0 1 } } }
	s_axis_weights_V_dest_V { axis {  { s_axis_weights_TVALID in_vld 0 1 }  { s_axis_weights_TREADY in_acc 1 1 }  { s_axis_weights_TDEST in_data 0 1 } } }
	m_axis_spikes_V_data_V { axis {  { m_axis_spikes_TDATA out_data 1 32 } } }
	m_axis_spikes_V_keep_V { axis {  { m_axis_spikes_TKEEP out_data 1 4 } } }
	m_axis_spikes_V_strb_V { axis {  { m_axis_spikes_TSTRB out_data 1 4 } } }
	m_axis_spikes_V_user_V { axis {  { m_axis_spikes_TUSER out_data 1 1 } } }
	m_axis_spikes_V_last_V { axis {  { m_axis_spikes_TLAST out_data 1 1 } } }
	m_axis_spikes_V_id_V { axis {  { m_axis_spikes_TID out_data 1 1 } } }
	m_axis_spikes_V_dest_V { axis {  { m_axis_spikes_TVALID out_vld 1 1 }  { m_axis_spikes_TREADY out_acc 0 1 }  { m_axis_spikes_TDEST out_data 1 1 } } }
	m_axis_weights_V_data_V { axis {  { m_axis_weights_TDATA out_data 1 32 } } }
	m_axis_weights_V_keep_V { axis {  { m_axis_weights_TKEEP out_data 1 4 } } }
	m_axis_weights_V_strb_V { axis {  { m_axis_weights_TSTRB out_data 1 4 } } }
	m_axis_weights_V_user_V { axis {  { m_axis_weights_TUSER out_data 1 1 } } }
	m_axis_weights_V_last_V { axis {  { m_axis_weights_TLAST out_data 1 1 } } }
	m_axis_weights_V_id_V { axis {  { m_axis_weights_TID out_data 1 1 } } }
	m_axis_weights_V_dest_V { axis {  { m_axis_weights_TVALID out_vld 1 1 }  { m_axis_weights_TREADY out_acc 0 1 }  { m_axis_weights_TDEST out_data 1 1 } } }
	spike_in_valid { ap_none {  { spike_in_valid out_data 1 1 } } }
	spike_in_neuron_id { ap_none {  { spike_in_neuron_id out_data 1 11 } } }
	spike_in_weight { ap_none {  { spike_in_weight out_data 1 8 } } }
	spike_in_ready { ap_none {  { spike_in_ready in_data 0 1 } } }
	spike_out_valid { ap_none {  { spike_out_valid in_data 0 1 } } }
	spike_out_neuron_id { ap_none {  { spike_out_neuron_id in_data 0 11 } } }
	spike_out_weight { ap_none {  { spike_out_weight in_data 0 8 } } }
	spike_out_ready { ap_none {  { spike_out_ready out_data 1 1 } } }
	learn_weight_valid { ap_none {  { learn_weight_valid out_data 1 1 } } }
	learn_weight_group { ap_none {  { learn_weight_group out_data 1 4 } } }
	learn_weight_src { ap_none {  { learn_weight_src out_data 1 7 } } }
	learn_weight_dst { ap_none {  { learn_weight_dst out_data 1 7 } } }
	learn_weight_data { ap_none {  { learn_weight_data out_data 1 8 } } }
	learn_weight_exc { ap_none {  { learn_weight_exc out_data 1 1 } } }
	learn_weight_is_inter { ap_none {  { learn_weight_is_inter out_data 1 1 } } }
	learn_weight_dst_group { ap_none {  { learn_weight_dst_group out_data 1 4 } } }
	learn_weight_fanout_idx { ap_none {  { learn_weight_fanout_idx out_data 1 4 } } }
	learn_weight_ready { ap_none {  { learn_weight_ready in_data 0 1 } } }
	snn_enable { ap_none {  { snn_enable out_data 1 1 } } }
	snn_reset { ap_none {  { snn_reset out_data 1 1 } } }
	threshold_out { ap_none {  { threshold_out out_data 1 16 } } }
	leak_rate_out { ap_none {  { leak_rate_out out_data 1 16 } } }
	snn_ready { ap_none {  { snn_ready in_data 0 1 } } }
	snn_busy { ap_none {  { snn_busy in_data 0 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
	{ weight_memory 3 }
}
