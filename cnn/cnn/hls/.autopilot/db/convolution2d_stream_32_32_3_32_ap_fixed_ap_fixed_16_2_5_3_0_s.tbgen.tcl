set moduleName convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s
set isTopModule 0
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
set cdfgNum 15
set C_modelName {convolution2d_stream<32,32,3,32,ap_fixed,ap_fixed<16,2,5,3,0>>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict layer_conv1_weights { MEM_WIDTH 16 MEM_SIZE 1728 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv1_biases { MEM_WIDTH 16 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ image_stream int 32 regular {fifo 0 volatile }  }
	{ conv1_stream int 32 regular {fifo 1 volatile }  }
	{ layer_conv1_weights int 16 regular {array 864 { 1 1 } 1 1 stable  }  }
	{ layer_conv1_biases int 16 regular {array 32 { 1 3 } 1 1 stable  }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "image_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "conv1_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "layer_conv1_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv1_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 26
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ image_stream_dout sc_in sc_lv 32 signal 0 } 
	{ image_stream_empty_n sc_in sc_logic 1 signal 0 } 
	{ image_stream_read sc_out sc_logic 1 signal 0 } 
	{ image_stream_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ image_stream_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ conv1_stream_din sc_out sc_lv 32 signal 1 } 
	{ conv1_stream_full_n sc_in sc_logic 1 signal 1 } 
	{ conv1_stream_write sc_out sc_logic 1 signal 1 } 
	{ conv1_stream_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ conv1_stream_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ layer_conv1_weights_address0 sc_out sc_lv 10 signal 2 } 
	{ layer_conv1_weights_ce0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_weights_q0 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_weights_address1 sc_out sc_lv 10 signal 2 } 
	{ layer_conv1_weights_ce1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_weights_q1 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_biases_address0 sc_out sc_lv 5 signal 3 } 
	{ layer_conv1_biases_ce0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv1_biases_q0 sc_in sc_lv 16 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "image_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_stream", "role": "dout" }} , 
 	{ "name": "image_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_stream", "role": "empty_n" }} , 
 	{ "name": "image_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_stream", "role": "read" }} , 
 	{ "name": "image_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "image_stream", "role": "num_data_valid" }} , 
 	{ "name": "image_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "image_stream", "role": "fifo_cap" }} , 
 	{ "name": "conv1_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv1_stream", "role": "din" }} , 
 	{ "name": "conv1_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv1_stream", "role": "full_n" }} , 
 	{ "name": "conv1_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv1_stream", "role": "write" }} , 
 	{ "name": "conv1_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv1_stream", "role": "num_data_valid" }} , 
 	{ "name": "conv1_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv1_stream", "role": "fifo_cap" }} , 
 	{ "name": "layer_conv1_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "address0" }} , 
 	{ "name": "layer_conv1_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "ce0" }} , 
 	{ "name": "layer_conv1_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "q0" }} , 
 	{ "name": "layer_conv1_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "address1" }} , 
 	{ "name": "layer_conv1_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "ce1" }} , 
 	{ "name": "layer_conv1_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "q1" }} , 
 	{ "name": "layer_conv1_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "address0" }} , 
 	{ "name": "layer_conv1_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "ce0" }} , 
 	{ "name": "layer_conv1_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
	convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s {
		image_stream {Type I LastRead 13 FirstWrite -1}
		conv1_stream {Type O LastRead -1 FirstWrite 29}
		layer_conv1_weights {Type I LastRead 25 FirstWrite -1}
		layer_conv1_biases {Type I LastRead 27 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "522285", "Max" : "522285"}
	, {"Name" : "Interval", "Min" : "522285", "Max" : "522285"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
	{"Pipeline" : "1", "EnableSignal" : "ap_enable_pp1"}
	{"Pipeline" : "2", "EnableSignal" : "ap_enable_pp2"}
]}

set Spec2ImplPortList { 
	image_stream { ap_fifo {  { image_stream_dout fifo_data_in 0 32 }  { image_stream_empty_n fifo_status 0 1 }  { image_stream_read fifo_port_we 1 1 }  { image_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { image_stream_fifo_cap fifo_update 0 3 } } }
	conv1_stream { ap_fifo {  { conv1_stream_din fifo_data_in 1 32 }  { conv1_stream_full_n fifo_status 0 1 }  { conv1_stream_write fifo_port_we 1 1 }  { conv1_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { conv1_stream_fifo_cap fifo_update 0 3 } } }
	layer_conv1_weights { ap_stable {  { layer_conv1_weights_address0 mem_address 1 10 }  { layer_conv1_weights_ce0 mem_ce 1 1 }  { layer_conv1_weights_q0 mem_dout 0 16 }  { layer_conv1_weights_address1 MemPortADDR2 1 10 }  { layer_conv1_weights_ce1 MemPortCE2 1 1 }  { layer_conv1_weights_q1 MemPortDOUT2 0 16 } } }
	layer_conv1_biases { ap_stable {  { layer_conv1_biases_address0 mem_address 1 5 }  { layer_conv1_biases_ce0 mem_ce 1 1 }  { layer_conv1_biases_q0 mem_dout 0 16 } } }
}
