#include <stdio.h>
#include <stdlib.h>

#include "cnn.hpp"

static const int IMAGE_SIZE = 32 * 32 * 3;
static const int WEIGHTS_SIZE = 32*3*3*3 + 64*32*3*3 + 64*64*3*3 + 64*256 + 10*64;
static const int BIASES_SIZE = 32 + 64 + 64 + 64 + 10;

const char* cifar10_labels[] = { "airplane", "automobile", "bird", "cat",
		"deer", "dog", "frog", "horse", "ship", "truck" };

void cifar10_file_reader(const char* file_name, unsigned char** labels, unsigned char** images) {
	FILE * fp = fopen(file_name, "rb");
	if (fp == NULL) {
		fprintf(stderr, "couldn't open file %s\n", file_name);
		exit(-1);
	}

	*labels = (unsigned char*) malloc(10000);
	*images = (unsigned char*) malloc(10000 * IMAGE_SIZE);
	if (*labels == NULL or *images == NULL) {
		fprintf(stderr, "couldn't initialize image arrays\n");
		exit(-1);
	}

	for (int l = 0; l < 10000; l++) {
		(*labels)[l] = fgetc(fp);
		fread(&(*images)[l * IMAGE_SIZE], IMAGE_SIZE, sizeof(unsigned char), fp);
	}
	fclose(fp);
}

void weights_file_reader(const char* file_name, float** weights, int nb_weights) {
	FILE * fp = fopen(file_name, "rb");
	if (fp == NULL) {
		fprintf(stderr, "couldn't open file\n");
		exit(-1);
	}

	*weights = (float*) malloc(nb_weights * sizeof(float));
	if (*weights == NULL) {
		fprintf(stderr, "couldn't initialize weights array\n");
		exit(-1);
	}

	fread(*weights, nb_weights, sizeof(float), fp);
	fclose(fp);
}

template<class output_t> void cifar10_image_reader(const unsigned char* images, int index, output_t image[32][32][3]) {
	for (int k = 0; k < 3; k++) {
		for (int i = 0; i < 32; i++) {
			for (int j = 0; j < 32; j++) {
				image[i][j][k] = (output_t) images[index * 32 * 32 * 3 + k * 32 * 32 + i * 32 + j];
			}
		}
	}
}

template<class data_t> int prediction(data_t result[10]) {
	int pred = 0;
	for (int i = 1; i < 10; i++) {
		if (result[i] > result[pred]) {
			pred = i;
		}
	}
	return pred;
}

template <int outdepth, int indepth, int kernel_size, typename coef_t>
void init_weights(
    coef_t layer_weights[outdepth][indepth][kernel_size][kernel_size],
    float *weights) {
  for (int i = 0; i < outdepth; i++) {
    for (int j = 0; j < indepth; j++) {
      for (int k = 0; k < kernel_size; k++) {
        for (int l = 0; l < kernel_size; l++) {
          float val =
              weights[l + k * kernel_size + j * kernel_size * kernel_size +
                      i * indepth * kernel_size * kernel_size];
          layer_weights[i][j][k][l] = val;
        }
      }
    }
  }
}

template <int outdepth, int indepth, typename coef_t>
void init_weights(coef_t layer_weights[outdepth][indepth], float *weights) {
  for (int i = 0; i < outdepth; i++) {
    for (int j = 0; j < indepth; j++) {
      float val = weights[j + i * indepth];
      layer_weights[i][j] = val;
    }
  }
}

template <int outdepth, typename coef_t>
void init_weights(coef_t layer_weights[outdepth], float *weights) {
  for (int i = 0; i < outdepth; i++) {
    float val = weights[i];
    layer_weights[i] = val;
  }
}

int main() {
	// Load benchmark images
	unsigned char* labels;
	unsigned char* images;
	cifar10_file_reader("../../../../cifar-10-batches-bin/test_batch.bin", &labels, &images);

	// Load weights
	float* weights;
	float* biases;
	weights_file_reader("../../../../weights.bin", &weights, WEIGHTS_SIZE);
	weights_file_reader("../../../../biases.bin", &biases, BIASES_SIZE);

    float conv1_weights_ref[32][3][3][3];
    weight_t conv1_weights[32][3][3][3];
	init_weights<32, 3, 3>(conv1_weights_ref, weights);
	init_weights<32, 3, 3>(conv1_weights, weights);

    float conv1_biases_ref[32];
    weight_t conv1_biases[32];
	init_weights<32>(conv1_biases_ref, biases);
	init_weights<32>(conv1_biases, biases);

    float conv2_weights_ref[64][32][3][3];
    weight_t conv2_weights[64][32][3][3];
	init_weights<64, 32, 3>(conv2_weights_ref, &weights[32*3*3*3]);
	init_weights<64, 32, 3>(conv2_weights, &weights[32*3*3*3]);

    float conv2_biases_ref[64];
    weight_t conv2_biases[64];
	init_weights<64>(conv2_biases_ref, &biases[32]);
	init_weights<64>(conv2_biases, &biases[32]);

    float conv3_weights_ref[64][64][3][3];
    weight_t conv3_weights[64][64][3][3];
	init_weights<64, 64, 3>(conv3_weights_ref, &weights[32*3*3*3 + 64*32*3*3]);
	init_weights<64, 64, 3>(conv3_weights, &weights[32*3*3*3 + 64*32*3*3]);

    float conv3_biases_ref[64];
    weight_t conv3_biases[64];
	init_weights<64>(conv3_biases_ref, &biases[32 + 64]);
	init_weights<64>(conv3_biases, &biases[32 + 64]);

    float dense1_weights_ref[64][256];
    weight_t dense1_weights[64][256];
	init_weights<64, 256>(dense1_weights_ref, &weights[32*3*3*3 + 64*32*3*3 + 64*64*3*3]);
	init_weights<64, 256>(dense1_weights, &weights[32*3*3*3 + 64*32*3*3 + 64*64*3*3]);

    float dense1_biases_ref[64];
    weight_t dense1_biases[64];
	init_weights<64>(dense1_biases_ref, &biases[32 + 64 + 64]);
	init_weights<64>(dense1_biases, &biases[32 + 64 + 64]);

    float dense2_weights_ref[10][64];
    weight_t dense2_weights[10][64];
	init_weights<10, 64>(dense2_weights_ref, &weights[32*3*3*3 + 64*32*3*3 + 64*64*3*3 + 64*256]);
	init_weights<10, 64>(dense2_weights, &weights[32*3*3*3 + 64*32*3*3 + 64*64*3*3 + 64*256]);

    float dense2_biases_ref[10];
    weight_t dense2_biases[10];
	init_weights<10>(dense2_biases_ref, &biases[32 + 64 + 64 + 64]);
	init_weights<10>(dense2_biases, &biases[32 + 64 + 64 + 64]);

	int success = 0;
	for (int i = 0; i < 10; i++) {
		// Read image
		float image_ref[32][32][3];
		image_t image[32][32][3];
		float result_ref[10];
		image_t result[10];
		cifar10_image_reader(images, i, image_ref);
		cifar10_image_reader(images, i, image);

		// Run inference using CNN
        predict_ref(image_ref, result_ref, conv1_weights_ref, conv1_biases_ref,
          conv2_weights_ref, conv2_biases_ref, conv3_weights_ref,
          conv3_biases_ref, dense1_weights_ref, dense1_biases_ref,
          dense2_weights_ref, dense2_biases_ref);
        predict(image, result, conv1_weights, conv1_biases,
          conv2_weights, conv2_biases, conv3_weights,
          conv3_biases, dense1_weights, dense1_biases,
          dense2_weights, dense2_biases);

		// Result verification versus reference CNN
		for (int j = 0; j < 10; j++) {
			float test = result[j];
			float ref = result_ref[j];
			if (fabs((ref - test) / ref) > 0.1) {
				printf("image %i, result[%i] => %f - %f\n", i, j, test, ref);
			}
		}

		// Result verification versus image label
		printf("label: %s, inferred: %s\n", cifar10_labels[labels[i]], cifar10_labels[prediction(result)]);
		if (labels[i] == prediction(result)) {
			success++;
		}
	}
	printf("success: %i\n", success);

	return EXIT_SUCCESS;
}
