set moduleName convolution2d
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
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
set cdfgNum 7
set C_modelName {convolution2d}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict image_r { MEM_WIDTH 32 MEM_SIZE 12288 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict result { MEM_WIDTH 32 MEM_SIZE 14400 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict weights { MEM_WIDTH 32 MEM_SIZE 432 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ image_r int 32 regular {array 3072 { 1 3 } 1 1 }  }
	{ result int 32 regular {array 3600 { 0 3 } 0 1 }  }
	{ weights int 32 regular {array 108 { 1 3 } 1 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "image_r", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "result", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "weights", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 16
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ image_r_address0 sc_out sc_lv 12 signal 0 } 
	{ image_r_ce0 sc_out sc_logic 1 signal 0 } 
	{ image_r_q0 sc_in sc_lv 32 signal 0 } 
	{ result_address0 sc_out sc_lv 12 signal 1 } 
	{ result_ce0 sc_out sc_logic 1 signal 1 } 
	{ result_we0 sc_out sc_logic 1 signal 1 } 
	{ result_d0 sc_out sc_lv 32 signal 1 } 
	{ weights_address0 sc_out sc_lv 7 signal 2 } 
	{ weights_ce0 sc_out sc_logic 1 signal 2 } 
	{ weights_q0 sc_in sc_lv 32 signal 2 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "image_r_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "image_r", "role": "address0" }} , 
 	{ "name": "image_r_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_r", "role": "ce0" }} , 
 	{ "name": "image_r_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_r", "role": "q0" }} , 
 	{ "name": "result_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "result", "role": "address0" }} , 
 	{ "name": "result_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "ce0" }} , 
 	{ "name": "result_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "we0" }} , 
 	{ "name": "result_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "d0" }} , 
 	{ "name": "weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "weights", "role": "address0" }} , 
 	{ "name": "weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weights", "role": "ce0" }} , 
 	{ "name": "weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "weights", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
	convolution2d {
		image_r {Type I LastRead 9 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 16}
		weights {Type I LastRead 3 FirstWrite -1}}
	convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s {
		image_r {Type I LastRead 9 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 16}
		weights {Type I LastRead 3 FirstWrite -1}}
	convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO_1 {
		local_input_layer {Type O LastRead -1 FirstWrite 10}
		local_input_layer_1 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_2 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_3 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_4 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_5 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_6 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_7 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_8 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_9 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_10 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_11 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_12 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_13 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_14 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_15 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_16 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_17 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_18 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_19 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_20 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_21 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_22 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_23 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_24 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_25 {Type O LastRead -1 FirstWrite 10}
		local_input_layer_26 {Type O LastRead -1 FirstWrite 10}
		image_r {Type I LastRead 9 FirstWrite -1}}
	convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO {
		local_weights {Type O LastRead -1 FirstWrite 4}
		local_weights_1 {Type O LastRead -1 FirstWrite 4}
		local_weights_2 {Type O LastRead -1 FirstWrite 4}
		local_weights_3 {Type O LastRead -1 FirstWrite 4}
		local_weights_4 {Type O LastRead -1 FirstWrite 4}
		local_weights_5 {Type O LastRead -1 FirstWrite 4}
		local_weights_6 {Type O LastRead -1 FirstWrite 4}
		local_weights_7 {Type O LastRead -1 FirstWrite 4}
		local_weights_8 {Type O LastRead -1 FirstWrite 4}
		local_weights_9 {Type O LastRead -1 FirstWrite 4}
		local_weights_10 {Type O LastRead -1 FirstWrite 4}
		local_weights_11 {Type O LastRead -1 FirstWrite 4}
		local_weights_12 {Type O LastRead -1 FirstWrite 4}
		local_weights_13 {Type O LastRead -1 FirstWrite 4}
		local_weights_14 {Type O LastRead -1 FirstWrite 4}
		local_weights_15 {Type O LastRead -1 FirstWrite 4}
		local_weights_16 {Type O LastRead -1 FirstWrite 4}
		local_weights_17 {Type O LastRead -1 FirstWrite 4}
		local_weights_18 {Type O LastRead -1 FirstWrite 4}
		local_weights_19 {Type O LastRead -1 FirstWrite 4}
		local_weights_20 {Type O LastRead -1 FirstWrite 4}
		local_weights_21 {Type O LastRead -1 FirstWrite 4}
		local_weights_22 {Type O LastRead -1 FirstWrite 4}
		local_weights_23 {Type O LastRead -1 FirstWrite 4}
		local_weights_24 {Type O LastRead -1 FirstWrite 4}
		local_weights_25 {Type O LastRead -1 FirstWrite 4}
		local_weights_26 {Type O LastRead -1 FirstWrite 4}
		weights {Type I LastRead 3 FirstWrite -1}}
	convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_loop_outp {
		empty {Type I LastRead 0 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 16}
		local_weights {Type I LastRead 0 FirstWrite -1}
		input_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_9 {Type I LastRead 0 FirstWrite -1}
		input_1_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_18 {Type I LastRead 1 FirstWrite -1}
		input_2_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_1 {Type I LastRead 1 FirstWrite -1}
		input_3_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_10 {Type I LastRead 2 FirstWrite -1}
		input_4_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_19 {Type I LastRead 2 FirstWrite -1}
		input_5_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_2 {Type I LastRead 3 FirstWrite -1}
		input_6_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_11 {Type I LastRead 3 FirstWrite -1}
		input_7_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_20 {Type I LastRead 4 FirstWrite -1}
		input_8_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_3 {Type I LastRead 4 FirstWrite -1}
		input_9_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_12 {Type I LastRead 5 FirstWrite -1}
		input_26_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_21 {Type I LastRead 5 FirstWrite -1}
		input_10_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_4 {Type I LastRead 6 FirstWrite -1}
		input_11_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_13 {Type I LastRead 6 FirstWrite -1}
		input_12_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_22 {Type I LastRead 7 FirstWrite -1}
		input_13_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_5 {Type I LastRead 7 FirstWrite -1}
		input_14_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_14 {Type I LastRead 8 FirstWrite -1}
		input_15_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_23 {Type I LastRead 8 FirstWrite -1}
		input_16_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_6 {Type I LastRead 9 FirstWrite -1}
		input_17_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_15 {Type I LastRead 9 FirstWrite -1}
		input_18_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_24 {Type I LastRead 10 FirstWrite -1}
		input_19_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_7 {Type I LastRead 10 FirstWrite -1}
		input_20_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_16 {Type I LastRead 11 FirstWrite -1}
		input_21_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_25 {Type I LastRead 11 FirstWrite -1}
		input_22_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_8 {Type I LastRead 12 FirstWrite -1}
		input_23_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_17 {Type I LastRead 12 FirstWrite -1}
		input_24_cast {Type I LastRead 0 FirstWrite -1}
		local_weights_26 {Type I LastRead 13 FirstWrite -1}
		sext_ln80 {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "28345", "Max" : "28345"}
	, {"Name" : "Interval", "Min" : "28346", "Max" : "28346"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	image_r { ap_memory {  { image_r_address0 mem_address 1 12 }  { image_r_ce0 mem_ce 1 1 }  { image_r_q0 mem_dout 0 32 } } }
	result { ap_memory {  { result_address0 mem_address 1 12 }  { result_ce0 mem_ce 1 1 }  { result_we0 mem_we 1 1 }  { result_d0 mem_din 1 32 } } }
	weights { ap_memory {  { weights_address0 mem_address 1 7 }  { weights_ce0 mem_ce 1 1 }  { weights_q0 mem_dout 0 32 } } }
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
}
