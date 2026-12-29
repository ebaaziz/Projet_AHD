# This script segment is generated automatically by AutoPilot

set name convolution2d_urem_6ns_3ns_2_10_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {urem} IMPL {auto} LATENCY 9 ALLOW_PRAGMA 1
}


set name convolution2d_mul_6ns_8ns_13_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler convolution2d_mac_muladd_5ns_4ns_5ns_7_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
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
    id 9 \
    name local_input_layer \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer \
    op interface \
    ports { local_input_layer_address0 { O 7 vector } local_input_layer_ce0 { O 1 bit } local_input_layer_we0 { O 1 bit } local_input_layer_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 10 \
    name local_input_layer_1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_1 \
    op interface \
    ports { local_input_layer_1_address0 { O 7 vector } local_input_layer_1_ce0 { O 1 bit } local_input_layer_1_we0 { O 1 bit } local_input_layer_1_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 11 \
    name local_input_layer_2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_2 \
    op interface \
    ports { local_input_layer_2_address0 { O 7 vector } local_input_layer_2_ce0 { O 1 bit } local_input_layer_2_we0 { O 1 bit } local_input_layer_2_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 12 \
    name local_input_layer_3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_3 \
    op interface \
    ports { local_input_layer_3_address0 { O 7 vector } local_input_layer_3_ce0 { O 1 bit } local_input_layer_3_we0 { O 1 bit } local_input_layer_3_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 13 \
    name local_input_layer_4 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_4 \
    op interface \
    ports { local_input_layer_4_address0 { O 7 vector } local_input_layer_4_ce0 { O 1 bit } local_input_layer_4_we0 { O 1 bit } local_input_layer_4_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 14 \
    name local_input_layer_5 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_5 \
    op interface \
    ports { local_input_layer_5_address0 { O 7 vector } local_input_layer_5_ce0 { O 1 bit } local_input_layer_5_we0 { O 1 bit } local_input_layer_5_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_5'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 15 \
    name local_input_layer_6 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_6 \
    op interface \
    ports { local_input_layer_6_address0 { O 7 vector } local_input_layer_6_ce0 { O 1 bit } local_input_layer_6_we0 { O 1 bit } local_input_layer_6_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 16 \
    name local_input_layer_7 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_7 \
    op interface \
    ports { local_input_layer_7_address0 { O 7 vector } local_input_layer_7_ce0 { O 1 bit } local_input_layer_7_we0 { O 1 bit } local_input_layer_7_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 17 \
    name local_input_layer_8 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_8 \
    op interface \
    ports { local_input_layer_8_address0 { O 7 vector } local_input_layer_8_ce0 { O 1 bit } local_input_layer_8_we0 { O 1 bit } local_input_layer_8_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_8'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 18 \
    name local_input_layer_9 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_9 \
    op interface \
    ports { local_input_layer_9_address0 { O 7 vector } local_input_layer_9_ce0 { O 1 bit } local_input_layer_9_we0 { O 1 bit } local_input_layer_9_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_9'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 19 \
    name local_input_layer_10 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_10 \
    op interface \
    ports { local_input_layer_10_address0 { O 7 vector } local_input_layer_10_ce0 { O 1 bit } local_input_layer_10_we0 { O 1 bit } local_input_layer_10_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_10'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 20 \
    name local_input_layer_11 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_11 \
    op interface \
    ports { local_input_layer_11_address0 { O 7 vector } local_input_layer_11_ce0 { O 1 bit } local_input_layer_11_we0 { O 1 bit } local_input_layer_11_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_11'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 21 \
    name local_input_layer_12 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_12 \
    op interface \
    ports { local_input_layer_12_address0 { O 7 vector } local_input_layer_12_ce0 { O 1 bit } local_input_layer_12_we0 { O 1 bit } local_input_layer_12_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_12'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 22 \
    name local_input_layer_13 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_13 \
    op interface \
    ports { local_input_layer_13_address0 { O 7 vector } local_input_layer_13_ce0 { O 1 bit } local_input_layer_13_we0 { O 1 bit } local_input_layer_13_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_13'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 23 \
    name local_input_layer_14 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_14 \
    op interface \
    ports { local_input_layer_14_address0 { O 7 vector } local_input_layer_14_ce0 { O 1 bit } local_input_layer_14_we0 { O 1 bit } local_input_layer_14_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_14'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 24 \
    name local_input_layer_15 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_15 \
    op interface \
    ports { local_input_layer_15_address0 { O 7 vector } local_input_layer_15_ce0 { O 1 bit } local_input_layer_15_we0 { O 1 bit } local_input_layer_15_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_15'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 25 \
    name local_input_layer_16 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_16 \
    op interface \
    ports { local_input_layer_16_address0 { O 7 vector } local_input_layer_16_ce0 { O 1 bit } local_input_layer_16_we0 { O 1 bit } local_input_layer_16_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_16'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 26 \
    name local_input_layer_17 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_17 \
    op interface \
    ports { local_input_layer_17_address0 { O 7 vector } local_input_layer_17_ce0 { O 1 bit } local_input_layer_17_we0 { O 1 bit } local_input_layer_17_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_17'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 27 \
    name local_input_layer_18 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_18 \
    op interface \
    ports { local_input_layer_18_address0 { O 7 vector } local_input_layer_18_ce0 { O 1 bit } local_input_layer_18_we0 { O 1 bit } local_input_layer_18_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_18'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 28 \
    name local_input_layer_19 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_19 \
    op interface \
    ports { local_input_layer_19_address0 { O 7 vector } local_input_layer_19_ce0 { O 1 bit } local_input_layer_19_we0 { O 1 bit } local_input_layer_19_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_19'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 29 \
    name local_input_layer_20 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_20 \
    op interface \
    ports { local_input_layer_20_address0 { O 7 vector } local_input_layer_20_ce0 { O 1 bit } local_input_layer_20_we0 { O 1 bit } local_input_layer_20_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_20'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 30 \
    name local_input_layer_21 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_21 \
    op interface \
    ports { local_input_layer_21_address0 { O 7 vector } local_input_layer_21_ce0 { O 1 bit } local_input_layer_21_we0 { O 1 bit } local_input_layer_21_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_21'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 31 \
    name local_input_layer_22 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_22 \
    op interface \
    ports { local_input_layer_22_address0 { O 7 vector } local_input_layer_22_ce0 { O 1 bit } local_input_layer_22_we0 { O 1 bit } local_input_layer_22_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_22'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 32 \
    name local_input_layer_23 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_23 \
    op interface \
    ports { local_input_layer_23_address0 { O 7 vector } local_input_layer_23_ce0 { O 1 bit } local_input_layer_23_we0 { O 1 bit } local_input_layer_23_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_23'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 33 \
    name local_input_layer_24 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_24 \
    op interface \
    ports { local_input_layer_24_address0 { O 7 vector } local_input_layer_24_ce0 { O 1 bit } local_input_layer_24_we0 { O 1 bit } local_input_layer_24_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_24'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 34 \
    name local_input_layer_25 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_25 \
    op interface \
    ports { local_input_layer_25_address0 { O 7 vector } local_input_layer_25_ce0 { O 1 bit } local_input_layer_25_we0 { O 1 bit } local_input_layer_25_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_25'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 35 \
    name local_input_layer_26 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename local_input_layer_26 \
    op interface \
    ports { local_input_layer_26_address0 { O 7 vector } local_input_layer_26_ce0 { O 1 bit } local_input_layer_26_we0 { O 1 bit } local_input_layer_26_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_input_layer_26'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 36 \
    name image_r \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename image_r \
    op interface \
    ports { image_r_address0 { O 12 vector } image_r_ce0 { O 1 bit } image_r_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'image_r'"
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
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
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


# flow_control definition:
set InstName convolution2d_flow_control_loop_pipe_sequential_init_U
set CompName convolution2d_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix convolution2d_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


