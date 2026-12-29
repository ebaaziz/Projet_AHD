set moduleName convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s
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
set C_modelName {convolution2d_stream<15,15,32,64,ap_fixed,ap_fixed<16,2,5,3,0>>}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict layer_conv2_weights { MEM_WIDTH 16 MEM_SIZE 36864 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv2_biases { MEM_WIDTH 16 MEM_SIZE 128 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ max1_stream int 32 regular {fifo 0 volatile }  }
	{ conv2_stream int 32 regular {fifo 1 volatile }  }
	{ layer_conv2_weights int 16 regular {array 18432 { 1 1 } 1 1 stable  }  }
	{ layer_conv2_biases int 16 regular {array 64 { 1 3 } 1 1 stable  }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "max1_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "conv2_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "layer_conv2_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv2_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} ]}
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
	{ max1_stream_dout sc_in sc_lv 32 signal 0 } 
	{ max1_stream_empty_n sc_in sc_logic 1 signal 0 } 
	{ max1_stream_read sc_out sc_logic 1 signal 0 } 
	{ max1_stream_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ max1_stream_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ conv2_stream_din sc_out sc_lv 32 signal 1 } 
	{ conv2_stream_full_n sc_in sc_logic 1 signal 1 } 
	{ conv2_stream_write sc_out sc_logic 1 signal 1 } 
	{ conv2_stream_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ conv2_stream_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ layer_conv2_weights_address0 sc_out sc_lv 15 signal 2 } 
	{ layer_conv2_weights_ce0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv2_weights_q0 sc_in sc_lv 16 signal 2 } 
	{ layer_conv2_weights_address1 sc_out sc_lv 15 signal 2 } 
	{ layer_conv2_weights_ce1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv2_weights_q1 sc_in sc_lv 16 signal 2 } 
	{ layer_conv2_biases_address0 sc_out sc_lv 6 signal 3 } 
	{ layer_conv2_biases_ce0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_biases_q0 sc_in sc_lv 16 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "max1_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "max1_stream", "role": "dout" }} , 
 	{ "name": "max1_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "max1_stream", "role": "empty_n" }} , 
 	{ "name": "max1_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "max1_stream", "role": "read" }} , 
 	{ "name": "max1_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "max1_stream", "role": "num_data_valid" }} , 
 	{ "name": "max1_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "max1_stream", "role": "fifo_cap" }} , 
 	{ "name": "conv2_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv2_stream", "role": "din" }} , 
 	{ "name": "conv2_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv2_stream", "role": "full_n" }} , 
 	{ "name": "conv2_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv2_stream", "role": "write" }} , 
 	{ "name": "conv2_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv2_stream", "role": "num_data_valid" }} , 
 	{ "name": "conv2_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv2_stream", "role": "fifo_cap" }} , 
 	{ "name": "layer_conv2_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "address0" }} , 
 	{ "name": "layer_conv2_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "ce0" }} , 
 	{ "name": "layer_conv2_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "q0" }} , 
 	{ "name": "layer_conv2_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "address1" }} , 
 	{ "name": "layer_conv2_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "ce1" }} , 
 	{ "name": "layer_conv2_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "q1" }} , 
 	{ "name": "layer_conv2_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "address0" }} , 
 	{ "name": "layer_conv2_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "ce0" }} , 
 	{ "name": "layer_conv2_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
	convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s {
		max1_stream {Type I LastRead 12 FirstWrite -1}
		conv2_stream {Type O LastRead -1 FirstWrite 27}
		layer_conv2_weights {Type I LastRead 23 FirstWrite -1}
		layer_conv2_biases {Type I LastRead 25 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "1565032", "Max" : "1565032"}
	, {"Name" : "Interval", "Min" : "1565032", "Max" : "1565032"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
	{"Pipeline" : "1", "EnableSignal" : "ap_enable_pp1"}
	{"Pipeline" : "2", "EnableSignal" : "ap_enable_pp2"}
]}

set Spec2ImplPortList { 
	max1_stream { ap_fifo {  { max1_stream_dout fifo_data_in 0 32 }  { max1_stream_empty_n fifo_status 0 1 }  { max1_stream_read fifo_port_we 1 1 }  { max1_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { max1_stream_fifo_cap fifo_update 0 3 } } }
	conv2_stream { ap_fifo {  { conv2_stream_din fifo_data_in 1 32 }  { conv2_stream_full_n fifo_status 0 1 }  { conv2_stream_write fifo_port_we 1 1 }  { conv2_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { conv2_stream_fifo_cap fifo_update 0 3 } } }
	layer_conv2_weights { ap_stable {  { layer_conv2_weights_address0 mem_address 1 15 }  { layer_conv2_weights_ce0 mem_ce 1 1 }  { layer_conv2_weights_q0 mem_dout 0 16 }  { layer_conv2_weights_address1 MemPortADDR2 1 15 }  { layer_conv2_weights_ce1 MemPortCE2 1 1 }  { layer_conv2_weights_q1 MemPortDOUT2 0 16 } } }
	layer_conv2_biases { ap_stable {  { layer_conv2_biases_address0 mem_address 1 6 }  { layer_conv2_biases_ce0 mem_ce 1 1 }  { layer_conv2_biases_q0 mem_dout 0 16 } } }
}
