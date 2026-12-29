set moduleName max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s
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
set C_modelName {max_pool_stream<30, 30, 32, 2, ap_fixed<32, 16, 5, 3, 0> >}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ conv1_stream int 32 regular {fifo 0 volatile }  }
	{ max1_stream int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "conv1_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "max1_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 17
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ conv1_stream_dout sc_in sc_lv 32 signal 0 } 
	{ conv1_stream_empty_n sc_in sc_logic 1 signal 0 } 
	{ conv1_stream_read sc_out sc_logic 1 signal 0 } 
	{ conv1_stream_num_data_valid sc_in sc_lv 3 signal 0 } 
	{ conv1_stream_fifo_cap sc_in sc_lv 3 signal 0 } 
	{ max1_stream_din sc_out sc_lv 32 signal 1 } 
	{ max1_stream_full_n sc_in sc_logic 1 signal 1 } 
	{ max1_stream_write sc_out sc_logic 1 signal 1 } 
	{ max1_stream_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ max1_stream_fifo_cap sc_in sc_lv 3 signal 1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "conv1_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "conv1_stream", "role": "dout" }} , 
 	{ "name": "conv1_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv1_stream", "role": "empty_n" }} , 
 	{ "name": "conv1_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv1_stream", "role": "read" }} , 
 	{ "name": "conv1_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv1_stream", "role": "num_data_valid" }} , 
 	{ "name": "conv1_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "conv1_stream", "role": "fifo_cap" }} , 
 	{ "name": "max1_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "max1_stream", "role": "din" }} , 
 	{ "name": "max1_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "max1_stream", "role": "full_n" }} , 
 	{ "name": "max1_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "max1_stream", "role": "write" }} , 
 	{ "name": "max1_stream_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "max1_stream", "role": "num_data_valid" }} , 
 	{ "name": "max1_stream_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "max1_stream", "role": "fifo_cap" }}  ]}

set ArgLastReadFirstWriteLatency {
	max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s {
		conv1_stream {Type I LastRead 3 FirstWrite -1}
		max1_stream {Type O LastRead -1 FirstWrite 4}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "28804", "Max" : "28804"}
	, {"Name" : "Interval", "Min" : "28804", "Max" : "28804"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	conv1_stream { ap_fifo {  { conv1_stream_dout fifo_data_in 0 32 }  { conv1_stream_empty_n fifo_status 0 1 }  { conv1_stream_read fifo_port_we 1 1 }  { conv1_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { conv1_stream_fifo_cap fifo_update 0 3 } } }
	max1_stream { ap_fifo {  { max1_stream_din fifo_data_in 1 32 }  { max1_stream_full_n fifo_status 0 1 }  { max1_stream_write fifo_port_we 1 1 }  { max1_stream_num_data_valid fifo_status_num_data_valid 0 3 }  { max1_stream_fifo_cap fifo_update 0 3 } } }
}
