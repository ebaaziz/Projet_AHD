set moduleName convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_loop_outp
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
set C_modelName {convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>>_Pipeline_loop_outp}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict result { MEM_WIDTH 32 MEM_SIZE 14400 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_9 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_18 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_1 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_10 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_19 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_2 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_11 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_20 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_3 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_12 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_21 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_4 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_13 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_22 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_5 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_14 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_23 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_6 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_15 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_24 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_7 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_16 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_25 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_8 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_17 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict local_weights_26 { MEM_WIDTH 32 MEM_SIZE 16 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ empty int 12 regular  }
	{ result int 32 regular {array 3600 { 0 3 } 0 1 }  }
	{ local_weights int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_cast int 32 regular  }
	{ local_weights_9 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_1_cast int 32 regular  }
	{ local_weights_18 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_2_cast int 32 regular  }
	{ local_weights_1 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_3_cast int 32 regular  }
	{ local_weights_10 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_4_cast int 32 regular  }
	{ local_weights_19 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_5_cast int 32 regular  }
	{ local_weights_2 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_6_cast int 32 regular  }
	{ local_weights_11 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_7_cast int 32 regular  }
	{ local_weights_20 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_8_cast int 32 regular  }
	{ local_weights_3 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_9_cast int 32 regular  }
	{ local_weights_12 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_26_cast int 32 regular  }
	{ local_weights_21 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_10_cast int 32 regular  }
	{ local_weights_4 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_11_cast int 32 regular  }
	{ local_weights_13 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_12_cast int 32 regular  }
	{ local_weights_22 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_13_cast int 32 regular  }
	{ local_weights_5 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_14_cast int 32 regular  }
	{ local_weights_14 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_15_cast int 32 regular  }
	{ local_weights_23 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_16_cast int 32 regular  }
	{ local_weights_6 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_17_cast int 32 regular  }
	{ local_weights_15 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_18_cast int 32 regular  }
	{ local_weights_24 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_19_cast int 32 regular  }
	{ local_weights_7 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_20_cast int 32 regular  }
	{ local_weights_16 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_21_cast int 32 regular  }
	{ local_weights_25 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_22_cast int 32 regular  }
	{ local_weights_8 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_23_cast int 32 regular  }
	{ local_weights_17 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ input_24_cast int 32 regular  }
	{ local_weights_26 int 32 regular {array 4 { 1 3 } 1 1 }  }
	{ sext_ln80 int 32 regular  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} , 
 	{ "Name" : "result", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "local_weights", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_9", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_1_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_18", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_2_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_1", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_3_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_10", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_4_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_19", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_5_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_2", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_6_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_11", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_7_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_20", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_8_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_3", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_9_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_12", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_26_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_21", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_10_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_4", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_11_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_13", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_12_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_22", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_13_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_5", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_14_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_14", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_15_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_23", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_16_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_6", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_17_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_15", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_18_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_24", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_19_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_7", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_20_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_16", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_21_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_25", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_22_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_8", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_23_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_17", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "input_24_cast", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_weights_26", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sext_ln80", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 119
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ empty sc_in sc_lv 12 signal 0 } 
	{ result_address0 sc_out sc_lv 12 signal 1 } 
	{ result_ce0 sc_out sc_logic 1 signal 1 } 
	{ result_we0 sc_out sc_logic 1 signal 1 } 
	{ result_d0 sc_out sc_lv 32 signal 1 } 
	{ local_weights_address0 sc_out sc_lv 2 signal 2 } 
	{ local_weights_ce0 sc_out sc_logic 1 signal 2 } 
	{ local_weights_q0 sc_in sc_lv 32 signal 2 } 
	{ input_cast sc_in sc_lv 32 signal 3 } 
	{ local_weights_9_address0 sc_out sc_lv 2 signal 4 } 
	{ local_weights_9_ce0 sc_out sc_logic 1 signal 4 } 
	{ local_weights_9_q0 sc_in sc_lv 32 signal 4 } 
	{ input_1_cast sc_in sc_lv 32 signal 5 } 
	{ local_weights_18_address0 sc_out sc_lv 2 signal 6 } 
	{ local_weights_18_ce0 sc_out sc_logic 1 signal 6 } 
	{ local_weights_18_q0 sc_in sc_lv 32 signal 6 } 
	{ input_2_cast sc_in sc_lv 32 signal 7 } 
	{ local_weights_1_address0 sc_out sc_lv 2 signal 8 } 
	{ local_weights_1_ce0 sc_out sc_logic 1 signal 8 } 
	{ local_weights_1_q0 sc_in sc_lv 32 signal 8 } 
	{ input_3_cast sc_in sc_lv 32 signal 9 } 
	{ local_weights_10_address0 sc_out sc_lv 2 signal 10 } 
	{ local_weights_10_ce0 sc_out sc_logic 1 signal 10 } 
	{ local_weights_10_q0 sc_in sc_lv 32 signal 10 } 
	{ input_4_cast sc_in sc_lv 32 signal 11 } 
	{ local_weights_19_address0 sc_out sc_lv 2 signal 12 } 
	{ local_weights_19_ce0 sc_out sc_logic 1 signal 12 } 
	{ local_weights_19_q0 sc_in sc_lv 32 signal 12 } 
	{ input_5_cast sc_in sc_lv 32 signal 13 } 
	{ local_weights_2_address0 sc_out sc_lv 2 signal 14 } 
	{ local_weights_2_ce0 sc_out sc_logic 1 signal 14 } 
	{ local_weights_2_q0 sc_in sc_lv 32 signal 14 } 
	{ input_6_cast sc_in sc_lv 32 signal 15 } 
	{ local_weights_11_address0 sc_out sc_lv 2 signal 16 } 
	{ local_weights_11_ce0 sc_out sc_logic 1 signal 16 } 
	{ local_weights_11_q0 sc_in sc_lv 32 signal 16 } 
	{ input_7_cast sc_in sc_lv 32 signal 17 } 
	{ local_weights_20_address0 sc_out sc_lv 2 signal 18 } 
	{ local_weights_20_ce0 sc_out sc_logic 1 signal 18 } 
	{ local_weights_20_q0 sc_in sc_lv 32 signal 18 } 
	{ input_8_cast sc_in sc_lv 32 signal 19 } 
	{ local_weights_3_address0 sc_out sc_lv 2 signal 20 } 
	{ local_weights_3_ce0 sc_out sc_logic 1 signal 20 } 
	{ local_weights_3_q0 sc_in sc_lv 32 signal 20 } 
	{ input_9_cast sc_in sc_lv 32 signal 21 } 
	{ local_weights_12_address0 sc_out sc_lv 2 signal 22 } 
	{ local_weights_12_ce0 sc_out sc_logic 1 signal 22 } 
	{ local_weights_12_q0 sc_in sc_lv 32 signal 22 } 
	{ input_26_cast sc_in sc_lv 32 signal 23 } 
	{ local_weights_21_address0 sc_out sc_lv 2 signal 24 } 
	{ local_weights_21_ce0 sc_out sc_logic 1 signal 24 } 
	{ local_weights_21_q0 sc_in sc_lv 32 signal 24 } 
	{ input_10_cast sc_in sc_lv 32 signal 25 } 
	{ local_weights_4_address0 sc_out sc_lv 2 signal 26 } 
	{ local_weights_4_ce0 sc_out sc_logic 1 signal 26 } 
	{ local_weights_4_q0 sc_in sc_lv 32 signal 26 } 
	{ input_11_cast sc_in sc_lv 32 signal 27 } 
	{ local_weights_13_address0 sc_out sc_lv 2 signal 28 } 
	{ local_weights_13_ce0 sc_out sc_logic 1 signal 28 } 
	{ local_weights_13_q0 sc_in sc_lv 32 signal 28 } 
	{ input_12_cast sc_in sc_lv 32 signal 29 } 
	{ local_weights_22_address0 sc_out sc_lv 2 signal 30 } 
	{ local_weights_22_ce0 sc_out sc_logic 1 signal 30 } 
	{ local_weights_22_q0 sc_in sc_lv 32 signal 30 } 
	{ input_13_cast sc_in sc_lv 32 signal 31 } 
	{ local_weights_5_address0 sc_out sc_lv 2 signal 32 } 
	{ local_weights_5_ce0 sc_out sc_logic 1 signal 32 } 
	{ local_weights_5_q0 sc_in sc_lv 32 signal 32 } 
	{ input_14_cast sc_in sc_lv 32 signal 33 } 
	{ local_weights_14_address0 sc_out sc_lv 2 signal 34 } 
	{ local_weights_14_ce0 sc_out sc_logic 1 signal 34 } 
	{ local_weights_14_q0 sc_in sc_lv 32 signal 34 } 
	{ input_15_cast sc_in sc_lv 32 signal 35 } 
	{ local_weights_23_address0 sc_out sc_lv 2 signal 36 } 
	{ local_weights_23_ce0 sc_out sc_logic 1 signal 36 } 
	{ local_weights_23_q0 sc_in sc_lv 32 signal 36 } 
	{ input_16_cast sc_in sc_lv 32 signal 37 } 
	{ local_weights_6_address0 sc_out sc_lv 2 signal 38 } 
	{ local_weights_6_ce0 sc_out sc_logic 1 signal 38 } 
	{ local_weights_6_q0 sc_in sc_lv 32 signal 38 } 
	{ input_17_cast sc_in sc_lv 32 signal 39 } 
	{ local_weights_15_address0 sc_out sc_lv 2 signal 40 } 
	{ local_weights_15_ce0 sc_out sc_logic 1 signal 40 } 
	{ local_weights_15_q0 sc_in sc_lv 32 signal 40 } 
	{ input_18_cast sc_in sc_lv 32 signal 41 } 
	{ local_weights_24_address0 sc_out sc_lv 2 signal 42 } 
	{ local_weights_24_ce0 sc_out sc_logic 1 signal 42 } 
	{ local_weights_24_q0 sc_in sc_lv 32 signal 42 } 
	{ input_19_cast sc_in sc_lv 32 signal 43 } 
	{ local_weights_7_address0 sc_out sc_lv 2 signal 44 } 
	{ local_weights_7_ce0 sc_out sc_logic 1 signal 44 } 
	{ local_weights_7_q0 sc_in sc_lv 32 signal 44 } 
	{ input_20_cast sc_in sc_lv 32 signal 45 } 
	{ local_weights_16_address0 sc_out sc_lv 2 signal 46 } 
	{ local_weights_16_ce0 sc_out sc_logic 1 signal 46 } 
	{ local_weights_16_q0 sc_in sc_lv 32 signal 46 } 
	{ input_21_cast sc_in sc_lv 32 signal 47 } 
	{ local_weights_25_address0 sc_out sc_lv 2 signal 48 } 
	{ local_weights_25_ce0 sc_out sc_logic 1 signal 48 } 
	{ local_weights_25_q0 sc_in sc_lv 32 signal 48 } 
	{ input_22_cast sc_in sc_lv 32 signal 49 } 
	{ local_weights_8_address0 sc_out sc_lv 2 signal 50 } 
	{ local_weights_8_ce0 sc_out sc_logic 1 signal 50 } 
	{ local_weights_8_q0 sc_in sc_lv 32 signal 50 } 
	{ input_23_cast sc_in sc_lv 32 signal 51 } 
	{ local_weights_17_address0 sc_out sc_lv 2 signal 52 } 
	{ local_weights_17_ce0 sc_out sc_logic 1 signal 52 } 
	{ local_weights_17_q0 sc_in sc_lv 32 signal 52 } 
	{ input_24_cast sc_in sc_lv 32 signal 53 } 
	{ local_weights_26_address0 sc_out sc_lv 2 signal 54 } 
	{ local_weights_26_ce0 sc_out sc_logic 1 signal 54 } 
	{ local_weights_26_q0 sc_in sc_lv 32 signal 54 } 
	{ sext_ln80 sc_in sc_lv 32 signal 55 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "result_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "result", "role": "address0" }} , 
 	{ "name": "result_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "ce0" }} , 
 	{ "name": "result_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "result", "role": "we0" }} , 
 	{ "name": "result_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "result", "role": "d0" }} , 
 	{ "name": "local_weights_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights", "role": "address0" }} , 
 	{ "name": "local_weights_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights", "role": "ce0" }} , 
 	{ "name": "local_weights_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights", "role": "q0" }} , 
 	{ "name": "input_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_cast", "role": "default" }} , 
 	{ "name": "local_weights_9_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_9", "role": "address0" }} , 
 	{ "name": "local_weights_9_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_9", "role": "ce0" }} , 
 	{ "name": "local_weights_9_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_9", "role": "q0" }} , 
 	{ "name": "input_1_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_1_cast", "role": "default" }} , 
 	{ "name": "local_weights_18_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_18", "role": "address0" }} , 
 	{ "name": "local_weights_18_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_18", "role": "ce0" }} , 
 	{ "name": "local_weights_18_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_18", "role": "q0" }} , 
 	{ "name": "input_2_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_2_cast", "role": "default" }} , 
 	{ "name": "local_weights_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_1", "role": "address0" }} , 
 	{ "name": "local_weights_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_1", "role": "ce0" }} , 
 	{ "name": "local_weights_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_1", "role": "q0" }} , 
 	{ "name": "input_3_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_3_cast", "role": "default" }} , 
 	{ "name": "local_weights_10_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_10", "role": "address0" }} , 
 	{ "name": "local_weights_10_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_10", "role": "ce0" }} , 
 	{ "name": "local_weights_10_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_10", "role": "q0" }} , 
 	{ "name": "input_4_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_4_cast", "role": "default" }} , 
 	{ "name": "local_weights_19_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_19", "role": "address0" }} , 
 	{ "name": "local_weights_19_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_19", "role": "ce0" }} , 
 	{ "name": "local_weights_19_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_19", "role": "q0" }} , 
 	{ "name": "input_5_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_5_cast", "role": "default" }} , 
 	{ "name": "local_weights_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_2", "role": "address0" }} , 
 	{ "name": "local_weights_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_2", "role": "ce0" }} , 
 	{ "name": "local_weights_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_2", "role": "q0" }} , 
 	{ "name": "input_6_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_6_cast", "role": "default" }} , 
 	{ "name": "local_weights_11_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_11", "role": "address0" }} , 
 	{ "name": "local_weights_11_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_11", "role": "ce0" }} , 
 	{ "name": "local_weights_11_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_11", "role": "q0" }} , 
 	{ "name": "input_7_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_7_cast", "role": "default" }} , 
 	{ "name": "local_weights_20_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_20", "role": "address0" }} , 
 	{ "name": "local_weights_20_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_20", "role": "ce0" }} , 
 	{ "name": "local_weights_20_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_20", "role": "q0" }} , 
 	{ "name": "input_8_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_8_cast", "role": "default" }} , 
 	{ "name": "local_weights_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_3", "role": "address0" }} , 
 	{ "name": "local_weights_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_3", "role": "ce0" }} , 
 	{ "name": "local_weights_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_3", "role": "q0" }} , 
 	{ "name": "input_9_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_9_cast", "role": "default" }} , 
 	{ "name": "local_weights_12_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_12", "role": "address0" }} , 
 	{ "name": "local_weights_12_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_12", "role": "ce0" }} , 
 	{ "name": "local_weights_12_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_12", "role": "q0" }} , 
 	{ "name": "input_26_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_26_cast", "role": "default" }} , 
 	{ "name": "local_weights_21_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_21", "role": "address0" }} , 
 	{ "name": "local_weights_21_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_21", "role": "ce0" }} , 
 	{ "name": "local_weights_21_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_21", "role": "q0" }} , 
 	{ "name": "input_10_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_10_cast", "role": "default" }} , 
 	{ "name": "local_weights_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_4", "role": "address0" }} , 
 	{ "name": "local_weights_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_4", "role": "ce0" }} , 
 	{ "name": "local_weights_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_4", "role": "q0" }} , 
 	{ "name": "input_11_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_11_cast", "role": "default" }} , 
 	{ "name": "local_weights_13_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_13", "role": "address0" }} , 
 	{ "name": "local_weights_13_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_13", "role": "ce0" }} , 
 	{ "name": "local_weights_13_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_13", "role": "q0" }} , 
 	{ "name": "input_12_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_12_cast", "role": "default" }} , 
 	{ "name": "local_weights_22_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_22", "role": "address0" }} , 
 	{ "name": "local_weights_22_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_22", "role": "ce0" }} , 
 	{ "name": "local_weights_22_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_22", "role": "q0" }} , 
 	{ "name": "input_13_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_13_cast", "role": "default" }} , 
 	{ "name": "local_weights_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_5", "role": "address0" }} , 
 	{ "name": "local_weights_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_5", "role": "ce0" }} , 
 	{ "name": "local_weights_5_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_5", "role": "q0" }} , 
 	{ "name": "input_14_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_14_cast", "role": "default" }} , 
 	{ "name": "local_weights_14_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_14", "role": "address0" }} , 
 	{ "name": "local_weights_14_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_14", "role": "ce0" }} , 
 	{ "name": "local_weights_14_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_14", "role": "q0" }} , 
 	{ "name": "input_15_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_15_cast", "role": "default" }} , 
 	{ "name": "local_weights_23_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_23", "role": "address0" }} , 
 	{ "name": "local_weights_23_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_23", "role": "ce0" }} , 
 	{ "name": "local_weights_23_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_23", "role": "q0" }} , 
 	{ "name": "input_16_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_16_cast", "role": "default" }} , 
 	{ "name": "local_weights_6_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_6", "role": "address0" }} , 
 	{ "name": "local_weights_6_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_6", "role": "ce0" }} , 
 	{ "name": "local_weights_6_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_6", "role": "q0" }} , 
 	{ "name": "input_17_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_17_cast", "role": "default" }} , 
 	{ "name": "local_weights_15_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_15", "role": "address0" }} , 
 	{ "name": "local_weights_15_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_15", "role": "ce0" }} , 
 	{ "name": "local_weights_15_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_15", "role": "q0" }} , 
 	{ "name": "input_18_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_18_cast", "role": "default" }} , 
 	{ "name": "local_weights_24_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_24", "role": "address0" }} , 
 	{ "name": "local_weights_24_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_24", "role": "ce0" }} , 
 	{ "name": "local_weights_24_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_24", "role": "q0" }} , 
 	{ "name": "input_19_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_19_cast", "role": "default" }} , 
 	{ "name": "local_weights_7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_7", "role": "address0" }} , 
 	{ "name": "local_weights_7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_7", "role": "ce0" }} , 
 	{ "name": "local_weights_7_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_7", "role": "q0" }} , 
 	{ "name": "input_20_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_20_cast", "role": "default" }} , 
 	{ "name": "local_weights_16_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_16", "role": "address0" }} , 
 	{ "name": "local_weights_16_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_16", "role": "ce0" }} , 
 	{ "name": "local_weights_16_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_16", "role": "q0" }} , 
 	{ "name": "input_21_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_21_cast", "role": "default" }} , 
 	{ "name": "local_weights_25_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_25", "role": "address0" }} , 
 	{ "name": "local_weights_25_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_25", "role": "ce0" }} , 
 	{ "name": "local_weights_25_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_25", "role": "q0" }} , 
 	{ "name": "input_22_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_22_cast", "role": "default" }} , 
 	{ "name": "local_weights_8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_8", "role": "address0" }} , 
 	{ "name": "local_weights_8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_8", "role": "ce0" }} , 
 	{ "name": "local_weights_8_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_8", "role": "q0" }} , 
 	{ "name": "input_23_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_23_cast", "role": "default" }} , 
 	{ "name": "local_weights_17_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_17", "role": "address0" }} , 
 	{ "name": "local_weights_17_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_17", "role": "ce0" }} , 
 	{ "name": "local_weights_17_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_17", "role": "q0" }} , 
 	{ "name": "input_24_cast", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "input_24_cast", "role": "default" }} , 
 	{ "name": "local_weights_26_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "local_weights_26", "role": "address0" }} , 
 	{ "name": "local_weights_26_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "local_weights_26", "role": "ce0" }} , 
 	{ "name": "local_weights_26_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_weights_26", "role": "q0" }} , 
 	{ "name": "sext_ln80", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sext_ln80", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "21", "Max" : "21"}
	, {"Name" : "Interval", "Min" : "21", "Max" : "21"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	empty { ap_none {  { empty in_data 0 12 } } }
	result { ap_memory {  { result_address0 mem_address 1 12 }  { result_ce0 mem_ce 1 1 }  { result_we0 mem_we 1 1 }  { result_d0 mem_din 1 32 } } }
	local_weights { ap_memory {  { local_weights_address0 mem_address 1 2 }  { local_weights_ce0 mem_ce 1 1 }  { local_weights_q0 mem_dout 0 32 } } }
	input_cast { ap_none {  { input_cast in_data 0 32 } } }
	local_weights_9 { ap_memory {  { local_weights_9_address0 mem_address 1 2 }  { local_weights_9_ce0 mem_ce 1 1 }  { local_weights_9_q0 mem_dout 0 32 } } }
	input_1_cast { ap_none {  { input_1_cast in_data 0 32 } } }
	local_weights_18 { ap_memory {  { local_weights_18_address0 mem_address 1 2 }  { local_weights_18_ce0 mem_ce 1 1 }  { local_weights_18_q0 mem_dout 0 32 } } }
	input_2_cast { ap_none {  { input_2_cast in_data 0 32 } } }
	local_weights_1 { ap_memory {  { local_weights_1_address0 mem_address 1 2 }  { local_weights_1_ce0 mem_ce 1 1 }  { local_weights_1_q0 mem_dout 0 32 } } }
	input_3_cast { ap_none {  { input_3_cast in_data 0 32 } } }
	local_weights_10 { ap_memory {  { local_weights_10_address0 mem_address 1 2 }  { local_weights_10_ce0 mem_ce 1 1 }  { local_weights_10_q0 mem_dout 0 32 } } }
	input_4_cast { ap_none {  { input_4_cast in_data 0 32 } } }
	local_weights_19 { ap_memory {  { local_weights_19_address0 mem_address 1 2 }  { local_weights_19_ce0 mem_ce 1 1 }  { local_weights_19_q0 mem_dout 0 32 } } }
	input_5_cast { ap_none {  { input_5_cast in_data 0 32 } } }
	local_weights_2 { ap_memory {  { local_weights_2_address0 mem_address 1 2 }  { local_weights_2_ce0 mem_ce 1 1 }  { local_weights_2_q0 mem_dout 0 32 } } }
	input_6_cast { ap_none {  { input_6_cast in_data 0 32 } } }
	local_weights_11 { ap_memory {  { local_weights_11_address0 mem_address 1 2 }  { local_weights_11_ce0 mem_ce 1 1 }  { local_weights_11_q0 mem_dout 0 32 } } }
	input_7_cast { ap_none {  { input_7_cast in_data 0 32 } } }
	local_weights_20 { ap_memory {  { local_weights_20_address0 mem_address 1 2 }  { local_weights_20_ce0 mem_ce 1 1 }  { local_weights_20_q0 mem_dout 0 32 } } }
	input_8_cast { ap_none {  { input_8_cast in_data 0 32 } } }
	local_weights_3 { ap_memory {  { local_weights_3_address0 mem_address 1 2 }  { local_weights_3_ce0 mem_ce 1 1 }  { local_weights_3_q0 mem_dout 0 32 } } }
	input_9_cast { ap_none {  { input_9_cast in_data 0 32 } } }
	local_weights_12 { ap_memory {  { local_weights_12_address0 mem_address 1 2 }  { local_weights_12_ce0 mem_ce 1 1 }  { local_weights_12_q0 mem_dout 0 32 } } }
	input_26_cast { ap_none {  { input_26_cast in_data 0 32 } } }
	local_weights_21 { ap_memory {  { local_weights_21_address0 mem_address 1 2 }  { local_weights_21_ce0 mem_ce 1 1 }  { local_weights_21_q0 mem_dout 0 32 } } }
	input_10_cast { ap_none {  { input_10_cast in_data 0 32 } } }
	local_weights_4 { ap_memory {  { local_weights_4_address0 mem_address 1 2 }  { local_weights_4_ce0 mem_ce 1 1 }  { local_weights_4_q0 mem_dout 0 32 } } }
	input_11_cast { ap_none {  { input_11_cast in_data 0 32 } } }
	local_weights_13 { ap_memory {  { local_weights_13_address0 mem_address 1 2 }  { local_weights_13_ce0 mem_ce 1 1 }  { local_weights_13_q0 mem_dout 0 32 } } }
	input_12_cast { ap_none {  { input_12_cast in_data 0 32 } } }
	local_weights_22 { ap_memory {  { local_weights_22_address0 mem_address 1 2 }  { local_weights_22_ce0 mem_ce 1 1 }  { local_weights_22_q0 mem_dout 0 32 } } }
	input_13_cast { ap_none {  { input_13_cast in_data 0 32 } } }
	local_weights_5 { ap_memory {  { local_weights_5_address0 mem_address 1 2 }  { local_weights_5_ce0 mem_ce 1 1 }  { local_weights_5_q0 mem_dout 0 32 } } }
	input_14_cast { ap_none {  { input_14_cast in_data 0 32 } } }
	local_weights_14 { ap_memory {  { local_weights_14_address0 mem_address 1 2 }  { local_weights_14_ce0 mem_ce 1 1 }  { local_weights_14_q0 mem_dout 0 32 } } }
	input_15_cast { ap_none {  { input_15_cast in_data 0 32 } } }
	local_weights_23 { ap_memory {  { local_weights_23_address0 mem_address 1 2 }  { local_weights_23_ce0 mem_ce 1 1 }  { local_weights_23_q0 mem_dout 0 32 } } }
	input_16_cast { ap_none {  { input_16_cast in_data 0 32 } } }
	local_weights_6 { ap_memory {  { local_weights_6_address0 mem_address 1 2 }  { local_weights_6_ce0 mem_ce 1 1 }  { local_weights_6_q0 mem_dout 0 32 } } }
	input_17_cast { ap_none {  { input_17_cast in_data 0 32 } } }
	local_weights_15 { ap_memory {  { local_weights_15_address0 mem_address 1 2 }  { local_weights_15_ce0 mem_ce 1 1 }  { local_weights_15_q0 mem_dout 0 32 } } }
	input_18_cast { ap_none {  { input_18_cast in_data 0 32 } } }
	local_weights_24 { ap_memory {  { local_weights_24_address0 mem_address 1 2 }  { local_weights_24_ce0 mem_ce 1 1 }  { local_weights_24_q0 mem_dout 0 32 } } }
	input_19_cast { ap_none {  { input_19_cast in_data 0 32 } } }
	local_weights_7 { ap_memory {  { local_weights_7_address0 mem_address 1 2 }  { local_weights_7_ce0 mem_ce 1 1 }  { local_weights_7_q0 mem_dout 0 32 } } }
	input_20_cast { ap_none {  { input_20_cast in_data 0 32 } } }
	local_weights_16 { ap_memory {  { local_weights_16_address0 mem_address 1 2 }  { local_weights_16_ce0 mem_ce 1 1 }  { local_weights_16_q0 mem_dout 0 32 } } }
	input_21_cast { ap_none {  { input_21_cast in_data 0 32 } } }
	local_weights_25 { ap_memory {  { local_weights_25_address0 mem_address 1 2 }  { local_weights_25_ce0 mem_ce 1 1 }  { local_weights_25_q0 mem_dout 0 32 } } }
	input_22_cast { ap_none {  { input_22_cast in_data 0 32 } } }
	local_weights_8 { ap_memory {  { local_weights_8_address0 mem_address 1 2 }  { local_weights_8_ce0 mem_ce 1 1 }  { local_weights_8_q0 mem_dout 0 32 } } }
	input_23_cast { ap_none {  { input_23_cast in_data 0 32 } } }
	local_weights_17 { ap_memory {  { local_weights_17_address0 mem_address 1 2 }  { local_weights_17_ce0 mem_ce 1 1 }  { local_weights_17_q0 mem_dout 0 32 } } }
	input_24_cast { ap_none {  { input_24_cast in_data 0 32 } } }
	local_weights_26 { ap_memory {  { local_weights_26_address0 mem_address 1 2 }  { local_weights_26_ce0 mem_ce 1 1 }  { local_weights_26_q0 mem_dout 0 32 } } }
	sext_ln80 { ap_none {  { sext_ln80 in_data 0 32 } } }
}
