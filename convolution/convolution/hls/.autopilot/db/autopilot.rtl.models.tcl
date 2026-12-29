set SynModuleInfo {
  {SRCNAME convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>>_Pipeline_VITIS_LOO.1 MODELNAME convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO_1 RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO_1
    SUBMODULES {
      {MODELNAME convolution2d_urem_6ns_3ns_2_10_1 RTLNAME convolution2d_urem_6ns_3ns_2_10_1 BINDTYPE op TYPE urem IMPL auto LATENCY 9 ALLOW_PRAGMA 1}
      {MODELNAME convolution2d_mul_6ns_8ns_13_1_1 RTLNAME convolution2d_mul_6ns_8ns_13_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME convolution2d_mac_muladd_5ns_4ns_5ns_7_4_1 RTLNAME convolution2d_mac_muladd_5ns_4ns_5ns_7_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME convolution2d_flow_control_loop_pipe_sequential_init RTLNAME convolution2d_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME convolution2d_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>>_Pipeline_VITIS_LOO MODELNAME convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_VITIS_LOO}
  {SRCNAME convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>>_Pipeline_loop_outp MODELNAME convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_loop_outp RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_Pipeline_loop_outp
    SUBMODULES {
      {MODELNAME convolution2d_mul_32s_32s_48_1_1 RTLNAME convolution2d_mul_32s_32s_48_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME convolution2d_optim<32,32,3,4,ap_fixed,ap_fixed<32,16,5,3,0>> MODELNAME convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s
    SUBMODULES {
      {MODELNAME convolution2d_sparsemux_7_2_32_1_1 RTLNAME convolution2d_sparsemux_7_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME convolution2d_mul_5ns_7ns_11_1_1 RTLNAME convolution2d_mul_5ns_7ns_11_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME convolution2d_mul_4ns_5ns_7_1_1 RTLNAME convolution2d_mul_4ns_5ns_7_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s_local_input_laybkb RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s_local_input_laybkb BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s_local_weights_RCeG RTLNAME convolution2d_convolution2d_optim_32_32_3_4_ap_fixed_ap_fixed_32_16_5_3_0_s_local_weights_RCeG BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME convolution2d MODELNAME convolution2d RTLNAME convolution2d IS_TOP 1}
}
