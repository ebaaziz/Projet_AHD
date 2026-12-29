set moduleName convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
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
set cdfgNum 7
set C_modelName {convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>>_Pipeline_VITIS_LOO}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict local_weights { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_4 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_5 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_6 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_7 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_8 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_9 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_10 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_11 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_12 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_13 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_14 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_15 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_16 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_17 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_18 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_19 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_20 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_21 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_22 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_23 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_24 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_25 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict local_weights_26 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict weights { MEM_WIDTH 32 MEM_SIZE 432 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ local_weights int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_1 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_2 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_3 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_4 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_5 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_6 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_7 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_8 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_9 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_10 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_11 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_12 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_13 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_14 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_15 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_16 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_17 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_18 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_19 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_20 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_21 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_22 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_23 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_24 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_25 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ local_weights_26 int 32 regular {array 4 { 0 3 } 0 1 }  }
	{ weights int 32 regular {array 108 { 1 3 } 1 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "local_weights", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_4", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_5", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_6", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_7", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_8", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_9", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_10", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_11", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_12", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_13", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_14", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_15", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_16", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_17", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_18", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_19", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_20", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_21", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_22", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_23", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_24", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_25", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights_26", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "weights", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 117
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ local_weights_address0 sc_out sc_lv 2 signal 0 } 
	{ local_weights_ce0 sc_out sc_logic 1 signal 0 } 
	{ local_weights_we0 sc_out sc_logic 1 signal 0 } 
	{ local_weights_d0 sc_out sc_lv 32 signal 0 } 
	{ local_weights_1_address0 sc_out sc_lv 2 signal 1 } 
	{ local_weights_1_ce0 sc_out sc_logic 1 signal 1 } 
	{ local_weights_1_we0 sc_out sc_logic 1 signal 1 } 
	{ local_weights_1_d0 sc_out sc_lv 32 signal 1 } 
	{ local_weights_2_address0 sc_out sc_lv 2 signal 2 } 
	{ local_weights_2_ce0 sc_out sc_logic 1 signal 2 } 
	{ local_weights_2_we0 sc_out sc_logic 1 signal 2 } 
	{ local_weights_2_d0 sc_out sc_lv 32 signal 2 } 
	{ local_weights_3_address0 sc_out sc_lv 2 signal 3 } 
	{ local_weights_3_ce0 sc_out sc_logic 1 signal 3 } 
	{ local_weights_3_we0 sc_out sc_logic 1 signal 3 } 
	{ local_weights_3_d0 sc_out sc_lv 32 signal 3 } 
	{ local_weights_4_address0 sc_out sc_lv 2 signal 4 } 
	{ local_weights_4_ce0 sc_out sc_logic 1 signal 4 } 
	{ local_weights_4_we0 sc_out sc_logic 1 signal 4 } 
	{ local_weights_4_d0 sc_out sc_lv 32 signal 4 } 
	{ local_weights_5_address0 sc_out sc_lv 2 signal 5 } 
	{ local_weights_5_ce0 sc_out sc_logic 1 signal 5 } 
	{ local_weights_5_we0 sc_out sc_logic 1 signal 5 } 
	{ local_weights_5_d0 sc_out sc_lv 32 signal 5 } 
	{ local_weights_6_address0 sc_out sc_lv 2 signal 6 } 
	{ local_weights_6_ce0 sc_out sc_logic 1 signal 6 } 
	{ local_weights_6_we0 sc_out sc_logic 1 signal 6 } 
	{ local_weights_6_d0 sc_out sc_lv 32 signal 6 } 
	{ local_weights_7_address0 sc_out sc_lv 2 signal 7 } 
	{ local_weights_7_ce0 sc_out sc_logic 1 signal 7 } 
	{ local_weights_7_we0 sc_out sc_logic 1 signal 7 } 
	{ local_weights_7_d0 sc_out sc_lv 32 signal 7 } 
	{ local_weights_8_address0 sc_out sc_lv 2 signal 8 } 
	{ local_weights_8_ce0 sc_out sc_logic 1 signal 8 } 
	{ local_weights_8_we0 sc_out sc_logic 1 signal 8 } 
	{ local_weights_8_d0 sc_out sc_lv 32 signal 8 } 
	{ local_weights_9_address0 sc_out sc_lv 2 signal 9 } 
	{ local_weights_9_ce0 sc_out sc_logic 1 signal 9 } 
	{ local_weights_9_we0 sc_out sc_logic 1 signal 9 } 
	{ local_weights_9_d0 sc_out sc_lv 32 signal 9 } 
	{ local_weights_10_address0 sc_out sc_lv 2 signal 10 } 
	{ local_weights_10_ce0 sc_out sc_logic 1 signal 10 } 
	{ local_weights_10_we0 sc_out sc_logic 1 signal 10 } 
	{ local_weights_10_d0 sc_out sc_lv 32 signal 10 } 
	{ local_weights_11_address0 sc_out sc_lv 2 signal 11 } 
	{ local_weights_11_ce0 sc_out sc_logic 1 signal 11 } 
	{ local_weights_11_we0 sc_out sc_logic 1 signal 11 } 
	{ local_weights_11_d0 sc_out sc_lv 32 signal 11 } 
	{ local_weights_12_address0 sc_out sc_lv 2 signal 12 } 
	{ local_weights_12_ce0 sc_out sc_logic 1 signal 12 } 
	{ local_weights_12_we0 sc_out sc_logic 1 signal 12 } 
	{ local_weights_12_d0 sc_out sc_lv 32 signal 12 } 
	{ local_weights_13_address0 sc_out sc_lv 2 signal 13 } 
	{ local_weights_13_ce0 sc_out sc_logic 1 signal 13 } 
	{ local_weights_13_we0 sc_out sc_logic 1 signal 13 } 
	{ local_weights_13_d0 sc_out sc_lv 32 signal 13 } 
	{ local_weights_14_address0 sc_out sc_lv 2 signal 14 } 
	{ local_weights_14_ce0 sc_out sc_logic 1 signal 14 } 
	{ local_weights_14_we0 sc_out sc_logic 1 signal 14 } 
	{ local_weights_14_d0 sc_out sc_lv 32 signal 14 } 
	{ local_weights_15_address0 sc_out sc_lv 2 signal 15 } 
	{ local_weights_15_ce0 sc_out sc_logic 1 signal 15 } 
	{ local_weights_15_we0 sc_out sc_logic 1 signal 15 } 
	{ local_weights_15_d0 sc_out sc_lv 32 signal 15 } 
	{ local_weights_16_address0 sc_out sc_lv 2 signal 16 } 
	{ local_weights_16_ce0 sc_out sc_logic 1 signal 16 } 
	{ local_weights_16_we0 sc_out sc_logic 1 signal 16 } 
	{ local_weights_16_d0 sc_out sc_lv 32 signal 16 } 
	{ local_weights_17_address0 sc_out sc_lv 2 signal 17 } 
	{ local_weights_17_ce0 sc_out sc_logic 1 signal 17 } 
	{ local_weights_17_we0 sc_out sc_logic 1 signal 17 } 
	{ local_weights_17_d0 sc_out sc_lv 32 signal 17 } 
	{ local_weights_18_address0 sc_out sc_lv 2 signal 18 } 
	{ local_weights_18_ce0 sc_out sc_logic 1 signal 18 } 
	{ local_weights_18_we0 sc_out sc_logic 1 signal 18 } 
	{ local_weights_18_d0 sc_out sc_lv 32 signal 18 } 
	{ local_weights_19_address0 sc_out sc_lv 2 signal 19 } 
	{ local_weights_19_ce0 sc_out sc_logic 1 signal 19 } 
	{ local_weights_19_we0 sc_out sc_logic 1 signal 19 } 
	{ local_weights_19_d0 sc_out sc_lv 32 signal 19 } 
	{ local_weights_20_address0 sc_out sc_lv 2 signal 20 } 
	{ local_weights_20_ce0 sc_out sc_logic 1 signal 20 } 
	{ local_weights_20_we0 sc_out sc_logic 1 signal 20 } 
	{ local_weights_20_d0 sc_out sc_lv 32 signal 20 } 
	{ local_weights_21_address0 sc_out sc_lv 2 signal 21 } 
	{ local_weights_21_ce0 sc_out sc_logic 1 signal 21 } 
	{ local_weights_21_we0 sc_out sc_logic 1 signal 21 } 
	{ local_weights_21_d0 sc_out sc_lv 32 signal 21 } 
	{ local_weights_22_address0 sc_out sc_lv 2 signal 22 } 
	{ local_weights_22_ce0 sc_out sc_logic 1 signal 22 } 
	{ local_weights_22_we0 sc_out sc_logic 1 signal 22 } 
	{ local_weights_22_d0 sc_out sc_lv 32 signal 22 } 
	{ local_weights_23_address0 sc_out sc_lv 2 signal 23 } 
	{ local_weights_23_ce0 sc_out sc_logic 1 signal 23 } 
	{ local_weights_23_we0 sc_out sc_logic 1 signal 23 } 
	{ local_weights_23_d0 sc_out sc_lv 32 signal 23 } 
	{ local_weights_24_address0 sc_out sc_lv 2 signal 24 } 
	{ local_weights_24_ce0 sc_out sc_logic 1 signal 24 } 
	{ local_weights_24_we0 sc_out sc_logic 1 signal 24 } 
	{ local_weights_24_d0 sc_out sc_lv 32 signal 24 } 
	{ local_weights_25_address0 sc_out sc_lv 2 signal 25 } 
	{ local_weights_25_ce0 sc_out sc_logic 1 signal 25 } 
	{ local_weights_25_we0 sc_out sc_logic 1 signal 25 } 
	{ local_weights_25_d0 sc_out sc_lv 32 signal 25 } 
	{ local_weights_26_address0 sc_out sc_lv 2 signal 26 } 
	{ local_weights_26_ce0 sc_out sc_logic 1 signal 26 } 
	{ local_weights_26_we0 sc_out sc_logic 1 signal 26 } 
	{ local_weights_26_d0 sc_out sc_lv 32 signal 26 } 
	{ weights_address0 sc_out sc_lv 7 signal 27 } 
	{ weights_ce0 sc_out sc_logic 1 signal 27 } 
	{ weights_q0 sc_in sc_lv 32 signal 27 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "local_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights", "role": "address0" }} , 
 	{ "name": "local_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights", "role": "ce0" }} , 
 	{ "name": "local_weights_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights", "role": "we0" }} , 
 	{ "name": "local_weights_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights", "role": "d0" }} , 
 	{ "name": "local_weights_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_1", "role": "address0" }} , 
 	{ "name": "local_weights_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_1", "role": "ce0" }} , 
 	{ "name": "local_weights_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_1", "role": "we0" }} , 
 	{ "name": "local_weights_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_1", "role": "d0" }} , 
 	{ "name": "local_weights_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_2", "role": "address0" }} , 
 	{ "name": "local_weights_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_2", "role": "ce0" }} , 
 	{ "name": "local_weights_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_2", "role": "we0" }} , 
 	{ "name": "local_weights_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_2", "role": "d0" }} , 
 	{ "name": "local_weights_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_3", "role": "address0" }} , 
 	{ "name": "local_weights_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_3", "role": "ce0" }} , 
 	{ "name": "local_weights_3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_3", "role": "we0" }} , 
 	{ "name": "local_weights_3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_3", "role": "d0" }} , 
 	{ "name": "local_weights_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_4", "role": "address0" }} , 
 	{ "name": "local_weights_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_4", "role": "ce0" }} , 
 	{ "name": "local_weights_4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_4", "role": "we0" }} , 
 	{ "name": "local_weights_4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_4", "role": "d0" }} , 
 	{ "name": "local_weights_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_5", "role": "address0" }} , 
 	{ "name": "local_weights_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_5", "role": "ce0" }} , 
 	{ "name": "local_weights_5_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_5", "role": "we0" }} , 
 	{ "name": "local_weights_5_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_5", "role": "d0" }} , 
 	{ "name": "local_weights_6_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_6", "role": "address0" }} , 
 	{ "name": "local_weights_6_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_6", "role": "ce0" }} , 
 	{ "name": "local_weights_6_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_6", "role": "we0" }} , 
 	{ "name": "local_weights_6_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_6", "role": "d0" }} , 
 	{ "name": "local_weights_7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_7", "role": "address0" }} , 
 	{ "name": "local_weights_7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_7", "role": "ce0" }} , 
 	{ "name": "local_weights_7_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_7", "role": "we0" }} , 
 	{ "name": "local_weights_7_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_7", "role": "d0" }} , 
 	{ "name": "local_weights_8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_8", "role": "address0" }} , 
 	{ "name": "local_weights_8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_8", "role": "ce0" }} , 
 	{ "name": "local_weights_8_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_8", "role": "we0" }} , 
 	{ "name": "local_weights_8_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_8", "role": "d0" }} , 
 	{ "name": "local_weights_9_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_9", "role": "address0" }} , 
 	{ "name": "local_weights_9_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_9", "role": "ce0" }} , 
 	{ "name": "local_weights_9_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_9", "role": "we0" }} , 
 	{ "name": "local_weights_9_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_9", "role": "d0" }} , 
 	{ "name": "local_weights_10_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_10", "role": "address0" }} , 
 	{ "name": "local_weights_10_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_10", "role": "ce0" }} , 
 	{ "name": "local_weights_10_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_10", "role": "we0" }} , 
 	{ "name": "local_weights_10_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_10", "role": "d0" }} , 
 	{ "name": "local_weights_11_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_11", "role": "address0" }} , 
 	{ "name": "local_weights_11_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_11", "role": "ce0" }} , 
 	{ "name": "local_weights_11_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_11", "role": "we0" }} , 
 	{ "name": "local_weights_11_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_11", "role": "d0" }} , 
 	{ "name": "local_weights_12_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_12", "role": "address0" }} , 
 	{ "name": "local_weights_12_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_12", "role": "ce0" }} , 
 	{ "name": "local_weights_12_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_12", "role": "we0" }} , 
 	{ "name": "local_weights_12_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_12", "role": "d0" }} , 
 	{ "name": "local_weights_13_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_13", "role": "address0" }} , 
 	{ "name": "local_weights_13_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_13", "role": "ce0" }} , 
 	{ "name": "local_weights_13_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_13", "role": "we0" }} , 
 	{ "name": "local_weights_13_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_13", "role": "d0" }} , 
 	{ "name": "local_weights_14_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_14", "role": "address0" }} , 
 	{ "name": "local_weights_14_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_14", "role": "ce0" }} , 
 	{ "name": "local_weights_14_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_14", "role": "we0" }} , 
 	{ "name": "local_weights_14_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_14", "role": "d0" }} , 
 	{ "name": "local_weights_15_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_15", "role": "address0" }} , 
 	{ "name": "local_weights_15_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_15", "role": "ce0" }} , 
 	{ "name": "local_weights_15_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_15", "role": "we0" }} , 
 	{ "name": "local_weights_15_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_15", "role": "d0" }} , 
 	{ "name": "local_weights_16_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_16", "role": "address0" }} , 
 	{ "name": "local_weights_16_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_16", "role": "ce0" }} , 
 	{ "name": "local_weights_16_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_16", "role": "we0" }} , 
 	{ "name": "local_weights_16_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_16", "role": "d0" }} , 
 	{ "name": "local_weights_17_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_17", "role": "address0" }} , 
 	{ "name": "local_weights_17_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_17", "role": "ce0" }} , 
 	{ "name": "local_weights_17_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_17", "role": "we0" }} , 
 	{ "name": "local_weights_17_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_17", "role": "d0" }} , 
 	{ "name": "local_weights_18_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_18", "role": "address0" }} , 
 	{ "name": "local_weights_18_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_18", "role": "ce0" }} , 
 	{ "name": "local_weights_18_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_18", "role": "we0" }} , 
 	{ "name": "local_weights_18_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_18", "role": "d0" }} , 
 	{ "name": "local_weights_19_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_19", "role": "address0" }} , 
 	{ "name": "local_weights_19_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_19", "role": "ce0" }} , 
 	{ "name": "local_weights_19_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_19", "role": "we0" }} , 
 	{ "name": "local_weights_19_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_19", "role": "d0" }} , 
 	{ "name": "local_weights_20_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_20", "role": "address0" }} , 
 	{ "name": "local_weights_20_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_20", "role": "ce0" }} , 
 	{ "name": "local_weights_20_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_20", "role": "we0" }} , 
 	{ "name": "local_weights_20_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_20", "role": "d0" }} , 
 	{ "name": "local_weights_21_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_21", "role": "address0" }} , 
 	{ "name": "local_weights_21_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_21", "role": "ce0" }} , 
 	{ "name": "local_weights_21_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_21", "role": "we0" }} , 
 	{ "name": "local_weights_21_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_21", "role": "d0" }} , 
 	{ "name": "local_weights_22_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_22", "role": "address0" }} , 
 	{ "name": "local_weights_22_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_22", "role": "ce0" }} , 
 	{ "name": "local_weights_22_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_22", "role": "we0" }} , 
 	{ "name": "local_weights_22_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_22", "role": "d0" }} , 
 	{ "name": "local_weights_23_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_23", "role": "address0" }} , 
 	{ "name": "local_weights_23_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_23", "role": "ce0" }} , 
 	{ "name": "local_weights_23_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_23", "role": "we0" }} , 
 	{ "name": "local_weights_23_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_23", "role": "d0" }} , 
 	{ "name": "local_weights_24_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_24", "role": "address0" }} , 
 	{ "name": "local_weights_24_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_24", "role": "ce0" }} , 
 	{ "name": "local_weights_24_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_24", "role": "we0" }} , 
 	{ "name": "local_weights_24_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_24", "role": "d0" }} , 
 	{ "name": "local_weights_25_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_25", "role": "address0" }} , 
 	{ "name": "local_weights_25_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_25", "role": "ce0" }} , 
 	{ "name": "local_weights_25_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_25", "role": "we0" }} , 
 	{ "name": "local_weights_25_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_25", "role": "d0" }} , 
 	{ "name": "local_weights_26_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_26", "role": "address0" }} , 
 	{ "name": "local_weights_26_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_26", "role": "ce0" }} , 
 	{ "name": "local_weights_26_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_26", "role": "we0" }} , 
 	{ "name": "local_weights_26_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_26", "role": "d0" }} , 
 	{ "name": "weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "weights", "role": "address0" }} , 
 	{ "name": "weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "weights", "role": "ce0" }} , 
 	{ "name": "weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "weights", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		weights {Type I LastRead 3 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "113", "Max" : "113"}
	, {"Name" : "Interval", "Min" : "113", "Max" : "113"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	local_weights { ap_memory {  { local_weights_address0 mem_address 1 2 }  { local_weights_ce0 mem_ce 1 1 }  { local_weights_we0 mem_we 1 1 }  { local_weights_d0 mem_din 1 32 } } }
	local_weights_1 { ap_memory {  { local_weights_1_address0 mem_address 1 2 }  { local_weights_1_ce0 mem_ce 1 1 }  { local_weights_1_we0 mem_we 1 1 }  { local_weights_1_d0 mem_din 1 32 } } }
	local_weights_2 { ap_memory {  { local_weights_2_address0 mem_address 1 2 }  { local_weights_2_ce0 mem_ce 1 1 }  { local_weights_2_we0 mem_we 1 1 }  { local_weights_2_d0 mem_din 1 32 } } }
	local_weights_3 { ap_memory {  { local_weights_3_address0 mem_address 1 2 }  { local_weights_3_ce0 mem_ce 1 1 }  { local_weights_3_we0 mem_we 1 1 }  { local_weights_3_d0 mem_din 1 32 } } }
	local_weights_4 { ap_memory {  { local_weights_4_address0 mem_address 1 2 }  { local_weights_4_ce0 mem_ce 1 1 }  { local_weights_4_we0 mem_we 1 1 }  { local_weights_4_d0 mem_din 1 32 } } }
	local_weights_5 { ap_memory {  { local_weights_5_address0 mem_address 1 2 }  { local_weights_5_ce0 mem_ce 1 1 }  { local_weights_5_we0 mem_we 1 1 }  { local_weights_5_d0 mem_din 1 32 } } }
	local_weights_6 { ap_memory {  { local_weights_6_address0 mem_address 1 2 }  { local_weights_6_ce0 mem_ce 1 1 }  { local_weights_6_we0 mem_we 1 1 }  { local_weights_6_d0 mem_din 1 32 } } }
	local_weights_7 { ap_memory {  { local_weights_7_address0 mem_address 1 2 }  { local_weights_7_ce0 mem_ce 1 1 }  { local_weights_7_we0 mem_we 1 1 }  { local_weights_7_d0 mem_din 1 32 } } }
	local_weights_8 { ap_memory {  { local_weights_8_address0 mem_address 1 2 }  { local_weights_8_ce0 mem_ce 1 1 }  { local_weights_8_we0 mem_we 1 1 }  { local_weights_8_d0 mem_din 1 32 } } }
	local_weights_9 { ap_memory {  { local_weights_9_address0 mem_address 1 2 }  { local_weights_9_ce0 mem_ce 1 1 }  { local_weights_9_we0 mem_we 1 1 }  { local_weights_9_d0 mem_din 1 32 } } }
	local_weights_10 { ap_memory {  { local_weights_10_address0 mem_address 1 2 }  { local_weights_10_ce0 mem_ce 1 1 }  { local_weights_10_we0 mem_we 1 1 }  { local_weights_10_d0 mem_din 1 32 } } }
	local_weights_11 { ap_memory {  { local_weights_11_address0 mem_address 1 2 }  { local_weights_11_ce0 mem_ce 1 1 }  { local_weights_11_we0 mem_we 1 1 }  { local_weights_11_d0 mem_din 1 32 } } }
	local_weights_12 { ap_memory {  { local_weights_12_address0 mem_address 1 2 }  { local_weights_12_ce0 mem_ce 1 1 }  { local_weights_12_we0 mem_we 1 1 }  { local_weights_12_d0 mem_din 1 32 } } }
	local_weights_13 { ap_memory {  { local_weights_13_address0 mem_address 1 2 }  { local_weights_13_ce0 mem_ce 1 1 }  { local_weights_13_we0 mem_we 1 1 }  { local_weights_13_d0 mem_din 1 32 } } }
	local_weights_14 { ap_memory {  { local_weights_14_address0 mem_address 1 2 }  { local_weights_14_ce0 mem_ce 1 1 }  { local_weights_14_we0 mem_we 1 1 }  { local_weights_14_d0 mem_din 1 32 } } }
	local_weights_15 { ap_memory {  { local_weights_15_address0 mem_address 1 2 }  { local_weights_15_ce0 mem_ce 1 1 }  { local_weights_15_we0 mem_we 1 1 }  { local_weights_15_d0 mem_din 1 32 } } }
	local_weights_16 { ap_memory {  { local_weights_16_address0 mem_address 1 2 }  { local_weights_16_ce0 mem_ce 1 1 }  { local_weights_16_we0 mem_we 1 1 }  { local_weights_16_d0 mem_din 1 32 } } }
	local_weights_17 { ap_memory {  { local_weights_17_address0 mem_address 1 2 }  { local_weights_17_ce0 mem_ce 1 1 }  { local_weights_17_we0 mem_we 1 1 }  { local_weights_17_d0 mem_din 1 32 } } }
	local_weights_18 { ap_memory {  { local_weights_18_address0 mem_address 1 2 }  { local_weights_18_ce0 mem_ce 1 1 }  { local_weights_18_we0 mem_we 1 1 }  { local_weights_18_d0 mem_din 1 32 } } }
	local_weights_19 { ap_memory {  { local_weights_19_address0 mem_address 1 2 }  { local_weights_19_ce0 mem_ce 1 1 }  { local_weights_19_we0 mem_we 1 1 }  { local_weights_19_d0 mem_din 1 32 } } }
	local_weights_20 { ap_memory {  { local_weights_20_address0 mem_address 1 2 }  { local_weights_20_ce0 mem_ce 1 1 }  { local_weights_20_we0 mem_we 1 1 }  { local_weights_20_d0 mem_din 1 32 } } }
	local_weights_21 { ap_memory {  { local_weights_21_address0 mem_address 1 2 }  { local_weights_21_ce0 mem_ce 1 1 }  { local_weights_21_we0 mem_we 1 1 }  { local_weights_21_d0 mem_din 1 32 } } }
	local_weights_22 { ap_memory {  { local_weights_22_address0 mem_address 1 2 }  { local_weights_22_ce0 mem_ce 1 1 }  { local_weights_22_we0 mem_we 1 1 }  { local_weights_22_d0 mem_din 1 32 } } }
	local_weights_23 { ap_memory {  { local_weights_23_address0 mem_address 1 2 }  { local_weights_23_ce0 mem_ce 1 1 }  { local_weights_23_we0 mem_we 1 1 }  { local_weights_23_d0 mem_din 1 32 } } }
	local_weights_24 { ap_memory {  { local_weights_24_address0 mem_address 1 2 }  { local_weights_24_ce0 mem_ce 1 1 }  { local_weights_24_we0 mem_we 1 1 }  { local_weights_24_d0 mem_din 1 32 } } }
	local_weights_25 { ap_memory {  { local_weights_25_address0 mem_address 1 2 }  { local_weights_25_ce0 mem_ce 1 1 }  { local_weights_25_we0 mem_we 1 1 }  { local_weights_25_d0 mem_din 1 32 } } }
	local_weights_26 { ap_memory {  { local_weights_26_address0 mem_address 1 2 }  { local_weights_26_ce0 mem_ce 1 1 }  { local_weights_26_we0 mem_we 1 1 }  { local_weights_26_d0 mem_din 1 32 } } }
	weights { ap_memory {  { weights_address0 mem_address 1 7 }  { weights_ce0 mem_ce 1 1 }  { weights_q0 mem_dout 0 32 } } }
}
