# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {image_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S_x BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {result_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_start_for_stream_to_array_10_ap_fixed_32_16_5_3_0_U0 BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {start_for_stream_to_array_10_ap_fixed_32_16_5_3_0_U0_U}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 108 \
    name image_r \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename image_r \
    op interface \
    ports { image_r_address0 { O 12 vector } image_r_ce0 { O 1 bit } image_r_d0 { O 32 vector } image_r_q0 { I 32 vector } image_r_we0 { O 1 bit } image_r_address1 { O 12 vector } image_r_ce1 { O 1 bit } image_r_d1 { O 32 vector } image_r_q1 { I 32 vector } image_r_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'image_r'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 109 \
    name result \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename result \
    op interface \
    ports { result_address0 { O 4 vector } result_ce0 { O 1 bit } result_d0 { O 32 vector } result_q0 { I 32 vector } result_we0 { O 1 bit } result_address1 { O 4 vector } result_ce1 { O 1 bit } result_d1 { O 32 vector } result_q1 { I 32 vector } result_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'result'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 110 \
    name layer_conv1_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv1_weights \
    op interface \
    ports { layer_conv1_weights_address0 { O 10 vector } layer_conv1_weights_ce0 { O 1 bit } layer_conv1_weights_d0 { O 16 vector } layer_conv1_weights_q0 { I 16 vector } layer_conv1_weights_we0 { O 1 bit } layer_conv1_weights_address1 { O 10 vector } layer_conv1_weights_ce1 { O 1 bit } layer_conv1_weights_d1 { O 16 vector } layer_conv1_weights_q1 { I 16 vector } layer_conv1_weights_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv1_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 111 \
    name layer_conv1_biases \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv1_biases \
    op interface \
    ports { layer_conv1_biases_address0 { O 5 vector } layer_conv1_biases_ce0 { O 1 bit } layer_conv1_biases_d0 { O 16 vector } layer_conv1_biases_q0 { I 16 vector } layer_conv1_biases_we0 { O 1 bit } layer_conv1_biases_address1 { O 5 vector } layer_conv1_biases_ce1 { O 1 bit } layer_conv1_biases_d1 { O 16 vector } layer_conv1_biases_q1 { I 16 vector } layer_conv1_biases_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv1_biases'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 112 \
    name layer_conv2_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv2_weights \
    op interface \
    ports { layer_conv2_weights_address0 { O 15 vector } layer_conv2_weights_ce0 { O 1 bit } layer_conv2_weights_d0 { O 16 vector } layer_conv2_weights_q0 { I 16 vector } layer_conv2_weights_we0 { O 1 bit } layer_conv2_weights_address1 { O 15 vector } layer_conv2_weights_ce1 { O 1 bit } layer_conv2_weights_d1 { O 16 vector } layer_conv2_weights_q1 { I 16 vector } layer_conv2_weights_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv2_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 113 \
    name layer_conv2_biases \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv2_biases \
    op interface \
    ports { layer_conv2_biases_address0 { O 6 vector } layer_conv2_biases_ce0 { O 1 bit } layer_conv2_biases_d0 { O 16 vector } layer_conv2_biases_q0 { I 16 vector } layer_conv2_biases_we0 { O 1 bit } layer_conv2_biases_address1 { O 6 vector } layer_conv2_biases_ce1 { O 1 bit } layer_conv2_biases_d1 { O 16 vector } layer_conv2_biases_q1 { I 16 vector } layer_conv2_biases_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv2_biases'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 114 \
    name layer_conv3_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv3_weights \
    op interface \
    ports { layer_conv3_weights_address0 { O 16 vector } layer_conv3_weights_ce0 { O 1 bit } layer_conv3_weights_d0 { O 16 vector } layer_conv3_weights_q0 { I 16 vector } layer_conv3_weights_we0 { O 1 bit } layer_conv3_weights_address1 { O 16 vector } layer_conv3_weights_ce1 { O 1 bit } layer_conv3_weights_d1 { O 16 vector } layer_conv3_weights_q1 { I 16 vector } layer_conv3_weights_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv3_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 115 \
    name layer_conv3_biases \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_conv3_biases \
    op interface \
    ports { layer_conv3_biases_address0 { O 6 vector } layer_conv3_biases_ce0 { O 1 bit } layer_conv3_biases_d0 { O 16 vector } layer_conv3_biases_q0 { I 16 vector } layer_conv3_biases_we0 { O 1 bit } layer_conv3_biases_address1 { O 6 vector } layer_conv3_biases_ce1 { O 1 bit } layer_conv3_biases_d1 { O 16 vector } layer_conv3_biases_q1 { I 16 vector } layer_conv3_biases_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_conv3_biases'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 116 \
    name layer_dense1_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_dense1_weights \
    op interface \
    ports { layer_dense1_weights_address0 { O 14 vector } layer_dense1_weights_ce0 { O 1 bit } layer_dense1_weights_d0 { O 16 vector } layer_dense1_weights_q0 { I 16 vector } layer_dense1_weights_we0 { O 1 bit } layer_dense1_weights_address1 { O 14 vector } layer_dense1_weights_ce1 { O 1 bit } layer_dense1_weights_d1 { O 16 vector } layer_dense1_weights_q1 { I 16 vector } layer_dense1_weights_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_dense1_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 117 \
    name layer_dense1_biases \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_dense1_biases \
    op interface \
    ports { layer_dense1_biases_address0 { O 6 vector } layer_dense1_biases_ce0 { O 1 bit } layer_dense1_biases_d0 { O 16 vector } layer_dense1_biases_q0 { I 16 vector } layer_dense1_biases_we0 { O 1 bit } layer_dense1_biases_address1 { O 6 vector } layer_dense1_biases_ce1 { O 1 bit } layer_dense1_biases_d1 { O 16 vector } layer_dense1_biases_q1 { I 16 vector } layer_dense1_biases_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_dense1_biases'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 118 \
    name layer_dense2_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_dense2_weights \
    op interface \
    ports { layer_dense2_weights_address0 { O 10 vector } layer_dense2_weights_ce0 { O 1 bit } layer_dense2_weights_d0 { O 16 vector } layer_dense2_weights_q0 { I 16 vector } layer_dense2_weights_we0 { O 1 bit } layer_dense2_weights_address1 { O 10 vector } layer_dense2_weights_ce1 { O 1 bit } layer_dense2_weights_d1 { O 16 vector } layer_dense2_weights_q1 { I 16 vector } layer_dense2_weights_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_dense2_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 119 \
    name layer_dense2_biases \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename layer_dense2_biases \
    op interface \
    ports { layer_dense2_biases_address0 { O 4 vector } layer_dense2_biases_ce0 { O 1 bit } layer_dense2_biases_d0 { O 16 vector } layer_dense2_biases_q0 { I 16 vector } layer_dense2_biases_we0 { O 1 bit } layer_dense2_biases_address1 { O 4 vector } layer_dense2_biases_ce1 { O 1 bit } layer_dense2_biases_d1 { O 16 vector } layer_dense2_biases_q1 { I 16 vector } layer_dense2_biases_we1 { O 1 bit } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'layer_dense2_biases'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


