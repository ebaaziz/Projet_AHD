set moduleName predict
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type dataflow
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
set C_modelName {predict}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict image_r { MEM_WIDTH 32 MEM_SIZE 12288 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict result { MEM_WIDTH 32 MEM_SIZE 40 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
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
	{ image_r int 32 regular {array 3072 { 1 3 } 1 1 }  }
	{ result int 32 regular {array 10 { 0 3 } 0 1 }  }
	{ layer_conv1_weights int 16 regular {array 864 { 1 1 } 1 1 }  }
	{ layer_conv1_biases int 16 regular {array 32 { 1 3 } 1 1 }  }
	{ layer_conv2_weights int 16 regular {array 18432 { 1 1 } 1 1 }  }
	{ layer_conv2_biases int 16 regular {array 64 { 1 3 } 1 1 }  }
	{ layer_conv3_weights int 16 regular {array 36864 { 1 1 } 1 1 }  }
	{ layer_conv3_biases int 16 regular {array 64 { 1 3 } 1 1 }  }
	{ layer_dense1_weights int 16 regular {array 16384 { 1 3 } 1 1 }  }
	{ layer_dense1_biases int 16 regular {array 64 { 1 3 } 1 1 }  }
	{ layer_dense2_weights int 16 regular {array 640 { 1 3 } 1 1 }  }
	{ layer_dense2_biases int 16 regular {array 10 { 1 3 } 1 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "image_r", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "result", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "layer_conv1_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv1_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv2_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv2_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv3_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_conv3_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense1_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense1_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense2_weights", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "layer_dense2_biases", "interface" : "memory", "bitwidth" : 16, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 126
set portList { 
	{ image_r_address0 sc_out sc_lv 12 signal 0 } 
	{ image_r_ce0 sc_out sc_logic 1 signal 0 } 
	{ image_r_d0 sc_out sc_lv 32 signal 0 } 
	{ image_r_q0 sc_in sc_lv 32 signal 0 } 
	{ image_r_we0 sc_out sc_logic 1 signal 0 } 
	{ image_r_address1 sc_out sc_lv 12 signal 0 } 
	{ image_r_ce1 sc_out sc_logic 1 signal 0 } 
	{ image_r_d1 sc_out sc_lv 32 signal 0 } 
	{ image_r_q1 sc_in sc_lv 32 signal 0 } 
	{ image_r_we1 sc_out sc_logic 1 signal 0 } 
	{ result_address0 sc_out sc_lv 4 signal 1 } 
	{ result_ce0 sc_out sc_logic 1 signal 1 } 
	{ result_d0 sc_out sc_lv 32 signal 1 } 
	{ result_q0 sc_in sc_lv 32 signal 1 } 
	{ result_we0 sc_out sc_logic 1 signal 1 } 
	{ result_address1 sc_out sc_lv 4 signal 1 } 
	{ result_ce1 sc_out sc_logic 1 signal 1 } 
	{ result_d1 sc_out sc_lv 32 signal 1 } 
	{ result_q1 sc_in sc_lv 32 signal 1 } 
	{ result_we1 sc_out sc_logic 1 signal 1 } 
	{ layer_conv1_weights_address0 sc_out sc_lv 10 signal 2 } 
	{ layer_conv1_weights_ce0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_weights_d0 sc_out sc_lv 16 signal 2 } 
	{ layer_conv1_weights_q0 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_weights_we0 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_weights_address1 sc_out sc_lv 10 signal 2 } 
	{ layer_conv1_weights_ce1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_weights_d1 sc_out sc_lv 16 signal 2 } 
	{ layer_conv1_weights_q1 sc_in sc_lv 16 signal 2 } 
	{ layer_conv1_weights_we1 sc_out sc_logic 1 signal 2 } 
	{ layer_conv1_biases_address0 sc_out sc_lv 5 signal 3 } 
	{ layer_conv1_biases_ce0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv1_biases_d0 sc_out sc_lv 16 signal 3 } 
	{ layer_conv1_biases_q0 sc_in sc_lv 16 signal 3 } 
	{ layer_conv1_biases_we0 sc_out sc_logic 1 signal 3 } 
	{ layer_conv1_biases_address1 sc_out sc_lv 5 signal 3 } 
	{ layer_conv1_biases_ce1 sc_out sc_logic 1 signal 3 } 
	{ layer_conv1_biases_d1 sc_out sc_lv 16 signal 3 } 
	{ layer_conv1_biases_q1 sc_in sc_lv 16 signal 3 } 
	{ layer_conv1_biases_we1 sc_out sc_logic 1 signal 3 } 
	{ layer_conv2_weights_address0 sc_out sc_lv 15 signal 4 } 
	{ layer_conv2_weights_ce0 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_weights_d0 sc_out sc_lv 16 signal 4 } 
	{ layer_conv2_weights_q0 sc_in sc_lv 16 signal 4 } 
	{ layer_conv2_weights_we0 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_weights_address1 sc_out sc_lv 15 signal 4 } 
	{ layer_conv2_weights_ce1 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_weights_d1 sc_out sc_lv 16 signal 4 } 
	{ layer_conv2_weights_q1 sc_in sc_lv 16 signal 4 } 
	{ layer_conv2_weights_we1 sc_out sc_logic 1 signal 4 } 
	{ layer_conv2_biases_address0 sc_out sc_lv 6 signal 5 } 
	{ layer_conv2_biases_ce0 sc_out sc_logic 1 signal 5 } 
	{ layer_conv2_biases_d0 sc_out sc_lv 16 signal 5 } 
	{ layer_conv2_biases_q0 sc_in sc_lv 16 signal 5 } 
	{ layer_conv2_biases_we0 sc_out sc_logic 1 signal 5 } 
	{ layer_conv2_biases_address1 sc_out sc_lv 6 signal 5 } 
	{ layer_conv2_biases_ce1 sc_out sc_logic 1 signal 5 } 
	{ layer_conv2_biases_d1 sc_out sc_lv 16 signal 5 } 
	{ layer_conv2_biases_q1 sc_in sc_lv 16 signal 5 } 
	{ layer_conv2_biases_we1 sc_out sc_logic 1 signal 5 } 
	{ layer_conv3_weights_address0 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_weights_ce0 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_weights_d0 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_weights_q0 sc_in sc_lv 16 signal 6 } 
	{ layer_conv3_weights_we0 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_weights_address1 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_weights_ce1 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_weights_d1 sc_out sc_lv 16 signal 6 } 
	{ layer_conv3_weights_q1 sc_in sc_lv 16 signal 6 } 
	{ layer_conv3_weights_we1 sc_out sc_logic 1 signal 6 } 
	{ layer_conv3_biases_address0 sc_out sc_lv 6 signal 7 } 
	{ layer_conv3_biases_ce0 sc_out sc_logic 1 signal 7 } 
	{ layer_conv3_biases_d0 sc_out sc_lv 16 signal 7 } 
	{ layer_conv3_biases_q0 sc_in sc_lv 16 signal 7 } 
	{ layer_conv3_biases_we0 sc_out sc_logic 1 signal 7 } 
	{ layer_conv3_biases_address1 sc_out sc_lv 6 signal 7 } 
	{ layer_conv3_biases_ce1 sc_out sc_logic 1 signal 7 } 
	{ layer_conv3_biases_d1 sc_out sc_lv 16 signal 7 } 
	{ layer_conv3_biases_q1 sc_in sc_lv 16 signal 7 } 
	{ layer_conv3_biases_we1 sc_out sc_logic 1 signal 7 } 
	{ layer_dense1_weights_address0 sc_out sc_lv 14 signal 8 } 
	{ layer_dense1_weights_ce0 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_weights_d0 sc_out sc_lv 16 signal 8 } 
	{ layer_dense1_weights_q0 sc_in sc_lv 16 signal 8 } 
	{ layer_dense1_weights_we0 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_weights_address1 sc_out sc_lv 14 signal 8 } 
	{ layer_dense1_weights_ce1 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_weights_d1 sc_out sc_lv 16 signal 8 } 
	{ layer_dense1_weights_q1 sc_in sc_lv 16 signal 8 } 
	{ layer_dense1_weights_we1 sc_out sc_logic 1 signal 8 } 
	{ layer_dense1_biases_address0 sc_out sc_lv 6 signal 9 } 
	{ layer_dense1_biases_ce0 sc_out sc_logic 1 signal 9 } 
	{ layer_dense1_biases_d0 sc_out sc_lv 16 signal 9 } 
	{ layer_dense1_biases_q0 sc_in sc_lv 16 signal 9 } 
	{ layer_dense1_biases_we0 sc_out sc_logic 1 signal 9 } 
	{ layer_dense1_biases_address1 sc_out sc_lv 6 signal 9 } 
	{ layer_dense1_biases_ce1 sc_out sc_logic 1 signal 9 } 
	{ layer_dense1_biases_d1 sc_out sc_lv 16 signal 9 } 
	{ layer_dense1_biases_q1 sc_in sc_lv 16 signal 9 } 
	{ layer_dense1_biases_we1 sc_out sc_logic 1 signal 9 } 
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
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
}
set NewPortList {[ 
	{ "name": "image_r_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "image_r", "role": "address0" }} , 
 	{ "name": "image_r_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_r", "role": "ce0" }} , 
 	{ "name": "image_r_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_r", "role": "d0" }} , 
 	{ "name": "image_r_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_r", "role": "q0" }} , 
 	{ "name": "image_r_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_r", "role": "we0" }} , 
 	{ "name": "image_r_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "image_r", "role": "address1" }} , 
 	{ "name": "image_r_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_r", "role": "ce1" }} , 
 	{ "name": "image_r_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_r", "role": "d1" }} , 
 	{ "name": "image_r_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "image_r", "role": "q1" }} , 
 	{ "name": "image_r_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "image_r", "role": "we1" }} , 
 	{ "name": "result_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "result", "role": "address0" }} , 
 	{ "name": "result_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "ce0" }} , 
 	{ "name": "result_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "d0" }} , 
 	{ "name": "result_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "q0" }} , 
 	{ "name": "result_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "we0" }} , 
 	{ "name": "result_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "result", "role": "address1" }} , 
 	{ "name": "result_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "ce1" }} , 
 	{ "name": "result_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "d1" }} , 
 	{ "name": "result_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "q1" }} , 
 	{ "name": "result_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "we1" }} , 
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
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	predict {
		image_r {Type I LastRead 2 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 2}
		layer_conv1_weights {Type I LastRead 25 FirstWrite -1}
		layer_conv1_biases {Type I LastRead 27 FirstWrite -1}
		layer_conv2_weights {Type I LastRead 23 FirstWrite -1}
		layer_conv2_biases {Type I LastRead 25 FirstWrite -1}
		layer_conv3_weights {Type I LastRead 15 FirstWrite -1}
		layer_conv3_biases {Type I LastRead 17 FirstWrite -1}
		layer_dense1_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense1_biases {Type I LastRead 5 FirstWrite -1}
		layer_dense2_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense2_biases {Type I LastRead 5 FirstWrite -1}}
	predict_stream_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s {
		image_r {Type I LastRead 2 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 2}
		layer_conv1_weights {Type I LastRead 25 FirstWrite -1}
		layer_conv1_biases {Type I LastRead 27 FirstWrite -1}
		layer_conv2_weights {Type I LastRead 23 FirstWrite -1}
		layer_conv2_biases {Type I LastRead 25 FirstWrite -1}
		layer_conv3_weights {Type I LastRead 15 FirstWrite -1}
		layer_conv3_biases {Type I LastRead 17 FirstWrite -1}
		layer_dense1_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense1_biases {Type I LastRead 5 FirstWrite -1}
		layer_dense2_weights {Type I LastRead 5 FirstWrite -1}
		layer_dense2_biases {Type I LastRead 5 FirstWrite -1}}
	array_to_stream_32_32_3_ap_fixed_32_16_5_3_0_s {
		image_r {Type I LastRead 2 FirstWrite -1}
		image_stream {Type O LastRead -1 FirstWrite 3}}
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
		layer_dense2_biases {Type I LastRead 5 FirstWrite -1}}
	stream_to_array_10_ap_fixed_32_16_5_3_0_s {
		result_stream {Type I LastRead 2 FirstWrite -1}
		result {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2244064", "Max" : "2244064"}
	, {"Name" : "Interval", "Min" : "1565033", "Max" : "1565033"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	image_r { ap_memory {  { image_r_address0 mem_address 1 12 }  { image_r_ce0 mem_ce 1 1 }  { image_r_d0 mem_din 1 32 }  { image_r_q0 mem_dout 0 32 }  { image_r_we0 mem_we 1 1 }  { image_r_address1 mem_address 1 12 }  { image_r_ce1 mem_ce 1 1 }  { image_r_d1 mem_din 1 32 }  { image_r_q1 mem_dout 0 32 }  { image_r_we1 mem_we 1 1 } } }
	result { ap_memory {  { result_address0 mem_address 1 4 }  { result_ce0 mem_ce 1 1 }  { result_d0 mem_din 1 32 }  { result_q0 mem_dout 0 32 }  { result_we0 mem_we 1 1 }  { result_address1 mem_address 1 4 }  { result_ce1 mem_ce 1 1 }  { result_d1 mem_din 1 32 }  { result_q1 mem_dout 0 32 }  { result_we1 mem_we 1 1 } } }
	layer_conv1_weights { ap_memory {  { layer_conv1_weights_address0 mem_address 1 10 }  { layer_conv1_weights_ce0 mem_ce 1 1 }  { layer_conv1_weights_d0 mem_din 1 16 }  { layer_conv1_weights_q0 mem_dout 0 16 }  { layer_conv1_weights_we0 mem_we 1 1 }  { layer_conv1_weights_address1 MemPortADDR2 1 10 }  { layer_conv1_weights_ce1 MemPortCE2 1 1 }  { layer_conv1_weights_d1 mem_din 1 16 }  { layer_conv1_weights_q1 MemPortDOUT2 0 16 }  { layer_conv1_weights_we1 mem_we 1 1 } } }
	layer_conv1_biases { ap_memory {  { layer_conv1_biases_address0 mem_address 1 5 }  { layer_conv1_biases_ce0 mem_ce 1 1 }  { layer_conv1_biases_d0 mem_din 1 16 }  { layer_conv1_biases_q0 mem_dout 0 16 }  { layer_conv1_biases_we0 mem_we 1 1 }  { layer_conv1_biases_address1 mem_address 1 5 }  { layer_conv1_biases_ce1 mem_ce 1 1 }  { layer_conv1_biases_d1 mem_din 1 16 }  { layer_conv1_biases_q1 mem_dout 0 16 }  { layer_conv1_biases_we1 mem_we 1 1 } } }
	layer_conv2_weights { ap_memory {  { layer_conv2_weights_address0 mem_address 1 15 }  { layer_conv2_weights_ce0 mem_ce 1 1 }  { layer_conv2_weights_d0 mem_din 1 16 }  { layer_conv2_weights_q0 mem_dout 0 16 }  { layer_conv2_weights_we0 mem_we 1 1 }  { layer_conv2_weights_address1 MemPortADDR2 1 15 }  { layer_conv2_weights_ce1 MemPortCE2 1 1 }  { layer_conv2_weights_d1 mem_din 1 16 }  { layer_conv2_weights_q1 MemPortDOUT2 0 16 }  { layer_conv2_weights_we1 mem_we 1 1 } } }
	layer_conv2_biases { ap_memory {  { layer_conv2_biases_address0 mem_address 1 6 }  { layer_conv2_biases_ce0 mem_ce 1 1 }  { layer_conv2_biases_d0 mem_din 1 16 }  { layer_conv2_biases_q0 mem_dout 0 16 }  { layer_conv2_biases_we0 mem_we 1 1 }  { layer_conv2_biases_address1 mem_address 1 6 }  { layer_conv2_biases_ce1 mem_ce 1 1 }  { layer_conv2_biases_d1 mem_din 1 16 }  { layer_conv2_biases_q1 mem_dout 0 16 }  { layer_conv2_biases_we1 mem_we 1 1 } } }
	layer_conv3_weights { ap_memory {  { layer_conv3_weights_address0 mem_address 1 16 }  { layer_conv3_weights_ce0 mem_ce 1 1 }  { layer_conv3_weights_d0 mem_din 1 16 }  { layer_conv3_weights_q0 mem_dout 0 16 }  { layer_conv3_weights_we0 mem_we 1 1 }  { layer_conv3_weights_address1 MemPortADDR2 1 16 }  { layer_conv3_weights_ce1 MemPortCE2 1 1 }  { layer_conv3_weights_d1 mem_din 1 16 }  { layer_conv3_weights_q1 MemPortDOUT2 0 16 }  { layer_conv3_weights_we1 mem_we 1 1 } } }
	layer_conv3_biases { ap_memory {  { layer_conv3_biases_address0 mem_address 1 6 }  { layer_conv3_biases_ce0 mem_ce 1 1 }  { layer_conv3_biases_d0 mem_din 1 16 }  { layer_conv3_biases_q0 mem_dout 0 16 }  { layer_conv3_biases_we0 mem_we 1 1 }  { layer_conv3_biases_address1 mem_address 1 6 }  { layer_conv3_biases_ce1 mem_ce 1 1 }  { layer_conv3_biases_d1 mem_din 1 16 }  { layer_conv3_biases_q1 mem_dout 0 16 }  { layer_conv3_biases_we1 mem_we 1 1 } } }
	layer_dense1_weights { ap_memory {  { layer_dense1_weights_address0 mem_address 1 14 }  { layer_dense1_weights_ce0 mem_ce 1 1 }  { layer_dense1_weights_d0 mem_din 1 16 }  { layer_dense1_weights_q0 mem_dout 0 16 }  { layer_dense1_weights_we0 mem_we 1 1 }  { layer_dense1_weights_address1 mem_address 1 14 }  { layer_dense1_weights_ce1 mem_ce 1 1 }  { layer_dense1_weights_d1 mem_din 1 16 }  { layer_dense1_weights_q1 mem_dout 0 16 }  { layer_dense1_weights_we1 mem_we 1 1 } } }
	layer_dense1_biases { ap_memory {  { layer_dense1_biases_address0 mem_address 1 6 }  { layer_dense1_biases_ce0 mem_ce 1 1 }  { layer_dense1_biases_d0 mem_din 1 16 }  { layer_dense1_biases_q0 mem_dout 0 16 }  { layer_dense1_biases_we0 mem_we 1 1 }  { layer_dense1_biases_address1 mem_address 1 6 }  { layer_dense1_biases_ce1 mem_ce 1 1 }  { layer_dense1_biases_d1 mem_din 1 16 }  { layer_dense1_biases_q1 mem_dout 0 16 }  { layer_dense1_biases_we1 mem_we 1 1 } } }
	layer_dense2_weights { ap_memory {  { layer_dense2_weights_address0 mem_address 1 10 }  { layer_dense2_weights_ce0 mem_ce 1 1 }  { layer_dense2_weights_d0 mem_din 1 16 }  { layer_dense2_weights_q0 mem_dout 0 16 }  { layer_dense2_weights_we0 mem_we 1 1 }  { layer_dense2_weights_address1 mem_address 1 10 }  { layer_dense2_weights_ce1 mem_ce 1 1 }  { layer_dense2_weights_d1 mem_din 1 16 }  { layer_dense2_weights_q1 mem_dout 0 16 }  { layer_dense2_weights_we1 mem_we 1 1 } } }
	layer_dense2_biases { ap_memory {  { layer_dense2_biases_address0 mem_address 1 4 }  { layer_dense2_biases_ce0 mem_ce 1 1 }  { layer_dense2_biases_d0 mem_din 1 16 }  { layer_dense2_biases_q0 mem_dout 0 16 }  { layer_dense2_biases_we0 mem_we 1 1 }  { layer_dense2_biases_address1 mem_address 1 4 }  { layer_dense2_biases_ce1 mem_ce 1 1 }  { layer_dense2_biases_d1 mem_din 1 16 }  { layer_dense2_biases_q1 mem_dout 0 16 }  { layer_dense2_biases_we1 mem_we 1 1 } } }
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
