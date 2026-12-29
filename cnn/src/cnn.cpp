#include "cnn.hpp"

void predict(
    const image_t image[32][32][3], image_t result[10],
    weight_t layer_conv1_weights[32][3][3][3], weight_t layer_conv1_biases[32],
    weight_t layer_conv2_weights[64][32][3][3], weight_t layer_conv2_biases[64],
    weight_t layer_conv3_weights[64][64][3][3], weight_t layer_conv3_biases[64],
    weight_t layer_dense1_weights[64][256], weight_t layer_dense1_biases[64],
    weight_t layer_dense2_weights[10][64], weight_t layer_dense2_biases[10]) {
#pragma HLS DATAFLOW

  predict_stream(image, result, layer_conv1_weights, layer_conv1_biases,
          layer_conv2_weights, layer_conv2_biases, layer_conv3_weights,
          layer_conv3_biases, layer_dense1_weights, layer_dense1_biases,
          layer_dense2_weights, layer_dense2_biases);
}
