#ifndef __CONVOLUTION_H__
#define __CONVOLUTION_H__

#include <hls_stream.h>
#include <hls_task.h>

#include "layer.hpp"


template <int height, int width, int indepth, int outdepth, typename data_t,
          typename coef_t>
void convolution2d_ref(const data_t input_layer[height][width][indepth],
                       data_t output_layer[height - 2][width - 2][outdepth],
                       const coef_t weights[outdepth][indepth][3][3],
                       const coef_t bias[outdepth]) {
#pragma HLS INLINE off

// Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      for (int k = 0; k < outdepth; k++) {
        data_t convolution_value = 0.f;
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {
#pragma HLS LOOP_FLATTEN off
#pragma HLS PIPELINE off
#pragma HLS UNROLL off
              data_t input = input_layer[i + ii][j + jj][l];
              coef_t coef = weights[k][l][ii][jj];
              convolution_value += input * coef;
            }
          }
        }
        // Adding the bias
        convolution_value = convolution_value + bias[k];

        // Save the result of the output layer
        output_layer[i][j][k] = activation_relu(convolution_value);
      }
    }
  }
}

template <int height, int width, int indepth, int outdepth, typename data_t,
          typename coef_t>
void convolution2d_optim(const data_t input_layer[height][width][indepth],
                         data_t output_layer[height - 2][width - 2][outdepth],
                         const coef_t weights[outdepth][indepth][3][3],
                         const coef_t bias[outdepth]) {
#pragma HLS INLINE
  // TODO
  
/*data_t local_input_layer[height][width][indepth];
//#pragma HLS BIND_STORAGE variable=local_input_layer type=ram_2p impl=lutram
data_t local_weights[outdepth][indepth][3][3];
coef_t local_bias[outdepth];

for(int i = 0; i<height; i++){
  for(int j = 0; j<width; j++){
    for(int k = 0; k<indepth; k++){
      local_input_layer[i][j][k]=input_layer[i][j][k];
    }
  }
}

for(int i = 0; i<outdepth; i++){
  for(int j = 0; j<indepth; j++){
    for(int k = 0; k<3; k++){
      for(int l = 0; l<3; l++){
        local_weights[i][j][k][l]=weights[i][j][k][l];
      }
    }
  }
}

for(int i = 0; i<outdepth; i++){
  local_bias[i]=bias[i];
}*/
if(indepth%2==0){
  // Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      for (int k = 0; k < outdepth; k++) {
        data_t convolution_value = 0.f;
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {        
#pragma HLS LOOP_FLATTEN
#pragma HLS PIPELINE II=1
#pragma HLS UNROLL factor=2
              data_t input = input_layer[i + ii][j + jj][l];
              coef_t coef = weights[k][l][ii][jj];
              convolution_value += input * coef;
            }
          }
        }
        // Adding the bias
        convolution_value = convolution_value + bias[k];

        // Save the result of the output layer
        output_layer[i][j][k] = activation_relu(convolution_value);
      }
    }
  }
}else{
  // Iterate over the lines
loop_output_line_1:
  for (int i = 0; i < height - 2; i++) {
  // Iterate over the columns
  loop_output_column_1:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth_1:
      for (int k = 0; k < outdepth; k++) {
        data_t convolution_value = 0.f;
      // Doing the actual convolution
      loop_kernel_line_1:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column_1:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth_1:
            for (int l = 0; l < indepth; l++) {        
#pragma HLS LOOP_FLATTEN
#pragma HLS PIPELINE II=1
              data_t input = input_layer[i + ii][j + jj][l];
              coef_t coef = weights[k][l][ii][jj];
              convolution_value += input * coef;
            }
          }
        }
        // Adding the bias
        convolution_value = convolution_value + bias[k];

        // Save the result of the output layer
        output_layer[i][j][k] = activation_relu(convolution_value);
      }
    }
  }
}
}


template <int height, int width, int indepth, int outdepth, typename data_t,
          typename coef_t>
void convolution2d_stream(hls::stream<data_t> &input_layer,
                          hls::stream<data_t> &output_layer,
                          const coef_t weights[outdepth][indepth][3][3],
                          const coef_t bias[outdepth]) {
#pragma HLS INLINE off

/*
coef_t local_weights[outdepth][indepth][3][3];
for(int i = 0; i < outdepth; i++){
  for(int j = 0; j < indepth; j++){
    for(int k = 0; k < 3; k++){
      for(int l = 0; l < 3; l++){
        local_weights[i][j][k][l]=weights[i][j][k][l];
      }
    }
  }
}

int F = 8;

data_t cache[3][width][indepth];
#pragma HLS BIND_STORAGE variable=cache type=ram_t2p impl=bram

for(int i=0; i<2; i++){
  for(int j=0; j<width; j++){
    for(int l=0; l<indepth; l++){
#pragma HLS PIPELINE II=1
      cache[i][j][l]=input_layer.read();
    }
  }
}
  // TODO
  // Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
    for(int j = 0; j < width; j++){
      for(int l = 0; l < indepth; l++){
#pragma HLS PIPELINE II=1
        cache[(i+2)%3][j][l]=input_layer.read();
      }
    }
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      //for (int k = 0; k < outdepth; k++) {
      for (int k = 0; k < outdepth; k+=F) {
        data_t convolution_value[8];
        for(int kk = 0; kk < F; kk++){
#pragma HLS PIPELINE II=1
          convolution_value[kk] = bias[k+kk];
        }
        //data_t convolution_value = 0.f;
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {        
#pragma HLS LOOP_FLATTEN
#pragma HLS PIPELINE II=1
              data_t input = cache[(i + ii)%3][j + jj][l]; //input_layer[i + ii][j + jj][l];
              //coef_t coef = weights[k][l][ii][jj];

              for(int kk = 0; kk < F; kk++){
#pragma HLS UNROLL
                convolution_value[kk] += input * local_weights[k+kk][l][ii][jj];
              }
            }
          }
        }
        // Adding the bias
        //convolution_value = convolution_value + bias[k];

        // Save the result of the output layer
        //output_layer[i][j][k] = activation_relu(convolution_value);
        for(int kk = 0; kk < F; kk++){
#pragma HLS PIPELINE II=1
          output_layer.write(activation_relu(convolution_value[kk]));
        }
      }
    }
  }
*/

data_t cache[3][width][indepth];
#pragma HLS BIND_STORAGE variable=cache type=ram_t2p impl=bram

for(int i=0; i<2; i++){
  for(int j=0; j<width; j++){
    for(int l=0; l<indepth; l++){
#pragma HLS PIPELINE II=1
      cache[i][j][l]=input_layer.read();
    }
  }
}
  // TODO
  // Iterate over the lines
loop_output_line:
  for (int i = 0; i < height - 2; i++) {
    for(int j = 0; j < width; j++){
      for(int l = 0; l < indepth; l++){
#pragma HLS PIPELINE II=1
        cache[(i+2)%3][j][l]=input_layer.read();
      }
    }
  // Iterate over the columns
  loop_output_column:
    for (int j = 0; j < width - 2; j++) {
    // Iterate over the output layer depth
    loop_output_depth:
      //for (int k = 0; k < outdepth; k++) {
      for (int k = 0; k < outdepth; k++) {
        data_t convolution_value = 0.f;
      // Doing the actual convolution
      loop_kernel_line:
        for (int ii = 0; ii < 3; ii++) {
        loop_kernel_column:
          for (int jj = 0; jj < 3; jj++) {
          // Iterate over the input layer depth
          loop_input_depth:
            for (int l = 0; l < indepth; l++) {        
#pragma HLS LOOP_FLATTEN
#pragma HLS PIPELINE II=1
#pragma HLS UNROLL factor=2
              data_t input = cache[(i + ii)%3][j + jj][l]; //input_layer[i + ii][j + jj][l];
              //coef_t coef = weights[k][l][ii][jj];

              convolution_value += input * weights[k][l][ii][jj];
              
            }
          }
        }
        // Adding the bias
        convolution_value = convolution_value + bias[k];

        // Save the result of the output layer
        //output_layer[i][j][k] = activation_relu(convolution_value);
        output_layer.write(activation_relu(convolution_value));
        
      }
    }
  }
  
}

#endif //__CONVOLUTION_H__
