#ifndef __CNN_H__
#define __CNN_H__

#include <ap_fixed.h>
#include <hls_task.h>

#include "convolution.hpp"
#include "dense.hpp"
#include "layer.hpp"
#include "max_pooling.hpp"

//typedef float image_t; 
//typedef float weight_t;
typedef ap_fixed<32, 16> image_t;
typedef ap_fixed<16, 2> weight_t;

void predict(
    const image_t image[32][32][3], image_t result[10],
    weight_t layer_conv1_weights[32][3][3][3], weight_t layer_conv1_biases[32],
    weight_t layer_conv2_weights[64][32][3][3], weight_t layer_conv2_biases[64],
    weight_t layer_conv3_weights[64][64][3][3], weight_t layer_conv3_biases[64],
    weight_t layer_dense1_weights[64][256], weight_t layer_dense1_biases[64],
    weight_t layer_dense2_weights[10][64], weight_t layer_dense2_biases[10]);

template <typename data_t, typename coef_t>
void predict_ref(
    const data_t image[32][32][3], data_t result[10],
    coef_t layer_conv1_weights[32][3][3][3], coef_t layer_conv1_biases[32],
    coef_t layer_conv2_weights[64][32][3][3], coef_t layer_conv2_biases[64],
    coef_t layer_conv3_weights[64][64][3][3], coef_t layer_conv3_biases[64],
    coef_t layer_dense1_weights[64][256], coef_t layer_dense1_biases[64],
    coef_t layer_dense2_weights[10][64], coef_t layer_dense2_biases[10]) {

  data_t conv1[30][30][32];
  data_t max1[15][15][32];
  data_t conv2[13][13][64];
  data_t max2[6][6][64];
  data_t conv3[4][4][64];
  data_t max3[2][2][64];
  data_t flat[256];
  data_t dense1[64];

  convolution2d_ref<32, 32, 3, 32, data_t, coef_t>(
      image, conv1, layer_conv1_weights, layer_conv1_biases);
  max_pool_ref<30, 30, 32, 2>(conv1, max1);

  convolution2d_ref<15, 15, 32, 64>(max1, conv2, layer_conv2_weights,
                                    layer_conv2_biases);
  max_pool_ref<13, 13, 64, 2>(conv2, max2);

  convolution2d_ref<6, 6, 64, 64>(max2, conv3, layer_conv3_weights,
                                  layer_conv3_biases);
  max_pool_ref<4, 4, 64, 2>(conv3, max3);

  flatten<2, 2, 64>(max3, flat);
  dense<256, 64>(flat, dense1, layer_dense1_weights, layer_dense1_biases);
  dense_normal<64, 10>(dense1, result, layer_dense2_weights,
                       layer_dense2_biases);
}

template <typename data_t, typename coef_t>
void predict_optim(
    const data_t image[32][32][3], data_t result[10],
    coef_t layer_conv1_weights[32][3][3][3], coef_t layer_conv1_biases[32],
    coef_t layer_conv2_weights[64][32][3][3], coef_t layer_conv2_biases[64],
    coef_t layer_conv3_weights[64][64][3][3], coef_t layer_conv3_biases[64],
    coef_t layer_dense1_weights[64][256], coef_t layer_dense1_biases[64],
    coef_t layer_dense2_weights[10][64], coef_t layer_dense2_biases[10]) {
#pragma HLS DATAFLOW

  data_t conv1[30][30][32];
  data_t max1[15][15][32];
  data_t conv2[13][13][64];
  data_t max2[6][6][64];
  data_t conv3[4][4][64];
  data_t max3[2][2][64];
  data_t flat[256];
  data_t dense1[64];

  convolution2d_optim<32, 32, 3, 32, data_t, coef_t>(
      image, conv1, layer_conv1_weights, layer_conv1_biases);
  max_pool_optim<30, 30, 32, 2>(conv1, max1);

  convolution2d_optim<15, 15, 32, 64>(max1, conv2, layer_conv2_weights,
                                      layer_conv2_biases);
  max_pool_optim<13, 13, 64, 2>(conv2, max2);

  convolution2d_optim<6, 6, 64, 64>(max2, conv3, layer_conv3_weights,
                                    layer_conv3_biases);
  max_pool_optim<4, 4, 64, 2>(conv3, max3);

  flatten<2, 2, 64>(max3, flat);
  dense<256, 64>(flat, dense1, layer_dense1_weights, layer_dense1_biases);
  dense_normal<64, 10>(dense1, result, layer_dense2_weights,
                       layer_dense2_biases);
}

template <typename data_t, typename coef_t>
void predict_stream(
    const data_t image[32][32][3], data_t result[10],
    coef_t layer_conv1_weights[32][3][3][3], coef_t layer_conv1_biases[32],
    coef_t layer_conv2_weights[64][32][3][3], coef_t layer_conv2_biases[64],
    coef_t layer_conv3_weights[64][64][3][3], coef_t layer_conv3_biases[64],
    coef_t layer_dense1_weights[64][256], coef_t layer_dense1_biases[64],
    coef_t layer_dense2_weights[10][64], coef_t layer_dense2_biases[10]) {
#pragma HLS DATAFLOW
#pragma HLS STABLE variable = layer_conv1_weights
#pragma HLS STABLE variable = layer_conv1_biases
#pragma HLS STABLE variable = layer_conv2_weights
#pragma HLS STABLE variable = layer_conv2_biases
#pragma HLS STABLE variable = layer_conv3_weights
#pragma HLS STABLE variable = layer_conv3_biases
#pragma HLS STABLE variable = layer_dense1_weights
#pragma HLS STABLE variable = layer_dense1_biases
#pragma HLS STABLE variable = layer_dense2_weights
#pragma HLS STABLE variable = layer_dense2_biases

  /*HLS_TASK_STREAM<data_t> conv1[30][30][32];
  HLS_TASK_STREAM<data_t> max1[15][15][32];
  HLS_TASK_STREAM<data_t> conv2[13][13][64];
  HLS_TASK_STREAM<data_t> max2[6][6][64];
  HLS_TASK_STREAM<data_t> conv3[4][4][64];
  HLS_TASK_STREAM<data_t> max3[2][2][64];*/

  HLS_TASK_STREAM<data_t> image_stream("image_stream");
  HLS_TASK_STREAM<data_t> conv1_stream("conv1_stream");
  HLS_TASK_STREAM<data_t> max1_stream("max1_stream");
  HLS_TASK_STREAM<data_t> conv2_stream("conv2_stream");
  HLS_TASK_STREAM<data_t> max2_stream("max2_stream");
  HLS_TASK_STREAM<data_t> conv3_stream("conv3_stream");
  HLS_TASK_STREAM<data_t> max3_stream("max3_stream");
  HLS_TASK_STREAM<data_t> dense1_stream("dense1_stream");
  HLS_TASK_STREAM<data_t> result_stream("result_stream");

  array_to_stream<32, 32, 3, data_t>(image, image_stream);

  HLS_TASK conv1(convolution2d_stream<32, 32, 3, 32, data_t, coef_t>,
      image_stream, conv1_stream, layer_conv1_weights, layer_conv1_biases);
  HLS_TASK max1(max_pool_stream<30, 30, 32, 2, data_t>, conv1_stream, max1_stream);

  HLS_TASK conv2(convolution2d_stream<15, 15, 32, 64, data_t, coef_t>,
      max1_stream, conv2_stream, layer_conv2_weights, layer_conv2_biases);
  HLS_TASK max2(max_pool_stream<13, 13, 64, 2, data_t>, conv2_stream, max2_stream);

  HLS_TASK conv3(convolution2d_stream<6, 6, 64, 64, data_t, coef_t>,
      max2_stream, conv3_stream, layer_conv3_weights, layer_conv3_biases);
  HLS_TASK max3(max_pool_stream<4, 4, 64, 2, data_t>,conv3_stream, max3_stream);

  //array_to_stream<2, 2, 64, data_t>(max3_stream, max3_stream);

  HLS_TASK dense1(dense_stream<256, 64, data_t, coef_t>, max3_stream,
                  dense1_stream, layer_dense1_weights, layer_dense1_biases);
  HLS_TASK dense2(dense_normal_stream<64, 10, data_t, coef_t>, dense1_stream,
                  result_stream, layer_dense2_weights, layer_dense2_biases);

  stream_to_array<10, data_t>(result_stream, result);
}

#endif //__CNN_H__
