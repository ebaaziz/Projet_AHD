; ModuleID = 'C:/TPs_5A/Projet_AHD/lab2_AHD-1/lab2_AHD/cnn/cnn/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>" = type { %"struct.ap_fixed_base<32, 16, true, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed_base<32, 16, true, AP_TRN, AP_WRAP, 0>" = type { %"struct.ssdm_int<32, true>" }
%"struct.ssdm_int<32, true>" = type { i32 }
%"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>" = type { %"struct.ap_fixed_base<16, 2, true, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed_base<16, 2, true, AP_TRN, AP_WRAP, 0>" = type { %"struct.ssdm_int<16, true>" }
%"struct.ssdm_int<16, true>" = type { i16 }

; Function Attrs: noinline
define void @apatb_predict_ir([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="32" %image, %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull "fpga.decayed.dim.hint"="10" %result, [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull "fpga.decayed.dim.hint"="32" %layer_conv1_weights, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull "fpga.decayed.dim.hint"="32" %layer_conv1_biases, [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_conv2_weights, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_conv2_biases, [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_conv3_weights, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_conv3_biases, [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_dense1_weights, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull "fpga.decayed.dim.hint"="64" %layer_dense1_biases, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias nonnull "fpga.decayed.dim.hint"="10" %layer_dense2_weights, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull "fpga.decayed.dim.hint"="10" %layer_dense2_biases) local_unnamed_addr #0 {
entry:
  %0 = bitcast [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %image to [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %1 = call i8* @malloc(i64 12288)
  %image_copy = bitcast i8* %1 to [32 x [32 x [3 x i32]]]*
  %2 = bitcast %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"* %result to [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]*
  %result_copy = alloca [10 x i32], align 512
  %3 = bitcast [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %layer_conv1_weights to [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %layer_conv1_weights_copy = alloca [32 x [3 x [3 x [3 x i16]]]], align 512
  %4 = bitcast %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %layer_conv1_biases to [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %layer_conv1_biases_copy = alloca [32 x i16], align 512
  %5 = bitcast [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %layer_conv2_weights to [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %6 = call i8* @malloc(i64 36864)
  %layer_conv2_weights_copy = bitcast i8* %6 to [64 x [32 x [3 x [3 x i16]]]]*
  %7 = bitcast %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %layer_conv2_biases to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %layer_conv2_biases_copy = alloca [64 x i16], align 512
  %8 = bitcast [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %layer_conv3_weights to [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %9 = call i8* @malloc(i64 73728)
  %layer_conv3_weights_copy = bitcast i8* %9 to [64 x [64 x [3 x [3 x i16]]]]*
  %10 = bitcast %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %layer_conv3_biases to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %layer_conv3_biases_copy = alloca [64 x i16], align 512
  %11 = bitcast [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %layer_dense1_weights to [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]*
  %12 = call i8* @malloc(i64 32768)
  %layer_dense1_weights_copy = bitcast i8* %12 to [64 x [256 x i16]]*
  %13 = bitcast %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %layer_dense1_biases to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %layer_dense1_biases_copy = alloca [64 x i16], align 512
  %14 = bitcast [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %layer_dense2_weights to [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]*
  %layer_dense2_weights_copy = alloca [10 x [64 x i16]], align 512
  %15 = bitcast %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %layer_dense2_biases to [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %layer_dense2_biases_copy = alloca [10 x i16], align 512
  call fastcc void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %0, [32 x [32 x [3 x i32]]]* %image_copy, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* nonnull %2, [10 x i32]* nonnull align 512 %result_copy, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %3, [32 x [3 x [3 x [3 x i16]]]]* nonnull align 512 %layer_conv1_weights_copy, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %4, [32 x i16]* nonnull align 512 %layer_conv1_biases_copy, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %5, [64 x [32 x [3 x [3 x i16]]]]* %layer_conv2_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %7, [64 x i16]* nonnull align 512 %layer_conv2_biases_copy, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %8, [64 x [64 x [3 x [3 x i16]]]]* %layer_conv3_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %10, [64 x i16]* nonnull align 512 %layer_conv3_biases_copy, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %11, [64 x [256 x i16]]* %layer_dense1_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %13, [64 x i16]* nonnull align 512 %layer_dense1_biases_copy, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %14, [10 x [64 x i16]]* nonnull align 512 %layer_dense2_weights_copy, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %15, [10 x i16]* nonnull align 512 %layer_dense2_biases_copy)
  call void @apatb_predict_hw([32 x [32 x [3 x i32]]]* %image_copy, [10 x i32]* %result_copy, [32 x [3 x [3 x [3 x i16]]]]* %layer_conv1_weights_copy, [32 x i16]* %layer_conv1_biases_copy, [64 x [32 x [3 x [3 x i16]]]]* %layer_conv2_weights_copy, [64 x i16]* %layer_conv2_biases_copy, [64 x [64 x [3 x [3 x i16]]]]* %layer_conv3_weights_copy, [64 x i16]* %layer_conv3_biases_copy, [64 x [256 x i16]]* %layer_dense1_weights_copy, [64 x i16]* %layer_dense1_biases_copy, [10 x [64 x i16]]* %layer_dense2_weights_copy, [10 x i16]* %layer_dense2_biases_copy)
  call void @copy_back([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0, [32 x [32 x [3 x i32]]]* %image_copy, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %2, [10 x i32]* %result_copy, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %3, [32 x [3 x [3 x [3 x i16]]]]* %layer_conv1_weights_copy, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %4, [32 x i16]* %layer_conv1_biases_copy, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %5, [64 x [32 x [3 x [3 x i16]]]]* %layer_conv2_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %7, [64 x i16]* %layer_conv2_biases_copy, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %8, [64 x [64 x [3 x [3 x i16]]]]* %layer_conv3_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %10, [64 x i16]* %layer_conv3_biases_copy, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %11, [64 x [256 x i16]]* %layer_dense1_weights_copy, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %13, [64 x i16]* %layer_dense1_biases_copy, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %14, [10 x [64 x i16]]* %layer_dense2_weights_copy, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %15, [10 x i16]* %layer_dense2_biases_copy)
  call void @free(i8* %1)
  call void @free(i8* %6)
  call void @free(i8* %9)
  call void @free(i8* %12)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly "unpacked"="0", [32 x [32 x [3 x i32]]]* "unpacked"="1", [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="2", [10 x i32]* noalias nocapture align 512 "unpacked"="3.0", [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly "unpacked"="4", [32 x [3 x [3 x [3 x i16]]]]* align 512 "unpacked"="5", [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="6", [32 x i16]* noalias nocapture align 512 "unpacked"="7.0", [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly "unpacked"="8", [64 x [32 x [3 x [3 x i16]]]]* "unpacked"="9", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="10", [64 x i16]* noalias nocapture align 512 "unpacked"="11.0", [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly "unpacked"="12", [64 x [64 x [3 x [3 x i16]]]]* "unpacked"="13", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="14", [64 x i16]* noalias nocapture align 512 "unpacked"="15.0", [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly "unpacked"="16", [64 x [256 x i16]]* "unpacked"="17", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="18", [64 x i16]* noalias nocapture align 512 "unpacked"="19.0", [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly "unpacked"="20", [10 x [64 x i16]]* align 512 "unpacked"="21", [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="22", [10 x i16]* noalias nocapture align 512 "unpacked"="23.0") unnamed_addr #1 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.221"([32 x [32 x [3 x i32]]]* %1, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0)
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.95"([10 x i32]* align 512 %3, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %2)
  call fastcc void @"onebyonecpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x [3 x i16]]]]* align 512 %5, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %4)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x i16]* align 512 %7, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %6)
  call fastcc void @"onebyonecpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.184"([64 x [32 x [3 x [3 x i16]]]]* %9, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %8)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.54"([64 x i16]* align 512 %11, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %10)
  call fastcc void @"onebyonecpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [64 x [3 x [3 x i16]]]]* %13, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %12)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.54"([64 x i16]* align 512 %15, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %14)
  call fastcc void @"onebyonecpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.136"([64 x [256 x i16]]* %17, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %16)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.54"([64 x i16]* align 512 %19, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %18)
  call fastcc void @"onebyonecpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x [64 x i16]]* align 512 %21, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %20)
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x i16]* align 512 %23, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %22)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [32 x [32 x [3 x i32]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %1 = icmp eq [32 x [32 x [3 x i32]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %dst, [32 x [32 x [3 x i32]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [32 x [32 x [3 x i32]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [32 x [3 x i32]]]* %src, null
  %1 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [32 x [3 x i32]]], [32 x [32 x [3 x i32]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [32 x [3 x i32]]* %3, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, [32 x [3 x i32]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x i32]]* %src, null
  %1 = icmp eq [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [3 x i32]], [32 x [3 x i32]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [3 x i32]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, [3 x i32]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x i32]* %src, null
  %1 = icmp eq [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x i32], [3 x i32]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i32, i32* %3, align 4
  store i32 %4, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* noalias "unpacked"="0" %dst, [10 x i32]* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* nonnull %dst, [10 x i32]* %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* "unpacked"="0" %dst, [10 x i32]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [10 x i32], [10 x i32]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x [3 x i16]]]]* align 512 %dst, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [3 x [3 x [3 x i16]]]]* %dst, null
  %1 = icmp eq [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x [3 x i16]]]]* nonnull %dst, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x [3 x i16]]]]* %dst, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %1 = icmp eq [32 x [3 x [3 x [3 x i16]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [3 x [3 x [3 x i16]]]], [32 x [3 x [3 x [3 x i16]]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x [3 x i16]]]* %3, [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x [3 x i16]]]* %dst, [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [3 x [3 x [3 x i16]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x [3 x [3 x i16]]], [3 x [3 x [3 x i16]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x i16]]* %3, [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %3, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x i16]* noalias nocapture align 512 "unpacked"="0.0" %dst, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x i16]* %dst, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x i16]* nocapture "unpacked"="0.0" %dst, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [32 x i16], [32 x i16]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [64 x [32 x [3 x [3 x i16]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %1 = icmp eq [64 x [32 x [3 x [3 x i16]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %dst, [64 x [32 x [3 x [3 x i16]]]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [64 x [32 x [3 x [3 x i16]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [32 x [3 x [3 x i16]]]]* %src, null
  %1 = icmp eq [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [64 x [32 x [3 x [3 x i16]]]], [64 x [32 x [3 x [3 x i16]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst.addr, [32 x [3 x [3 x i16]]]* %3, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, [32 x [3 x [3 x i16]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x [3 x i16]]]* %src, null
  %1 = icmp eq [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [3 x [3 x i16]]], [32 x [3 x [3 x i16]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.167"([3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [3 x [3 x i16]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x i16]* %dst, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [64 x i16]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [64 x i16], [64 x i16]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %4, i16* %3, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [64 x [3 x [3 x i16]]]]* %dst, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [64 x [3 x [3 x i16]]]]* %dst, null
  %1 = icmp eq [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [64 x [3 x [3 x i16]]]]* nonnull %dst, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [64 x [3 x [3 x i16]]]]* %dst, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %1 = icmp eq [64 x [64 x [3 x [3 x i16]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [64 x [64 x [3 x [3 x i16]]]], [64 x [64 x [3 x [3 x i16]]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [3 x [3 x i16]]]* %3, [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src.addr, i64 64)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [3 x [3 x i16]]]* %dst, [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [64 x [3 x [3 x i16]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [64 x [3 x [3 x i16]]], [64 x [3 x [3 x i16]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x i16]]* %3, [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, [64 x [256 x i16]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %1 = icmp eq [64 x [256 x i16]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %dst, [64 x [256 x i16]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, [64 x [256 x i16]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [256 x i16]]* %src, null
  %1 = icmp eq [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [64 x [256 x i16]], [64 x [256 x i16]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [256 x i16]* %3, i64 256)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, [256 x i16]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [256 x i16]* %src, null
  %1 = icmp eq [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [256 x i16], [256 x i16]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i16, i16* %3, align 2
  store i16 %4, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x [64 x i16]]* align 512 %dst, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x [64 x i16]]* %dst, null
  %1 = icmp eq [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x [64 x i16]]* nonnull %dst, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x [64 x i16]]* %dst, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [10 x [64 x i16]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [10 x [64 x i16]], [10 x [64 x i16]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x i16]* %3, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 64)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x i16]* noalias nocapture align 512 "unpacked"="0.0" %dst, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x i16]* %dst, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([10 x i16]* nocapture "unpacked"="0.0" %dst, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [10 x i16], [10 x i16]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* "unpacked"="0", [32 x [32 x [3 x i32]]]* readonly "unpacked"="1", [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* "unpacked"="2", [10 x i32]* noalias nocapture readonly align 512 "unpacked"="3.0", [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="4", [32 x [3 x [3 x [3 x i16]]]]* readonly align 512 "unpacked"="5", [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="6", [32 x i16]* noalias nocapture readonly align 512 "unpacked"="7.0", [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="8", [64 x [32 x [3 x [3 x i16]]]]* readonly "unpacked"="9", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="10", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="11.0", [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="12", [64 x [64 x [3 x [3 x i16]]]]* readonly "unpacked"="13", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="14", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="15.0", [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* "unpacked"="16", [64 x [256 x i16]]* readonly "unpacked"="17", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="18", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="19.0", [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* "unpacked"="20", [10 x [64 x i16]]* readonly align 512 "unpacked"="21", [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="22", [10 x i16]* noalias nocapture readonly align 512 "unpacked"="23.0") unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0, [32 x [32 x [3 x i32]]]* %1)
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %2, [10 x i32]* align 512 %3)
  call fastcc void @"onebyonecpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.206"([32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %4, [32 x [3 x [3 x [3 x i16]]]]* align 512 %5)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.82"([32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %6, [32 x i16]* align 512 %7)
  call fastcc void @"onebyonecpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %8, [64 x [32 x [3 x [3 x i16]]]]* %9)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %10, [64 x i16]* align 512 %11)
  call fastcc void @"onebyonecpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.158"([64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %12, [64 x [64 x [3 x [3 x i16]]]]* %13)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %14, [64 x i16]* align 512 %15)
  call fastcc void @"onebyonecpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %16, [64 x [256 x i16]]* %17)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %18, [64 x i16]* align 512 %19)
  call fastcc void @"onebyonecpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.122"([10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %20, [10 x [64 x i16]]* align 512 %21)
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.44"([10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %22, [10 x i16]* align 512 %23)
  ret void
}

declare i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.44"([10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias "unpacked"="0" %dst, [10 x i16]* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.47"([10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %dst, [10 x i16]* %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.47"([10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="0" %dst, [10 x i16]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [10 x i16], [10 x i16]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.54"([64 x i16]* noalias nocapture align 512 "unpacked"="0.0" %dst, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.57"([64 x i16]* %dst, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.57"([64 x i16]* nocapture "unpacked"="0.0" %dst, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [64 x i16], [64 x i16]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias "unpacked"="0" %dst, [64 x i16]* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.64"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %dst, [64 x i16]* %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.64"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="0" %dst, [64 x i16]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [64 x i16], [64 x i16]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.82"([32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias "unpacked"="0" %dst, [32 x i16]* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.85"([32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* nonnull %dst, [32 x i16]* %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.85"([32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="0" %dst, [32 x i16]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [32 x i16], [32 x i16]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %1, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.95"([10 x i32]* noalias nocapture align 512 "unpacked"="0.0" %dst, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* noalias readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.98"([10 x i32]* %dst, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* nonnull %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.98"([10 x i32]* nocapture "unpacked"="0.0" %dst, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [10 x i32], [10 x i32]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.122"([10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, [10 x [64 x i16]]* readonly align 512 %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %1 = icmp eq [10 x [64 x i16]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.125"([10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %dst, [10 x [64 x i16]]* nonnull %src, i64 10)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.125"([10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, [10 x [64 x i16]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [10 x [64 x i16]]* %src, null
  %1 = icmp eq [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [10 x [64 x i16]], [10 x [64 x i16]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.128"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [64 x i16]* %3, i64 64)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.128"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, [64 x i16]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x i16]* %src, null
  %1 = icmp eq [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [64 x i16], [64 x i16]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i16, i16* %3, align 2
  store i16 %4, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.136"([64 x [256 x i16]]* %dst, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [256 x i16]]* %dst, null
  %1 = icmp eq [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.139"([64 x [256 x i16]]* nonnull %dst, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.139"([64 x [256 x i16]]* %dst, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [64 x [256 x i16]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [64 x [256 x i16]], [64 x [256 x i16]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.142"([256 x i16]* %3, [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 256)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.142"([256 x i16]* %dst, [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [256 x i16]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [256 x i16], [256 x i16]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %4, i16* %3, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.158"([64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [64 x [64 x [3 x [3 x i16]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %1 = icmp eq [64 x [64 x [3 x [3 x i16]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.161"([64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %dst, [64 x [64 x [3 x [3 x i16]]]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.161"([64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [64 x [64 x [3 x [3 x i16]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [64 x [3 x [3 x i16]]]]* %src, null
  %1 = icmp eq [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [64 x [64 x [3 x [3 x i16]]]], [64 x [64 x [3 x [3 x i16]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.164"([64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst.addr, [64 x [3 x [3 x i16]]]* %3, i64 64)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.164"([64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, [64 x [3 x [3 x i16]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [3 x [3 x i16]]]* %src, null
  %1 = icmp eq [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [64 x [3 x [3 x i16]]], [64 x [3 x [3 x i16]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.167"([3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [3 x [3 x i16]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.167"([3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, [3 x [3 x i16]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x i16]]* %src, null
  %1 = icmp eq [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [3 x [3 x i16]], [3 x [3 x i16]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.170"([3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [3 x i16]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.170"([3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, [3 x i16]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x i16]* %src, null
  %1 = icmp eq [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x i16], [3 x i16]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i16, i16* %3, align 2
  store i16 %4, i16* %dst.addr.0.0.06, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x i16]]* %dst, [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [3 x [3 x i16]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x [3 x i16]], [3 x [3 x i16]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]], [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.180"([3 x i16]* %3, [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.180"([3 x i16]* %dst, [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [3 x i16]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [3 x i16], [3 x i16]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i16, i16* %src.addr.0.0.05, align 2
  store i16 %4, i16* %3, align 2
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.184"([64 x [32 x [3 x [3 x i16]]]]* %dst, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [64 x [32 x [3 x [3 x i16]]]]* %dst, null
  %1 = icmp eq [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.187"([64 x [32 x [3 x [3 x i16]]]]* nonnull %dst, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %src, i64 64)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.187"([64 x [32 x [3 x [3 x i16]]]]* %dst, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %1 = icmp eq [64 x [32 x [3 x [3 x i16]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [64 x [32 x [3 x [3 x i16]]]], [64 x [32 x [3 x [3 x i16]]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.190"([32 x [3 x [3 x i16]]]* %3, [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src.addr, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.190"([32 x [3 x [3 x i16]]]* %dst, [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [32 x [3 x [3 x i16]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [3 x [3 x i16]]], [32 x [3 x [3 x i16]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([3 x [3 x i16]]* %3, [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.206"([32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [32 x [3 x [3 x [3 x i16]]]]* readonly align 512 %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %1 = icmp eq [32 x [3 x [3 x [3 x i16]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.209"([32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %dst, [32 x [3 x [3 x [3 x i16]]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.209"([32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [32 x [3 x [3 x [3 x i16]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x [3 x [3 x i16]]]]* %src, null
  %1 = icmp eq [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]], [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [3 x [3 x [3 x i16]]]], [32 x [3 x [3 x [3 x i16]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.212"([3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst.addr, [3 x [3 x [3 x i16]]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.212"([3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, [3 x [3 x [3 x i16]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x [3 x i16]]]* %src, null
  %1 = icmp eq [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]], [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [3 x [3 x [3 x i16]]], [3 x [3 x [3 x i16]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.167"([3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [3 x [3 x i16]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.221"([32 x [32 x [3 x i32]]]* %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [32 x [3 x i32]]]* %dst, null
  %1 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.224"([32 x [32 x [3 x i32]]]* nonnull %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.224"([32 x [32 x [3 x i32]]]* %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [32 x [32 x [3 x i32]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [32 x [3 x i32]]], [32 x [32 x [3 x i32]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.227"([32 x [3 x i32]]* %3, [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.227"([32 x [3 x i32]]* %dst, [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [32 x [3 x i32]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [3 x i32]], [32 x [3 x i32]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.230"([3 x i32]* %3, [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.230"([3 x i32]* %dst, [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [3 x i32]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [3 x i32], [3 x i32]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %4, i32* %3, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

declare void @apatb_predict_hw([32 x [32 x [3 x i32]]]*, [10 x i32]*, [32 x [3 x [3 x [3 x i16]]]]*, [32 x i16]*, [64 x [32 x [3 x [3 x i16]]]]*, [64 x i16]*, [64 x [64 x [3 x [3 x i16]]]]*, [64 x i16]*, [64 x [256 x i16]]*, [64 x i16]*, [10 x [64 x i16]]*, [10 x i16]*)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* "unpacked"="0", [32 x [32 x [3 x i32]]]* readonly "unpacked"="1", [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* "unpacked"="2", [10 x i32]* noalias nocapture readonly align 512 "unpacked"="3.0", [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="4", [32 x [3 x [3 x [3 x i16]]]]* readonly align 512 "unpacked"="5", [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="6", [32 x i16]* noalias nocapture readonly align 512 "unpacked"="7.0", [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="8", [64 x [32 x [3 x [3 x i16]]]]* readonly "unpacked"="9", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="10", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="11.0", [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* "unpacked"="12", [64 x [64 x [3 x [3 x i16]]]]* readonly "unpacked"="13", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="14", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="15.0", [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* "unpacked"="16", [64 x [256 x i16]]* readonly "unpacked"="17", [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="18", [64 x i16]* noalias nocapture readonly align 512 "unpacked"="19.0", [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* "unpacked"="20", [10 x [64 x i16]]* readonly align 512 "unpacked"="21", [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* "unpacked"="22", [10 x i16]* noalias nocapture readonly align 512 "unpacked"="23.0") unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %2, [10 x i32]* align 512 %3)
  call fastcc void @"onebyonecpy_hls.p0a32a3a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.206"([32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %4, [32 x [3 x [3 x [3 x i16]]]]* align 512 %5)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.82"([32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %6, [32 x i16]* align 512 %7)
  call fastcc void @"onebyonecpy_hls.p0a64a32a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %8, [64 x [32 x [3 x [3 x i16]]]]* %9)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %10, [64 x i16]* align 512 %11)
  call fastcc void @"onebyonecpy_hls.p0a64a64a3a3struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.158"([64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %12, [64 x [64 x [3 x [3 x i16]]]]* %13)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %14, [64 x i16]* align 512 %15)
  call fastcc void @"onebyonecpy_hls.p0a64a256struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %16, [64 x [256 x i16]]* %17)
  call fastcc void @"onebyonecpy_hls.p0a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"([64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %18, [64 x i16]* align 512 %19)
  call fastcc void @"onebyonecpy_hls.p0a10a64struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.122"([10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %20, [10 x [64 x i16]]* align 512 %21)
  call fastcc void @"onebyonecpy_hls.p0a10struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>.44"([10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %22, [10 x i16]* align 512 %23)
  ret void
}

declare void @predict_hw_stub([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull readonly, %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"* noalias nocapture nonnull, [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull, [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull, [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* noalias nonnull, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull, [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias nonnull, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* noalias nonnull, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* noalias nonnull)

define void @predict_hw_stub_wrapper([32 x [32 x [3 x i32]]]*, [10 x i32]*, [32 x [3 x [3 x [3 x i16]]]]*, [32 x i16]*, [64 x [32 x [3 x [3 x i16]]]]*, [64 x i16]*, [64 x [64 x [3 x [3 x i16]]]]*, [64 x i16]*, [64 x [256 x i16]]*, [64 x i16]*, [10 x [64 x i16]]*, [10 x i16]*) #5 {
entry:
  %12 = call i8* @malloc(i64 12288)
  %13 = bitcast i8* %12 to [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %14 = call i8* @malloc(i64 40)
  %15 = bitcast i8* %14 to [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]*
  %16 = call i8* @malloc(i64 1728)
  %17 = bitcast i8* %16 to [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %18 = call i8* @malloc(i64 64)
  %19 = bitcast i8* %18 to [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %20 = call i8* @malloc(i64 36864)
  %21 = bitcast i8* %20 to [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %22 = call i8* @malloc(i64 128)
  %23 = bitcast i8* %22 to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %24 = call i8* @malloc(i64 73728)
  %25 = bitcast i8* %24 to [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]*
  %26 = call i8* @malloc(i64 128)
  %27 = bitcast i8* %26 to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %28 = call i8* @malloc(i64 32768)
  %29 = bitcast i8* %28 to [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]*
  %30 = call i8* @malloc(i64 128)
  %31 = bitcast i8* %30 to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %32 = call i8* @malloc(i64 1280)
  %33 = bitcast i8* %32 to [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]*
  %34 = call i8* @malloc(i64 20)
  %35 = bitcast i8* %34 to [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  call void @copy_out([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %13, [32 x [32 x [3 x i32]]]* %0, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %15, [10 x i32]* %1, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %17, [32 x [3 x [3 x [3 x i16]]]]* %2, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %19, [32 x i16]* %3, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %21, [64 x [32 x [3 x [3 x i16]]]]* %4, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %23, [64 x i16]* %5, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %25, [64 x [64 x [3 x [3 x i16]]]]* %6, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %27, [64 x i16]* %7, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %29, [64 x [256 x i16]]* %8, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %31, [64 x i16]* %9, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %33, [10 x [64 x i16]]* %10, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %35, [10 x i16]* %11)
  %36 = bitcast [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %13 to [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]*
  %37 = bitcast [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %15 to %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"*
  %38 = bitcast [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %17 to [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]*
  %39 = bitcast [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %19 to %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"*
  %40 = bitcast [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %21 to [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]*
  %41 = bitcast [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %23 to %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"*
  %42 = bitcast [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %25 to [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]*
  %43 = bitcast [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %27 to %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"*
  %44 = bitcast [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %29 to [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %45 = bitcast [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %31 to %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"*
  %46 = bitcast [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %33 to [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]*
  %47 = bitcast [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %35 to %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"*
  call void @predict_hw_stub([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %36, %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"* %37, [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %38, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %39, [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %40, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %41, [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]* %42, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %43, [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %44, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %45, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %46, %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"* %47)
  call void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %13, [32 x [32 x [3 x i32]]]* %0, [10 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %15, [10 x i32]* %1, [32 x [3 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %17, [32 x [3 x [3 x [3 x i16]]]]* %2, [32 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %19, [32 x i16]* %3, [64 x [32 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %21, [64 x [32 x [3 x [3 x i16]]]]* %4, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %23, [64 x i16]* %5, [64 x [64 x [3 x [3 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]]]* %25, [64 x [64 x [3 x [3 x i16]]]]* %6, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %27, [64 x i16]* %7, [64 x [256 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %29, [64 x [256 x i16]]* %8, [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %31, [64 x i16]* %9, [10 x [64 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]]* %33, [10 x [64 x i16]]* %10, [10 x %"struct.ap_fixed<16, 2, AP_TRN, AP_WRAP, 0>"]* %35, [10 x i16]* %11)
  call void @free(i8* %12)
  call void @free(i8* %14)
  call void @free(i8* %16)
  call void @free(i8* %18)
  call void @free(i8* %20)
  call void @free(i8* %22)
  call void @free(i8* %24)
  call void @free(i8* %26)
  call void @free(i8* %28)
  call void @free(i8* %30)
  call void @free(i8* %32)
  call void @free(i8* %34)
  ret void
}

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}
!has_MT_tasks = !{}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
