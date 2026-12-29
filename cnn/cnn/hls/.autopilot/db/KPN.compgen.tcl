# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {conv1_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {max1_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {conv2_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {max2_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {conv3_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {max3_stream_U}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler predict_fifo_w32_d2_S BINDTYPE {storage} TYPE {fifo} IMPL {srl} ALLOW_PRAGMA 1 INSTNAME {dense1_stream_U}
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
    id 92 \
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
    id 93 \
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
    id 94 \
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
    id 95 \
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
    id 96 \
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
    id 97 \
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
    id 98 \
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
    id 99 \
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
    id 101 \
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
    id 102 \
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
    id 91 \
    name image_stream \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_image_stream \
    op interface \
    ports { image_stream_dout { I 32 vector } image_stream_empty_n { I 1 bit } image_stream_read { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 100 \
    name result_stream \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_result_stream \
    op interface \
    ports { result_stream_din { O 32 vector } result_stream_full_n { I 1 bit } result_stream_write { O 1 bit } } \
} "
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
    ports { ap_ready { O 1 bit } } \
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


