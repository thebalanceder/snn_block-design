set ModuleHierarchy {[{
"Name" : "snn_top_hls","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_snn_top_hls_Pipeline_RESET_ELIG_fu_1414","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "RESET_ELIG","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_snn_top_hls_Pipeline_RESET_TRACES_fu_1422","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "RESET_TRACES","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_snn_top_hls_Pipeline_RESET_ENCODER_fu_1430","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "RESET_ENCODER","ID" : "6","Type" : "pipeline"},]},
	{"Name" : "grp_snn_top_hls_Pipeline_INIT_WEIGHT_fu_1438","ID" : "7","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "INIT_WEIGHT","ID" : "8","Type" : "pipeline"},]},
	{"Name" : "grp_snn_top_hls_Pipeline_LOAD_FRAME_fu_1444","ID" : "9","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "LOAD_FRAME","ID" : "10","Type" : "pipeline"},]},
	{"Name" : "grp_snn_top_hls_Pipeline_WEIGHT_SUM_fu_1475","ID" : "11","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "WEIGHT_SUM","ID" : "12","Type" : "pipeline"},]},],
"SubLoops" : [
	{"Name" : "TIME_LOOP","ID" : "13","Type" : "no",
	"SubInsts" : [
	{"Name" : "grp_decay_all_traces_fu_1466","ID" : "14","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_decay_all_traces_Pipeline_DECAY_PRE_TRACE_fu_26","ID" : "15","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "DECAY_PRE_TRACE","ID" : "16","Type" : "pipeline"},]},
			{"Name" : "grp_decay_all_traces_Pipeline_DECAY_POST_TRACE_fu_34","ID" : "17","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "DECAY_POST_TRACE","ID" : "18","Type" : "pipeline"},]},]},
	{"Name" : "grp_snn_top_hls_Pipeline_ENCODER_LOOP_fu_1482","ID" : "19","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "ENCODER_LOOP","ID" : "20","Type" : "pipeline"},]},
	{"Name" : "grp_process_pre_spike_aer_fu_1507","ID" : "21","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "LTD_CONN_LOOP","ID" : "22","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_process_pre_spike_aer_Pipeline_LTD_LOOP_fu_210","ID" : "23","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "LTD_LOOP","ID" : "24","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_process_post_spike_aer_fu_1547","ID" : "25","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "LTP_CONN_LOOP","ID" : "26","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_process_post_spike_aer_Pipeline_LTP_LOOP_fu_204","ID" : "27","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "LTP_LOOP","ID" : "28","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_apply_rstdp_reward_fu_1587","ID" : "29","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "RSTDP_CONN_LOOP","ID" : "30","Type" : "no",
			"SubLoops" : [
			{"Name" : "RSTDP_OUTER","ID" : "31","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_apply_rstdp_reward_Pipeline_RSTDP_INNER_fu_262","ID" : "32","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "RSTDP_INNER","ID" : "33","Type" : "pipeline"},]},]},]},]},
	{"Name" : "grp_decay_eligibility_traces_fu_1627","ID" : "34","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_decay_eligibility_traces_Pipeline_DECAY_PRE_fu_16","ID" : "35","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "DECAY_PRE","ID" : "36","Type" : "pipeline"},]},
			{"Name" : "grp_decay_eligibility_traces_Pipeline_DECAY_POST_fu_22","ID" : "37","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "DECAY_POST","ID" : "38","Type" : "pipeline"},]},]},]},]
}]}