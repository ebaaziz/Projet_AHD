set moduleName KPN
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_none
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 15
set C_modelName {KPN}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict layer_conv1_weights { MEM_WIDTH 16 MEM_SIZE 1728 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv1_biases { MEM_WIDTH 16 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv2_weights { MEM_WIDTH 16 MEM_SIZE 36864 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv2_biases { MEM_WIDTH 16 MEM_SIZE 128 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv3_weights { MEM_WIDTH 16 MEM_SIZE 73728 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_conv3_biases { MEM_WIDTH 16 MEM_SIZE 128 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_dense1_weights { MEM_WIDTH 16 MEM_SIZE 32768 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_dense1_biases { MEM_WIDTH 16 MEM_SIZE 128 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_dense2_weights { MEM_WIDTH 16 MEM_SIZE 1280 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict layer_dense2_biases { MEM_WIDTH 16 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ image_stream int 32 regular {fifo 0 volatile }  }
	{ layer_conv1_weights int 16 regular {array 864 { 1 1 } 1 1 stable  }  }
	{ layer_conv1_biases int 16 regular {array 32 { 1 3 } 1 1 stable  }  }
	{ layer_conv2_weights int 16 regular {array 18432 { 1 1 } 1 1 stable  }  }
	{ layer_conv2_biases int 16 regular {array 64 { 1 3 } 1 1 stable  }  }
	{ layer_conv3_weights int 16 regular {array 36864 { 1 1 } 1 1 stable  }  }
	{ layer_conv3_biases int 16 regular {array 64 { 1 3 } 1 1 stable  }  }
	{ layer_dense1_weights int 16 regular {array 16384 { 1 3 } 1 1 stable  }  }
	{ layer_dense1_biases int 16 regular {array 64 { 1 3 } 1 1 stable  }  }
	{ result_stream int 32 regular {fifo 1 volatile }  }
	{ layer_dense2_weights int 16 regular {array 640 { 1 3 } 1 1 stable  }  }
	{ layer_dense2_biases int 16 regular {array 10 { 1 3 } 1 1 stable  }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "image_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv1_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv1_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv2_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv2_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv3_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv3_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense1_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense1_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "result_stream", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "layer_dense2_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense2_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 109
set portList { 
	{ image_stream_dout sc_in sc_lv 32 signal 0 } 
	{ image_stream_empty_n sc_in sc_logic 1 signal 0 } 
	{ image_stream_read sc_out sc_logic 1 signal 0 } 
	{ layer_conv1_weights_address0 sc_out sc_lv 10 signal 1 } 
	{ layer_conv1_weights_ce0 sc_out sc_logic 1 signal 1 } 
	{ layer_conv1_weights_d0 sc_out sc_lv 16 signal 1 } 
	{ layer_conv1_weights_q0 sc_in sc_lv 16 signal 1 } 
	{ layer_conv1_weights_we0 sc_out sc_logic 1 signal 1 } 
	{ layer_conv1_weights_address1 sc_out sc_lv 10 signal 1 } 
	{ layer_conv1_weights_ce1 sc_out sc_logic 1 signal 1 } 
	{ layer_conv1_weights_d1 sc_out sc_lv 16 signal 1 } 
	{ layer_conv1_weights_q1 sc_in sc_lv 16 signal 1 } 
	{ layer_conv1_weights_we1 sc_out sc_logic 1 signal 1 } 
	{ layer_conv1_biases_address0 sc_out sc_lv 5 signal 2 } 
	{ layer_conv1_biases_ce0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_biases_d0 sc_out sc_lv 16 signal 2 } 
	{ layer_conv1_biases_q0 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_biases_we0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_biases_address1 sc_out sc_lv 5 signal 2 } 
	{ layer_conv1_biases_ce1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_biases_d1 sc_out sc_lv 16 signal 2 } 
	{ layer_conv1_biases_q1 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_biases_we1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv2_weights_address0 sc_out sc_lv 15 signal 3 } 
	{ layer_conv2_weights_ce0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_weights_d0 sc_out sc_lv 16 signal 3 } 
	{ layer_conv2_weights_q0 sc_in sc_lv 16 signal 3 } 
	{ layer_conv2_weights_we0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_weights_address1 sc_out sc_lv 15 signal 3 } 
	{ layer_conv2_weights_ce1 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_weights_d1 sc_out sc_lv 16 signal 3 } 
	{ layer_conv2_weights_q1 sc_in sc_lv 16 signal 3 } 
	{ layer_conv2_weights_we1 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_biases_address0 sc_out sc_lv 6 signal 4 } 
	{ layer_conv2_biases_ce0 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_biases_d0 sc_out sc_lv 16 signal 4 } 
	{ layer_conv2_biases_q0 sc_in sc_lv 16 signal 4 } 
	{ layer_conv2_biases_we0 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_biases_address1 sc_out sc_lv 6 signal 4 } 
	{ layer_conv2_biases_ce1 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_biases_d1 sc_out sc_lv 16 signal 4 } 
	{ layer_conv2_biases_q1 sc_in sc_lv 16 signal 4 } 
	{ layer_conv2_biases_we1 sc_out sc_logic 1 signal 4 } 
	{ layer_conv3_weights_address0 sc_out sc_lv 16 signal 5 } 
	{ layer_conv3_weights_ce0 sc_out sc_logic 1 signal 5 } 
	{ layer_conv3_weights_d0 sc_out sc_lv 16 signal 5 } 
	{ layer_conv3_weights_q0 sc_in sc_lv 16 signal 5 } 
	{ layer_conv3_weights_we0 sc_out sc_logic 1 signal 5 } 
	{ layer_conv3_weights_address1 sc_out sc_lv 16 signal 5 } 
	{ layer_conv3_weights_ce1 sc_out sc_logic 1 signal 5 } 
	{ layer_conv3_weights_d1 sc_out sc_lv 16 signal 5 } 
	{ layer_conv3_weights_q1 sc_in sc_lv 16 signal 5 } 
	{ layer_conv3_weights_we1 sc_out sc_logic 1 signal 5 } 
	{ layer_conv3_biases_address0 sc_out sc_lv 6 signal 6 } 
	{ layer_conv3_biases_ce0 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_biases_d0 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_biases_q0 sc_in sc_lv 16 signal 6 } 
	{ layer_conv3_biases_we0 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_biases_address1 sc_out sc_lv 6 signal 6 } 
	{ layer_conv3_biases_ce1 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_biases_d1 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_biases_q1 sc_in sc_lv 16 signal 6 } 
	{ layer_conv3_biases_we1 sc_out sc_logic 1 signal 6 } 
	{ layer_dense1_weights_address0 sc_out sc_lv 14 signal 7 } 
	{ layer_dense1_weights_ce0 sc_out sc_logic 1 signal 7 } 
	{ layer_dense1_weights_d0 sc_out sc_lv 16 signal 7 } 
	{ layer_dense1_weights_q0 sc_in sc_lv 16 signal 7 } 
	{ layer_dense1_weights_we0 sc_out sc_logic 1 signal 7 } 
	{ layer_dense1_weights_address1 sc_out sc_lv 14 signal 7 } 
	{ layer_dense1_weights_ce1 sc_out sc_logic 1 signal 7 } 
	{ layer_dense1_weights_d1 sc_out sc_lv 16 signal 7 } 
	{ layer_dense1_weights_q1 sc_in sc_lv 16 signal 7 } 
	{ layer_dense1_weights_we1 sc_out sc_logic 1 signal 7 } 
	{ layer_dense1_biases_address0 sc_out sc_lv 6 signal 8 } 
	{ layer_dense1_biases_ce0 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_biases_d0 sc_out sc_lv 16 signal 8 } 
	{ layer_dense1_biases_q0 sc_in sc_lv 16 signal 8 } 
	{ layer_dense1_biases_we0 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_biases_address1 sc_out sc_lv 6 signal 8 } 
	{ layer_dense1_biases_ce1 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_biases_d1 sc_out sc_lv 16 signal 8 } 
	{ layer_dense1_biases_q1 sc_in sc_lv 16 signal 8 } 
	{ layer_dense1_biases_we1 sc_out sc_logic 1 signal 8 } 
	{ result_stream_din sc_out sc_lv 32 signal 9 } 
	{ result_stream_full_n sc_in sc_logic 1 signal 9 } 
	{ result_stream_write sc_out sc_logic 1 signal 9 } 
	{ layer_dense2_weights_address0 sc_out sc_lv 10 signal 10 } 
	{ layer_dense2_weights_ce0 sc_out sc_logic 1 signal 10 } 
	{ layer_dense2_weights_d0 sc_out sc_lv 16 signal 10 } 
	{ layer_dense2_weights_q0 sc_in sc_lv 16 signal 10 } 
	{ layer_dense2_weights_we0 sc_out sc_logic 1 signal 10 } 
	{ layer_dense2_weights_address1 sc_out sc_lv 10 signal 10 } 
	{ layer_dense2_weights_ce1 sc_out sc_logic 1 signal 10 } 
	{ layer_dense2_weights_d1 sc_out sc_lv 16 signal 10 } 
	{ layer_dense2_weights_q1 sc_in sc_lv 16 signal 10 } 
	{ layer_dense2_weights_we1 sc_out sc_logic 1 signal 10 } 
	{ layer_dense2_biases_address0 sc_out sc_lv 4 signal 11 } 
	{ layer_dense2_biases_ce0 sc_out sc_logic 1 signal 11 } 
	{ layer_dense2_biases_d0 sc_out sc_lv 16 signal 11 } 
	{ layer_dense2_biases_q0 sc_in sc_lv 16 signal 11 } 
	{ layer_dense2_biases_we0 sc_out sc_logic 1 signal 11 } 
	{ layer_dense2_biases_address1 sc_out sc_lv 4 signal 11 } 
	{ layer_dense2_biases_ce1 sc_out sc_logic 1 signal 11 } 
	{ layer_dense2_biases_d1 sc_out sc_lv 16 signal 11 } 
	{ layer_dense2_biases_q1 sc_in sc_lv 16 signal 11 } 
	{ layer_dense2_biases_we1 sc_out sc_logic 1 signal 11 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
}
set NewPortList {[ 
	{ "name": "image_stream_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_stream", "role": "dout" }} , 
 	{ "name": "image_stream_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_stream", "role": "empty_n" }} , 
 	{ "name": "image_stream_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_stream", "role": "read" }} , 
 	{ "name": "layer_conv1_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "address0" }} , 
 	{ "name": "layer_conv1_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "ce0" }} , 
 	{ "name": "layer_conv1_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "d0" }} , 
 	{ "name": "layer_conv1_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "q0" }} , 
 	{ "name": "layer_conv1_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "we0" }} , 
 	{ "name": "layer_conv1_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "address1" }} , 
 	{ "name": "layer_conv1_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "ce1" }} , 
 	{ "name": "layer_conv1_weights_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "d1" }} , 
 	{ "name": "layer_conv1_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "q1" }} , 
 	{ "name": "layer_conv1_weights_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_weights", "role": "we1" }} , 
 	{ "name": "layer_conv1_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "address0" }} , 
 	{ "name": "layer_conv1_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "ce0" }} , 
 	{ "name": "layer_conv1_biases_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "d0" }} , 
 	{ "name": "layer_conv1_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "q0" }} , 
 	{ "name": "layer_conv1_biases_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "we0" }} , 
 	{ "name": "layer_conv1_biases_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "address1" }} , 
 	{ "name": "layer_conv1_biases_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "ce1" }} , 
 	{ "name": "layer_conv1_biases_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "d1" }} , 
 	{ "name": "layer_conv1_biases_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "q1" }} , 
 	{ "name": "layer_conv1_biases_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv1_biases", "role": "we1" }} , 
 	{ "name": "layer_conv2_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "address0" }} , 
 	{ "name": "layer_conv2_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "ce0" }} , 
 	{ "name": "layer_conv2_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "d0" }} , 
 	{ "name": "layer_conv2_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "q0" }} , 
 	{ "name": "layer_conv2_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "we0" }} , 
 	{ "name": "layer_conv2_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "address1" }} , 
 	{ "name": "layer_conv2_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "ce1" }} , 
 	{ "name": "layer_conv2_weights_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "d1" }} , 
 	{ "name": "layer_conv2_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "q1" }} , 
 	{ "name": "layer_conv2_weights_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_weights", "role": "we1" }} , 
 	{ "name": "layer_conv2_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "address0" }} , 
 	{ "name": "layer_conv2_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "ce0" }} , 
 	{ "name": "layer_conv2_biases_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "d0" }} , 
 	{ "name": "layer_conv2_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "q0" }} , 
 	{ "name": "layer_conv2_biases_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "we0" }} , 
 	{ "name": "layer_conv2_biases_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "address1" }} , 
 	{ "name": "layer_conv2_biases_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "ce1" }} , 
 	{ "name": "layer_conv2_biases_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "d1" }} , 
 	{ "name": "layer_conv2_biases_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "q1" }} , 
 	{ "name": "layer_conv2_biases_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv2_biases", "role": "we1" }} , 
 	{ "name": "layer_conv3_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "address0" }} , 
 	{ "name": "layer_conv3_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "ce0" }} , 
 	{ "name": "layer_conv3_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "d0" }} , 
 	{ "name": "layer_conv3_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "q0" }} , 
 	{ "name": "layer_conv3_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "we0" }} , 
 	{ "name": "layer_conv3_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "address1" }} , 
 	{ "name": "layer_conv3_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "ce1" }} , 
 	{ "name": "layer_conv3_weights_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "d1" }} , 
 	{ "name": "layer_conv3_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "q1" }} , 
 	{ "name": "layer_conv3_weights_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_weights", "role": "we1" }} , 
 	{ "name": "layer_conv3_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "address0" }} , 
 	{ "name": "layer_conv3_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "ce0" }} , 
 	{ "name": "layer_conv3_biases_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "d0" }} , 
 	{ "name": "layer_conv3_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "q0" }} , 
 	{ "name": "layer_conv3_biases_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "we0" }} , 
 	{ "name": "layer_conv3_biases_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "address1" }} , 
 	{ "name": "layer_conv3_biases_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "ce1" }} , 
 	{ "name": "layer_conv3_biases_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "d1" }} , 
 	{ "name": "layer_conv3_biases_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "q1" }} , 
 	{ "name": "layer_conv3_biases_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_conv3_biases", "role": "we1" }} , 
 	{ "name": "layer_dense1_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":14, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "address0" }} , 
 	{ "name": "layer_dense1_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "ce0" }} , 
 	{ "name": "layer_dense1_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "d0" }} , 
 	{ "name": "layer_dense1_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "q0" }} , 
 	{ "name": "layer_dense1_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "we0" }} , 
 	{ "name": "layer_dense1_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":14, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "address1" }} , 
 	{ "name": "layer_dense1_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "ce1" }} , 
 	{ "name": "layer_dense1_weights_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "d1" }} , 
 	{ "name": "layer_dense1_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "q1" }} , 
 	{ "name": "layer_dense1_weights_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_weights", "role": "we1" }} , 
 	{ "name": "layer_dense1_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "address0" }} , 
 	{ "name": "layer_dense1_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "ce0" }} , 
 	{ "name": "layer_dense1_biases_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "d0" }} , 
 	{ "name": "layer_dense1_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "q0" }} , 
 	{ "name": "layer_dense1_biases_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "we0" }} , 
 	{ "name": "layer_dense1_biases_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "address1" }} , 
 	{ "name": "layer_dense1_biases_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "ce1" }} , 
 	{ "name": "layer_dense1_biases_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "d1" }} , 
 	{ "name": "layer_dense1_biases_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "q1" }} , 
 	{ "name": "layer_dense1_biases_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense1_biases", "role": "we1" }} , 
 	{ "name": "result_stream_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result_stream", "role": "din" }} , 
 	{ "name": "result_stream_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result_stream", "role": "full_n" }} , 
 	{ "name": "result_stream_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result_stream", "role": "write" }} , 
 	{ "name": "layer_dense2_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "address0" }} , 
 	{ "name": "layer_dense2_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "ce0" }} , 
 	{ "name": "layer_dense2_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "d0" }} , 
 	{ "name": "layer_dense2_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "q0" }} , 
 	{ "name": "layer_dense2_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "we0" }} , 
 	{ "name": "layer_dense2_weights_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "address1" }} , 
 	{ "name": "layer_dense2_weights_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "ce1" }} , 
 	{ "name": "layer_dense2_weights_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "d1" }} , 
 	{ "name": "layer_dense2_weights_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "q1" }} , 
 	{ "name": "layer_dense2_weights_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_weights", "role": "we1" }} , 
 	{ "name": "layer_dense2_biases_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "address0" }} , 
 	{ "name": "layer_dense2_biases_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "ce0" }} , 
 	{ "name": "layer_dense2_biases_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "d0" }} , 
 	{ "name": "layer_dense2_biases_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "q0" }} , 
 	{ "name": "layer_dense2_biases_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "we0" }} , 
 	{ "name": "layer_dense2_biases_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "address1" }} , 
 	{ "name": "layer_dense2_biases_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "ce1" }} , 
 	{ "name": "layer_dense2_biases_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "d1" }} , 
 	{ "name": "layer_dense2_biases_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "q1" }} , 
 	{ "name": "layer_dense2_biases_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "layer_dense2_biases", "role": "we1" }} , 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	KPN {
		image_stream {Type I LastRead 13 FirstWrite -1}
		layer_conv1_weights {Type I LastRead 25 FirstWrite -1}
		layer_conv1_biases {Type I LastRead 27 FirstWrite -1}
		layer_conv2_weights {Type I LastRead 23 FirstWrite -1}
		layer_conv2_biases {Type I LastRead 25 FirstWrite -1}
		layer_conv3_weights {Type I LastRead 15 FirstWrite -1}
		layer_conv3_biases {Type I LastRead 17 FirstWrite -1}
		layer_dense1_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense1_biases {Type I LastRead 5 FirstWrite -1}
		result_stream {Type O LastRead -1 FirstWrite 35}
		layer_dense2_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense2_biases {Type I LastRead 5 FirstWrite -1}}
	convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s {
		image_stream {Type I LastRead 13 FirstWrite -1}
		conv1_stream {Type O LastRead -1 FirstWrite 29}
		layer_conv1_weights {Type I LastRead 25 FirstWrite -1}
		layer_conv1_biases {Type I LastRead 27 FirstWrite -1}}
	max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s {
		conv1_stream {Type I LastRead 3 FirstWrite -1}
		max1_stream {Type O LastRead -1 FirstWrite 4}}
	convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s {
		max1_stream {Type I LastRead 12 FirstWrite -1}
		conv2_stream {Type O LastRead -1 FirstWrite 27}
		layer_conv2_weights {Type I LastRead 23 FirstWrite -1}
		layer_conv2_biases {Type I LastRead 25 FirstWrite -1}}
	max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s {
		conv2_stream {Type I LastRead 3 FirstWrite -1}
		max2_stream {Type O LastRead -1 FirstWrite 4}}
	convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s {
		max2_stream {Type I LastRead 5 FirstWrite -1}
		conv3_stream {Type O LastRead -1 FirstWrite 19}
		layer_conv3_weights {Type I LastRead 15 FirstWrite -1}
		layer_conv3_biases {Type I LastRead 17 FirstWrite -1}}
	max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s {
		conv3_stream {Type I LastRead 3 FirstWrite -1}
		max3_stream {Type O LastRead -1 FirstWrite 4}}
	dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s {
		max3_stream {Type I LastRead 4 FirstWrite -1}
		dense1_stream {Type O LastRead -1 FirstWrite 17}
		layer_dense1_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense1_biases {Type I LastRead 5 FirstWrite -1}}
	dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s {
		dense1_stream {Type I LastRead 4 FirstWrite -1}
		result_stream {Type O LastRead -1 FirstWrite 35}
		layer_dense2_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense2_biases {Type I LastRead 5 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2244062", "Max" : "2244062"}
	, {"Name" : "Interval", "Min" : "1565033", "Max" : "1565033"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	image_stream { ap_fifo {  { image_stream_dout fifo_data_in 0 32 }  { image_stream_empty_n fifo_status 0 1 }  { image_stream_read fifo_port_we 1 1 } } }
	layer_conv1_weights { ap_stable {  { layer_conv1_weights_address0 mem_address 1 10 }  { layer_conv1_weights_ce0 mem_ce 1 1 }  { layer_conv1_weights_d0 mem_din 1 16 }  { layer_conv1_weights_q0 mem_dout 0 16 }  { layer_conv1_weights_we0 mem_we 1 1 }  { layer_conv1_weights_address1 MemPortADDR2 1 10 }  { layer_conv1_weights_ce1 MemPortCE2 1 1 }  { layer_conv1_weights_d1 mem_din 1 16 }  { layer_conv1_weights_q1 MemPortDOUT2 0 16 }  { layer_conv1_weights_we1 mem_we 1 1 } } }
	layer_conv1_biases { ap_stable {  { layer_conv1_biases_address0 mem_address 1 5 }  { layer_conv1_biases_ce0 mem_ce 1 1 }  { layer_conv1_biases_d0 mem_din 1 16 }  { layer_conv1_biases_q0 mem_dout 0 16 }  { layer_conv1_biases_we0 mem_we 1 1 }  { layer_conv1_biases_address1 mem_address 1 5 }  { layer_conv1_biases_ce1 mem_ce 1 1 }  { layer_conv1_biases_d1 mem_din 1 16 }  { layer_conv1_biases_q1 mem_dout 0 16 }  { layer_conv1_biases_we1 mem_we 1 1 } } }
	layer_conv2_weights { ap_stable {  { layer_conv2_weights_address0 mem_address 1 15 }  { layer_conv2_weights_ce0 mem_ce 1 1 }  { layer_conv2_weights_d0 mem_din 1 16 }  { layer_conv2_weights_q0 mem_dout 0 16 }  { layer_conv2_weights_we0 mem_we 1 1 }  { layer_conv2_weights_address1 MemPortADDR2 1 15 }  { layer_conv2_weights_ce1 MemPortCE2 1 1 }  { layer_conv2_weights_d1 mem_din 1 16 }  { layer_conv2_weights_q1 MemPortDOUT2 0 16 }  { layer_conv2_weights_we1 mem_we 1 1 } } }
	layer_conv2_biases { ap_stable {  { layer_conv2_biases_address0 mem_address 1 6 }  { layer_conv2_biases_ce0 mem_ce 1 1 }  { layer_conv2_biases_d0 mem_din 1 16 }  { layer_conv2_biases_q0 mem_dout 0 16 }  { layer_conv2_biases_we0 mem_we 1 1 }  { layer_conv2_biases_address1 mem_address 1 6 }  { layer_conv2_biases_ce1 mem_ce 1 1 }  { layer_conv2_biases_d1 mem_din 1 16 }  { layer_conv2_biases_q1 mem_dout 0 16 }  { layer_conv2_biases_we1 mem_we 1 1 } } }
	layer_conv3_weights { ap_stable {  { layer_conv3_weights_address0 mem_address 1 16 }  { layer_conv3_weights_ce0 mem_ce 1 1 }  { layer_conv3_weights_d0 mem_din 1 16 }  { layer_conv3_weights_q0 mem_dout 0 16 }  { layer_conv3_weights_we0 mem_we 1 1 }  { layer_conv3_weights_address1 MemPortADDR2 1 16 }  { layer_conv3_weights_ce1 MemPortCE2 1 1 }  { layer_conv3_weights_d1 mem_din 1 16 }  { layer_conv3_weights_q1 MemPortDOUT2 0 16 }  { layer_conv3_weights_we1 mem_we 1 1 } } }
	layer_conv3_biases { ap_stable {  { layer_conv3_biases_address0 mem_address 1 6 }  { layer_conv3_biases_ce0 mem_ce 1 1 }  { layer_conv3_biases_d0 mem_din 1 16 }  { layer_conv3_biases_q0 mem_dout 0 16 }  { layer_conv3_biases_we0 mem_we 1 1 }  { layer_conv3_biases_address1 mem_address 1 6 }  { layer_conv3_biases_ce1 mem_ce 1 1 }  { layer_conv3_biases_d1 mem_din 1 16 }  { layer_conv3_biases_q1 mem_dout 0 16 }  { layer_conv3_biases_we1 mem_we 1 1 } } }
	layer_dense1_weights { ap_stable {  { layer_dense1_weights_address0 mem_address 1 14 }  { layer_dense1_weights_ce0 mem_ce 1 1 }  { layer_dense1_weights_d0 mem_din 1 16 }  { layer_dense1_weights_q0 mem_dout 0 16 }  { layer_dense1_weights_we0 mem_we 1 1 }  { layer_dense1_weights_address1 mem_address 1 14 }  { layer_dense1_weights_ce1 mem_ce 1 1 }  { layer_dense1_weights_d1 mem_din 1 16 }  { layer_dense1_weights_q1 mem_dout 0 16 }  { layer_dense1_weights_we1 mem_we 1 1 } } }
	layer_dense1_biases { ap_stable {  { layer_dense1_biases_address0 mem_address 1 6 }  { layer_dense1_biases_ce0 mem_ce 1 1 }  { layer_dense1_biases_d0 mem_din 1 16 }  { layer_dense1_biases_q0 mem_dout 0 16 }  { layer_dense1_biases_we0 mem_we 1 1 }  { layer_dense1_biases_address1 mem_address 1 6 }  { layer_dense1_biases_ce1 mem_ce 1 1 }  { layer_dense1_biases_d1 mem_din 1 16 }  { layer_dense1_biases_q1 mem_dout 0 16 }  { layer_dense1_biases_we1 mem_we 1 1 } } }
	result_stream { ap_fifo {  { result_stream_din fifo_data_in 1 32 }  { result_stream_full_n fifo_status 0 1 }  { result_stream_write fifo_port_we 1 1 } } }
	layer_dense2_weights { ap_stable {  { layer_dense2_weights_address0 mem_address 1 10 }  { layer_dense2_weights_ce0 mem_ce 1 1 }  { layer_dense2_weights_d0 mem_din 1 16 }  { layer_dense2_weights_q0 mem_dout 0 16 }  { layer_dense2_weights_we0 mem_we 1 1 }  { layer_dense2_weights_address1 mem_address 1 10 }  { layer_dense2_weights_ce1 mem_ce 1 1 }  { layer_dense2_weights_d1 mem_din 1 16 }  { layer_dense2_weights_q1 mem_dout 0 16 }  { layer_dense2_weights_we1 mem_we 1 1 } } }
	layer_dense2_biases { ap_stable {  { layer_dense2_biases_address0 mem_address 1 4 }  { layer_dense2_biases_ce0 mem_ce 1 1 }  { layer_dense2_biases_d0 mem_din 1 16 }  { layer_dense2_biases_q0 mem_dout 0 16 }  { layer_dense2_biases_we0 mem_we 1 1 }  { layer_dense2_biases_address1 mem_address 1 4 }  { layer_dense2_biases_ce1 mem_ce 1 1 }  { layer_dense2_biases_d1 mem_din 1 16 }  { layer_dense2_biases_q1 mem_dout 0 16 }  { layer_dense2_biases_we1 mem_we 1 1 } } }
}
