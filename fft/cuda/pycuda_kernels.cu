#include <cuComplex.h>

extern "C" __global__ void initialize_field(const float *amplitude, const float *phase,
                                               cuFloatComplex *field, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) field[i] = make_cuFloatComplex(amplitude[i] * cosf(phase[i]), amplitude[i] * sinf(phase[i]));
}

extern "C" __global__ void project_amplitude(cuFloatComplex *field, const float *target, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        float x = cuCrealf(field[i]), y = cuCimagf(field[i]);
        float mag = hypotf(x, y), scale = mag > 1.0e-20f ? target[i] / mag : target[i];
        field[i] = make_cuFloatComplex(x * scale, y * scale);
    }
}

extern "C" __global__ void multiply_complex(cuFloatComplex *field,
                                              const cuFloatComplex *transfer, int n, int conjugate) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        cuFloatComplex h = transfer[i];
        if (conjugate) h = make_cuFloatComplex(cuCrealf(h), -cuCimagf(h));
        field[i] = cuCmulf(field[i], h);
    }
}
