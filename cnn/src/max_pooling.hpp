#ifndef __MAX_POOLING_H__
#define __MAX_POOLING_H__

#include <hls_stream.h>

template<int height, int width, int depth, int pool_size, typename data_t> void max_pool_ref(
		const data_t input_layer[height][width][depth],
		data_t output_layer[height / pool_size][width / pool_size][depth]) {
#pragma HLS INLINE off

	// iterate over output lines
	for (int j = 0; j < height / pool_size; j++) {
		// iterate over output columns
		for (int i = 0; i < width / pool_size; i++) {
			// iterate over depth
			for (int k = 0; k < depth; k++) {
				// We suppose the minimum is zero after a ReLU
				data_t max = 0;
				// for each output, compute the maximum
				for (int jj = 0; jj < pool_size; jj++) {
					for (int ii = 0; ii < pool_size; ii++) {
						data_t val = input_layer[j * pool_size + jj][i * pool_size + ii][k];
						max = max > val ? max : val;
					}
				}
				output_layer[j][i][k] = max;
			}
		}
	}
}

template<int height, int width, int depth, int pool_size, typename data_t> void max_pool_optim(
		const data_t input_layer[height][width][depth],
		data_t output_layer[height / pool_size][width / pool_size][depth]) {
#pragma HLS INLINE off

	data_t buffer[(width - 1) / pool_size + 1][depth];

	// iterate over input lines
	for (int j = 0; j < height; j++) {
		// iterate over input column
		for (int i = 0; i < width; i++) {
			// iterate over depth
			for (int k = 0; k < depth; k++) {
#pragma HLS PIPELINE
				data_t max;
				data_t val = input_layer[j][i][k];

				// read max from previous iteration or start with a new max
				if ((j % pool_size == 0) && (i % pool_size == 0)) {
					max = val;
				} else {
					max = buffer[i / pool_size][k];
					max = max < val ? val : max;
				}

				// output max at end of pool or write partial result in buffer
				if (((j % pool_size) == (pool_size - 1)) && ((i % pool_size) == (pool_size - 1))) {
					output_layer[j / pool_size][i / pool_size][k] = max;
				} else {
					buffer[i / pool_size][k] = max;
				}
			}
		}
	}
}

template<int height, int width, int depth, int pool_size, typename data_t> void max_pool_stream(
		hls::stream<data_t> &input_layer,
		hls::stream<data_t> &output_layer) {
#pragma HLS INLINE off

	data_t buffer[(width - 1) / pool_size + 1][depth];

	// iterate over input lines
	for (int j = 0; j < height; j++) {
		// iterate over input column
		for (int i = 0; i < width; i++) {
			// iterate over depth
			for (int k = 0; k < depth; k++) {
#pragma HLS PIPELINE
				data_t max;
				data_t val = input_layer.read();

				// read max from previous iteration or start with a new max
				if ((j % pool_size == 0) && (i % pool_size == 0)) {
					max = val;
				} else {
					max = buffer[i / pool_size][k];
					max = max < val ? val : max;
				}

				// output max at end of pool or write partial result in buffer
				if (((j % pool_size) == (pool_size - 1)) && ((i % pool_size) == (pool_size - 1))) {
					output_layer.write(max);
				} else {
					buffer[i / pool_size][k] = max;
				}
			}
		}
	}
}

#endif //__MAX_POOLING_H__
