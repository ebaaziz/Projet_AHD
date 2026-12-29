#ifndef __LAYER_H__
#define __LAYER_H__

#include <hls_math.h>
#include <hls_stream.h>

template <class data_t> inline data_t activation_relu(data_t x) {
	const data_t zero = 0;
	return (x > zero) ? x : zero;
}

template <class data_t> inline data_t activation_exp(data_t x) {
	return hls::exp(x);
}

template<int height, int width, int depth, typename data_t> void flatten(
		const data_t inputLayer[height][width][depth],
		data_t outputLayer[height * width * depth]) {
#pragma HLS INLINE off

	for (int i = 0; i < height; i++) {
		for (int j = 0; j < width; j++) {
			for (int k = 0; k < depth; k++) {
#pragma HLS PIPELINE
				outputLayer[i * width * depth + j * depth + k] = inputLayer[i][j][k];
			}
		}
	}
}

template<int height, int width, int depth, typename data_t> void array_to_stream(
		const data_t input_layer[height][width][depth],
		hls::stream<data_t> &output_layer) {
#pragma HLS INLINE off

	for (int i = 0; i < height; i++) {
		for (int j = 0; j < width; j++) {
			for (int k = 0; k < depth; k++) {
#pragma HLS PIPELINE
				output_layer.write(input_layer[i][j][k]);
			}
		}
	}
}

template<int width, typename data_t> void array_to_stream(
		const data_t input_layer[width],
		hls::stream<data_t> &output_layer) {
#pragma HLS INLINE off

	for (int i = 0; i < width; i++) {
#pragma HLS PIPELINE
		output_layer.write(input_layer[i]);
	}
}

template<int height, int width, int depth, typename data_t> void stream_to_array(
		hls::stream<data_t> &input_layer,
		data_t output_layer[height][width][depth]) {
#pragma HLS INLINE off

	for (int i = 0; i < height; i++) {
		for (int j = 0; j < width; j++) {
			for (int k = 0; k < depth; k++) {
#pragma HLS PIPELINE
				input_layer.read(output_layer[i][j][k]);
			}
		}
	}
}

template<int width, typename data_t> void stream_to_array(
		hls::stream<data_t> &input_layer,
		data_t output_layer[width]) {
#pragma HLS INLINE off

	for (int i = 0; i < width; i++) {
#pragma HLS PIPELINE
		input_layer.read(output_layer[i]);
	}
}

#endif //__LAYER_H__
