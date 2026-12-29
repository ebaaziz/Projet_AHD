#ifndef __DENSE_H__
#define __DENSE_H__

#include <hls_stream.h>

template <int indepth, int outdepth, typename data_t, typename coef_t>
void dense(const data_t input_layer[indepth], data_t output_layer[outdepth],
           const coef_t kernels[outdepth][indepth],
           const coef_t bias[outdepth]) {
#pragma HLS INLINE off

  float buffer[outdepth] = {0};

  // iterate over input
  for (int l = 0; l < indepth; l++) {
    float input = input_layer[l];
    // compute product for each output, accumulating in buffer
    for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE
      float coef = kernels[k][l];
      buffer[k] += input * coef;
    }
  }

  // add bias and activation before outputing results from buffer
  for (int k = 0; k < outdepth; k++) {
    buffer[k] = buffer[k] + ((float)bias[k]);
    output_layer[k] = activation_relu(buffer[k]);
  }
}

template <int indepth, int outdepth, typename data_t, typename coef_t>
void dense_normal(const data_t input_layer[indepth],
                  data_t output_layer[outdepth],
                  const coef_t kernels[outdepth][indepth],
                  const coef_t bias[outdepth]) {
#pragma HLS INLINE off

  float buffer[outdepth] = {0};

  // iterate over input
  for (int l = 0; l < indepth; l++) {
    float input = input_layer[l];
    // compute product for each output, accumulating in buffer
    for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE
      float coef = kernels[k][l];
      buffer[k] += input * coef;
    }
  }

  // add bias and sum for normalization
  float sum = 0;
  for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE off
    buffer[k] = buffer[k] + ((float)bias[k]);
    sum += buffer[k];
  }

  // output normalized result after activation
  for (int k = 0; k < outdepth; k++) {
    output_layer[k] = activation_exp(buffer[k] / sum);
  }
}

template <int indepth, int outdepth, typename data_t, typename coef_t>
void dense_stream(hls::stream<data_t> &input_layer,
                  hls::stream<data_t> &output_layer,
                  const coef_t kernels[outdepth][indepth],
                  const coef_t bias[outdepth]) {
#pragma HLS INLINE off

  float buffer[outdepth] = {0};

  // iterate over input
  for (int l = 0; l < indepth; l++) {
    data_t input_fixed;
    input_fixed = input_layer.read();
    float input = input_fixed;
    // compute product for each output, accumulating in buffer
    for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE
      float coef = kernels[k][l];
      buffer[k] += input * coef;
    }
  }

  // add bias and activation before outputing results from buffer
  for (int k = 0; k < outdepth; k++) {
    buffer[k] = buffer[k] + ((float)bias[k]);
    output_layer.write((data_t)activation_relu(buffer[k]));
  }
}

template <int indepth, int outdepth, typename data_t, typename coef_t>
void dense_normal_stream(hls::stream<data_t> &input_layer,
                         hls::stream<data_t> &output_layer,
                         const coef_t kernels[outdepth][indepth],
                         const coef_t bias[outdepth]) {
#pragma HLS INLINE off

  float buffer[outdepth] = {0};

  // iterate over input
  for (int l = 0; l < indepth; l++) {
    data_t input_fixed;
    input_fixed = input_layer.read();
    float input = input_fixed;
    // compute product for each output, accumulating in buffer
    for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE
      float coef = kernels[k][l];
      buffer[k] += input * coef;
    }
  }

  // add bias and sum for normalization
  float sum = 0;
  for (int k = 0; k < outdepth; k++) {
#pragma HLS PIPELINE off
    buffer[k] = buffer[k] + ((float)bias[k]);
    sum += buffer[k];
  }

  // output normalized result after activation
  for (int k = 0; k < outdepth; k++) {
    output_layer.write((data_t)activation_exp(buffer[k] / sum));
  }
}

#endif //__DENSE_H__
