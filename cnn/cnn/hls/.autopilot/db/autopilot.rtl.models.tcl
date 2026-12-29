set SynModuleInfo {
  {SRCNAME {array_to_stream<32, 32, 3, ap_fixed<32, 16, 5, 3, 0> >} MODELNAME array_to_stream_32_32_3_ap_fixed_32_16_5_3_0_s RTLNAME predict_array_to_stream_32_32_3_ap_fixed_32_16_5_3_0_s}
  {SRCNAME convolution2d_stream<32,32,3,32,ap_fixed,ap_fixed<16,2,5,3,0>> MODELNAME convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s RTLNAME predict_convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_mul_32s_16s_48_1_1 RTLNAME predict_mul_32s_16s_48_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME predict_urem_5ns_3ns_2_9_seq_1 RTLNAME predict_urem_5ns_3ns_2_9_seq_1 BINDTYPE op TYPE urem IMPL auto_seq LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME predict_urem_5ns_3ns_2_9_1 RTLNAME predict_urem_5ns_3ns_2_9_1 BINDTYPE op TYPE urem IMPL auto LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME predict_convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2P_bkb RTLNAME predict_convolution2d_stream_32_32_3_32_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2P_bkb BINDTYPE storage TYPE ram_t2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {max_pool_stream<30, 30, 32, 2, ap_fixed<32, 16, 5, 3, 0> >} MODELNAME max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s RTLNAME predict_max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W RTLNAME predict_max_pool_stream_30_30_32_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME convolution2d_stream<15,15,32,64,ap_fixed,ap_fixed<16,2,5,3,0>> MODELNAME convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s RTLNAME predict_convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_mul_32s_16s_46_1_1 RTLNAME predict_mul_32s_16s_46_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME predict_urem_4ns_3ns_4_8_seq_1 RTLNAME predict_urem_4ns_3ns_4_8_seq_1 BINDTYPE op TYPE urem IMPL auto_seq LATENCY 7 ALLOW_PRAGMA 1}
      {MODELNAME predict_urem_4ns_3ns_4_8_1 RTLNAME predict_urem_4ns_3ns_4_8_1 BINDTYPE op TYPE urem IMPL auto LATENCY 7 ALLOW_PRAGMA 1}
      {MODELNAME predict_convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2Pcud RTLNAME predict_convolution2d_stream_15_15_32_64_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2Pcud BINDTYPE storage TYPE ram_t2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {max_pool_stream<13, 13, 64, 2, ap_fixed<32, 16, 5, 3, 0> >} MODELNAME max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s RTLNAME predict_max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W RTLNAME predict_max_pool_stream_13_13_64_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME convolution2d_stream<6,6,64,64,ap_fixed,ap_fixed<16,2,5,3,0>> MODELNAME convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s RTLNAME predict_convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_urem_3ns_3ns_3_7_1 RTLNAME predict_urem_3ns_3ns_3_7_1 BINDTYPE op TYPE urem IMPL auto LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME predict_convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2P_BdEe RTLNAME predict_convolution2d_stream_6_6_64_64_ap_fixed_ap_fixed_16_2_5_3_0_s_cache_RAM_T2P_BdEe BINDTYPE storage TYPE ram_t2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {max_pool_stream<4, 4, 64, 2, ap_fixed<32, 16, 5, 3, 0> >} MODELNAME max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s RTLNAME predict_max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W RTLNAME predict_max_pool_stream_4_4_64_2_ap_fixed_32_16_5_3_0_s_buffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {dense_stream<256, 64, ap_fixed<32, 16, 5, 3, 0>, ap_fixed<16, 2, 5, 3, 0> >} MODELNAME dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s RTLNAME predict_dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_fadd_32ns_32ns_32_5_full_dsp_1 RTLNAME predict_fadd_32ns_32ns_32_5_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME predict_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME predict_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME predict_fpext_32ns_64_2_no_dsp_1 RTLNAME predict_fpext_32ns_64_2_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME predict_fcmp_32ns_32ns_1_2_no_dsp_1 RTLNAME predict_fcmp_32ns_32ns_1_2_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME predict_ctlz_32_32_1_1 RTLNAME predict_ctlz_32_32_1_1 BINDTYPE op TYPE ctlz IMPL auto}
      {MODELNAME predict_bitselect_1ns_32ns_5ns_1_1_1 RTLNAME predict_bitselect_1ns_32ns_5ns_1_1_1 BINDTYPE op TYPE bitselect IMPL auto}
      {MODELNAME predict_ctlz_16_16_1_1 RTLNAME predict_ctlz_16_16_1_1 BINDTYPE op TYPE ctlz IMPL auto}
      {MODELNAME predict_sparsemux_9_3_32_1_1 RTLNAME predict_sparsemux_9_3_32_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME predict_dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s_buffer_RAM_AUTeOg RTLNAME predict_dense_stream_256_64_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s_buffer_RAM_AUTeOg BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME dense_normal_stream<64,10,ap_fixed,ap_fixed<16,2,5,3,0>> MODELNAME dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s RTLNAME predict_dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_fdiv_32ns_32ns_32_16_no_dsp_1 RTLNAME predict_fdiv_32ns_32ns_32_16_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 15 ALLOW_PRAGMA 1}
      {MODELNAME predict_fexp_32ns_32ns_32_9_full_dsp_1 RTLNAME predict_fexp_32ns_32ns_32_9_full_dsp_1 BINDTYPE op TYPE fexp IMPL fulldsp LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME predict_dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s_buffer_RAM_AUTO_1R1W RTLNAME predict_dense_normal_stream_64_10_ap_fixed_ap_fixed_16_2_5_3_0_s_buffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME KPN MODELNAME KPN RTLNAME predict_KPN
    SUBMODULES {
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME conv1_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME max1_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME conv2_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME max2_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME conv3_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME max3_stream_U}
      {MODELNAME predict_fifo_w32_d2_S RTLNAME predict_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME dense1_stream_U}
    }
  }
  {SRCNAME {stream_to_array<10, ap_fixed<32, 16, 5, 3, 0> >} MODELNAME stream_to_array_10_ap_fixed_32_16_5_3_0_s RTLNAME predict_stream_to_array_10_ap_fixed_32_16_5_3_0_s}
  {SRCNAME {predict_stream<ap_fixed<32, 16, 5, 3, 0>, ap_fixed<16, 2, 5, 3, 0> >} MODELNAME predict_stream_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s RTLNAME predict_predict_stream_ap_fixed_32_16_5_3_0_ap_fixed_16_2_5_3_0_s
    SUBMODULES {
      {MODELNAME predict_fifo_w32_d2_S_x RTLNAME predict_fifo_w32_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME image_stream_U}
      {MODELNAME predict_fifo_w32_d2_S_x RTLNAME predict_fifo_w32_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME result_stream_U}
      {MODELNAME predict_start_for_stream_to_array_10_ap_fixed_32_16_5_3_0_U0 RTLNAME predict_start_for_stream_to_array_10_ap_fixed_32_16_5_3_0_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_stream_to_array_10_ap_fixed_32_16_5_3_0_U0_U}
    }
  }
  {SRCNAME predict MODELNAME predict RTLNAME predict IS_TOP 1}
}
