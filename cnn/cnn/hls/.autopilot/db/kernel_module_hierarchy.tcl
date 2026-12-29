set ModuleHierarchy {[{
"Name" : "predict", "RefName" : "predict","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "predict_stream_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_U0", "RefName" : "predict_stream_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s","ID" : "1","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "array_to_stream_32_32_3_ap_fixed_32_16_5_3_0_U0", "RefName" : "array_to_stream_32_32_3_ap_fixed_32_16_5_3_0_s","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_36_1_VITIS_LOOP_37_2_VITIS_LOOP_38_3","RefName" : "VITIS_LOOP_36_1_VITIS_LOOP_37_2_VITIS_LOOP_38_3","ID" : "3","Type" : "pipeline"},]},
		{"Name" : "KPN_U0", "RefName" : "KPN","ID" : "4","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_U0", "RefName" : "convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s","ID" : "5","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","RefName" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","ID" : "6","Type" : "pipeline"},
				{"Name" : "loop_output_line","RefName" : "loop_output_line","ID" : "7","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","RefName" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","ID" : "8","Type" : "pipeline"},
				{"Name" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","RefName" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","ID" : "9","Type" : "pipeline"},]},]},
			{"Name" : "max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_U0", "RefName" : "max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s","ID" : "10","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","RefName" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","ID" : "11","Type" : "pipeline"},]},
			{"Name" : "convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_U0", "RefName" : "convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s","ID" : "12","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","RefName" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","ID" : "13","Type" : "pipeline"},
				{"Name" : "loop_output_line","RefName" : "loop_output_line","ID" : "14","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","RefName" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","ID" : "15","Type" : "pipeline"},
				{"Name" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","RefName" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","ID" : "16","Type" : "pipeline"},]},]},
			{"Name" : "max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_U0", "RefName" : "max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s","ID" : "17","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","RefName" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","ID" : "18","Type" : "pipeline"},]},
			{"Name" : "convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_U0", "RefName" : "convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s","ID" : "19","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","RefName" : "VITIS_LOOP_258_1_VITIS_LOOP_259_2_VITIS_LOOP_260_3","ID" : "20","Type" : "pipeline"},
				{"Name" : "loop_output_line","RefName" : "loop_output_line","ID" : "21","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","RefName" : "VITIS_LOOP_270_4_VITIS_LOOP_271_5","ID" : "22","Type" : "pipeline"},
				{"Name" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","RefName" : "loop_output_column_loop_output_depth_loop_kernel_line_loop_kernel_column_loop_input_depth","ID" : "23","Type" : "pipeline"},]},]},
			{"Name" : "max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_U0", "RefName" : "max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s","ID" : "24","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","RefName" : "VITIS_LOOP_76_1_VITIS_LOOP_78_2_VITIS_LOOP_80_3","ID" : "25","Type" : "pipeline"},]},
			{"Name" : "dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_U0", "RefName" : "dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s","ID" : "26","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","RefName" : "Loop 1","ID" : "27","Type" : "pipeline"},
				{"Name" : "VITIS_LOOP_76_1_VITIS_LOOP_81_2","RefName" : "VITIS_LOOP_76_1_VITIS_LOOP_81_2","ID" : "28","Type" : "pipeline"},
				{"Name" : "VITIS_LOOP_89_3","RefName" : "VITIS_LOOP_89_3","ID" : "29","Type" : "pipeline"},]},
			{"Name" : "dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_U0", "RefName" : "dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s","ID" : "30","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","RefName" : "Loop 1","ID" : "31","Type" : "pipeline"},
				{"Name" : "VITIS_LOOP_105_1_VITIS_LOOP_110_2","RefName" : "VITIS_LOOP_105_1_VITIS_LOOP_110_2","ID" : "32","Type" : "pipeline"},
				{"Name" : "VITIS_LOOP_119_3","RefName" : "VITIS_LOOP_119_3","ID" : "33","Type" : "no"},
				{"Name" : "VITIS_LOOP_126_4","RefName" : "VITIS_LOOP_126_4","ID" : "34","Type" : "pipeline"},]},]},
		{"Name" : "stream_to_array_10_ap_fixed_32_16_5_3_0_U0", "RefName" : "stream_to_array_10_ap_fixed_32_16_5_3_0_s","ID" : "35","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_77_1","RefName" : "VITIS_LOOP_77_1","ID" : "36","Type" : "pipeline"},]},]},]
}]}