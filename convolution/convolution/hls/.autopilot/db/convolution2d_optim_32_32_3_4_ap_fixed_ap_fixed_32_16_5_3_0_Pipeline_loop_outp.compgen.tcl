# This script segment is generated automatically by AutoPilot

set name convolution2d_mul_32s_32s_48_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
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
    id 94 \
    name result \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename result \
    op interface \
    ports { result_address0 { O 12 vector } result_ce0 { O 1 bit } result_we0 { O 1 bit } result_d0 { O 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'result'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 95 \
    name local_weights \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights \
    op interface \
    ports { local_weights_address0 { O 2 vector } local_weights_ce0 { O 1 bit } local_weights_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 97 \
    name local_weights_9 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_9 \
    op interface \
    ports { local_weights_9_address0 { O 2 vector } local_weights_9_ce0 { O 1 bit } local_weights_9_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_9'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 99 \
    name local_weights_18 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_18 \
    op interface \
    ports { local_weights_18_address0 { O 2 vector } local_weights_18_ce0 { O 1 bit } local_weights_18_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_18'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 101 \
    name local_weights_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_1 \
    op interface \
    ports { local_weights_1_address0 { O 2 vector } local_weights_1_ce0 { O 1 bit } local_weights_1_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 103 \
    name local_weights_10 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_10 \
    op interface \
    ports { local_weights_10_address0 { O 2 vector } local_weights_10_ce0 { O 1 bit } local_weights_10_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_10'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 105 \
    name local_weights_19 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_19 \
    op interface \
    ports { local_weights_19_address0 { O 2 vector } local_weights_19_ce0 { O 1 bit } local_weights_19_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_19'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 107 \
    name local_weights_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_2 \
    op interface \
    ports { local_weights_2_address0 { O 2 vector } local_weights_2_ce0 { O 1 bit } local_weights_2_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 109 \
    name local_weights_11 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_11 \
    op interface \
    ports { local_weights_11_address0 { O 2 vector } local_weights_11_ce0 { O 1 bit } local_weights_11_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_11'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 111 \
    name local_weights_20 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_20 \
    op interface \
    ports { local_weights_20_address0 { O 2 vector } local_weights_20_ce0 { O 1 bit } local_weights_20_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_20'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 113 \
    name local_weights_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_3 \
    op interface \
    ports { local_weights_3_address0 { O 2 vector } local_weights_3_ce0 { O 1 bit } local_weights_3_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 115 \
    name local_weights_12 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_12 \
    op interface \
    ports { local_weights_12_address0 { O 2 vector } local_weights_12_ce0 { O 1 bit } local_weights_12_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_12'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 117 \
    name local_weights_21 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_21 \
    op interface \
    ports { local_weights_21_address0 { O 2 vector } local_weights_21_ce0 { O 1 bit } local_weights_21_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_21'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 119 \
    name local_weights_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_4 \
    op interface \
    ports { local_weights_4_address0 { O 2 vector } local_weights_4_ce0 { O 1 bit } local_weights_4_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 121 \
    name local_weights_13 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_13 \
    op interface \
    ports { local_weights_13_address0 { O 2 vector } local_weights_13_ce0 { O 1 bit } local_weights_13_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_13'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 123 \
    name local_weights_22 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_22 \
    op interface \
    ports { local_weights_22_address0 { O 2 vector } local_weights_22_ce0 { O 1 bit } local_weights_22_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_22'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 125 \
    name local_weights_5 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_5 \
    op interface \
    ports { local_weights_5_address0 { O 2 vector } local_weights_5_ce0 { O 1 bit } local_weights_5_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_5'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 127 \
    name local_weights_14 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_14 \
    op interface \
    ports { local_weights_14_address0 { O 2 vector } local_weights_14_ce0 { O 1 bit } local_weights_14_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_14'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 129 \
    name local_weights_23 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_23 \
    op interface \
    ports { local_weights_23_address0 { O 2 vector } local_weights_23_ce0 { O 1 bit } local_weights_23_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_23'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 131 \
    name local_weights_6 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_6 \
    op interface \
    ports { local_weights_6_address0 { O 2 vector } local_weights_6_ce0 { O 1 bit } local_weights_6_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 133 \
    name local_weights_15 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_15 \
    op interface \
    ports { local_weights_15_address0 { O 2 vector } local_weights_15_ce0 { O 1 bit } local_weights_15_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_15'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 135 \
    name local_weights_24 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_24 \
    op interface \
    ports { local_weights_24_address0 { O 2 vector } local_weights_24_ce0 { O 1 bit } local_weights_24_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_24'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 137 \
    name local_weights_7 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_7 \
    op interface \
    ports { local_weights_7_address0 { O 2 vector } local_weights_7_ce0 { O 1 bit } local_weights_7_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 139 \
    name local_weights_16 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_16 \
    op interface \
    ports { local_weights_16_address0 { O 2 vector } local_weights_16_ce0 { O 1 bit } local_weights_16_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_16'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 141 \
    name local_weights_25 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_25 \
    op interface \
    ports { local_weights_25_address0 { O 2 vector } local_weights_25_ce0 { O 1 bit } local_weights_25_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_25'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 143 \
    name local_weights_8 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_8 \
    op interface \
    ports { local_weights_8_address0 { O 2 vector } local_weights_8_ce0 { O 1 bit } local_weights_8_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_8'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 145 \
    name local_weights_17 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_17 \
    op interface \
    ports { local_weights_17_address0 { O 2 vector } local_weights_17_ce0 { O 1 bit } local_weights_17_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_17'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 147 \
    name local_weights_26 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename local_weights_26 \
    op interface \
    ports { local_weights_26_address0 { O 2 vector } local_weights_26_ce0 { O 1 bit } local_weights_26_q0 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'local_weights_26'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 93 \
    name empty \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_empty \
    op interface \
    ports { empty { I 12 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 96 \
    name input_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_cast \
    op interface \
    ports { input_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 98 \
    name input_1_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_1_cast \
    op interface \
    ports { input_1_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 100 \
    name input_2_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_2_cast \
    op interface \
    ports { input_2_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 102 \
    name input_3_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_3_cast \
    op interface \
    ports { input_3_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 104 \
    name input_4_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_4_cast \
    op interface \
    ports { input_4_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 106 \
    name input_5_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_5_cast \
    op interface \
    ports { input_5_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 108 \
    name input_6_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_6_cast \
    op interface \
    ports { input_6_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 110 \
    name input_7_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_7_cast \
    op interface \
    ports { input_7_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 112 \
    name input_8_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_8_cast \
    op interface \
    ports { input_8_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 114 \
    name input_9_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_9_cast \
    op interface \
    ports { input_9_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 116 \
    name input_26_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_26_cast \
    op interface \
    ports { input_26_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 118 \
    name input_10_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_10_cast \
    op interface \
    ports { input_10_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 120 \
    name input_11_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_11_cast \
    op interface \
    ports { input_11_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 122 \
    name input_12_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_12_cast \
    op interface \
    ports { input_12_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 124 \
    name input_13_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_13_cast \
    op interface \
    ports { input_13_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 126 \
    name input_14_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_14_cast \
    op interface \
    ports { input_14_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 128 \
    name input_15_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_15_cast \
    op interface \
    ports { input_15_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 130 \
    name input_16_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_16_cast \
    op interface \
    ports { input_16_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 132 \
    name input_17_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_17_cast \
    op interface \
    ports { input_17_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 134 \
    name input_18_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_18_cast \
    op interface \
    ports { input_18_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 136 \
    name input_19_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_19_cast \
    op interface \
    ports { input_19_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 138 \
    name input_20_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_20_cast \
    op interface \
    ports { input_20_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 140 \
    name input_21_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_21_cast \
    op interface \
    ports { input_21_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 142 \
    name input_22_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_22_cast \
    op interface \
    ports { input_22_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 144 \
    name input_23_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_23_cast \
    op interface \
    ports { input_23_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 146 \
    name input_24_cast \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_input_24_cast \
    op interface \
    ports { input_24_cast { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 148 \
    name sext_ln80 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln80 \
    op interface \
    ports { sext_ln80 { I 32 vector } } \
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


