#include <cuda_runtime.h>
#include <cufft.h>
#include <cuComplex.h>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include "CUDA_CHECK.cuh"
#include "TimingGPU.cuh"

__global__ void initializeField(const float *amplitude, const float *phase, cufftComplex *field, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) field[i] = make_cuFloatComplex(amplitude[i] * cosf(phase[i]), amplitude[i] * sinf(phase[i]));
}

__global__ void projectAmplitude(cufftComplex *field, const float *target, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        float x=field[i].x, y=field[i].y, mag=hypotf(x,y);
        float scale = mag > 1.0e-20f ? target[i] / mag : target[i];
        field[i] = make_cuFloatComplex(x*scale, y*scale);
    }
}

__global__ void multiplyTransfer(cufftComplex *field, const cufftComplex *transfer, int n, int conjugate) {
    int i=blockIdx.x*blockDim.x+threadIdx.x;
    if (i<n) {
        cufftComplex h=transfer[i];
        if (conjugate) h.y=-h.y;
        field[i]=make_cuFloatComplex(field[i].x*h.x-field[i].y*h.y,
                                     field[i].x*h.y+field[i].y*h.x);
    }
}

static std::vector<float> readFloats(const std::string& path, size_t count) {
    std::vector<float> values(count); std::ifstream in(path, std::ios::binary);
    if (!in.read(reinterpret_cast<char*>(values.data()), static_cast<std::streamsize>(count*sizeof(float)))) {
        std::cerr << "Could not read " << path << "\n"; std::exit(EXIT_FAILURE);
    }
    return values;
}
static std::vector<cufftComplex> readComplex(const std::string& path, size_t count) {
    std::vector<cufftComplex> values(count); std::ifstream in(path, std::ios::binary);
    if (!in.read(reinterpret_cast<char*>(values.data()), static_cast<std::streamsize>(count*sizeof(cufftComplex)))) {
        std::cerr << "Could not read " << path << "\n"; std::exit(EXIT_FAILURE);
    }
    return values;
}
static void writeComplex(const std::string& path, const std::vector<cufftComplex>& values) {
    std::ofstream out(path, std::ios::binary);
    if (!out.write(reinterpret_cast<const char*>(values.data()), static_cast<std::streamsize>(values.size()*sizeof(cufftComplex)))) {
        std::cerr << "Could not write " << path << "\n"; std::exit(EXIT_FAILURE);
    }
}

int main(int argc, char** argv) {
    if (argc != 5) { std::cerr << "Usage: gs_cuda <fourier|fresnel> <data_dir> <iterations> <output.bin>\n"; return EXIT_FAILURE; }
    const std::string mode=argv[1], dir=argv[2], output=argv[4];
    const int iterations=std::stoi(argv[3]);
    int rows=0, cols=0; { std::ifstream shape(dir+"/shape.txt"); shape >> rows >> cols; }
    if (rows<=0 || cols<=0 || iterations<=0) { std::cerr << "Invalid shape or iteration count.\n"; return EXIT_FAILURE; }
    const int n=rows*cols, block=256, grid=(n+block-1)/block;
    auto amplitude0=readFloats(dir+"/amplitude0.bin", n);
    auto amplitude1=readFloats(dir+"/amplitude1.bin", n);
    auto phase=readFloats(dir+"/phase0.bin", n);
    std::vector<cufftComplex> transfer;
    if (mode=="fresnel") transfer=readComplex(dir+"/transfer.bin",n);
    else if (mode!="fourier") { std::cerr << "Mode must be fourier or fresnel.\n"; return EXIT_FAILURE; }

    float *d_a0=nullptr,*d_a1=nullptr,*d_phase=nullptr; cufftComplex *d_field=nullptr,*d_transfer=nullptr;
    CUDA_CHECK(cudaMalloc(&d_a0,n*sizeof(float))); CUDA_CHECK(cudaMalloc(&d_a1,n*sizeof(float)));
    CUDA_CHECK(cudaMalloc(&d_field,n*sizeof(cufftComplex))); CUDA_CHECK(cudaMalloc(&d_phase,n*sizeof(float)));
    CUDA_CHECK(cudaMemcpy(d_phase,phase.data(),n*sizeof(float),cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_a0,amplitude0.data(),n*sizeof(float),cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_a1,amplitude1.data(),n*sizeof(float),cudaMemcpyHostToDevice));
    if (mode=="fresnel") { CUDA_CHECK(cudaMalloc(&d_transfer,n*sizeof(cufftComplex))); CUDA_CHECK(cudaMemcpy(d_transfer,transfer.data(),n*sizeof(cufftComplex),cudaMemcpyHostToDevice)); }
    initializeField<<<grid,block>>>(d_a0,d_phase,d_field,n);
    CUDA_CHECK(cudaGetLastError());
    cufftHandle plan; CUFFT_CHECK(cufftPlan2d(&plan,rows,cols,CUFFT_C2C));
    // Warm up cuFFT and the projection kernels, then restore the common initial field.
    if (mode=="fourier") {
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
        projectAmplitude<<<grid,block>>>(d_field,d_a1,n); CUDA_CHECK(cudaGetLastError());
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
        projectAmplitude<<<grid,block>>>(d_field,d_a0,n); CUDA_CHECK(cudaGetLastError());
    } else {
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
        multiplyTransfer<<<grid,block>>>(d_field,d_transfer,n,0); CUDA_CHECK(cudaGetLastError());
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
        projectAmplitude<<<grid,block>>>(d_field,d_a1,n); CUDA_CHECK(cudaGetLastError());
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
        multiplyTransfer<<<grid,block>>>(d_field,d_transfer,n,1); CUDA_CHECK(cudaGetLastError());
        CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
        projectAmplitude<<<grid,block>>>(d_field,d_a0,n); CUDA_CHECK(cudaGetLastError());
    }
    CUDA_CHECK(cudaDeviceSynchronize());
    initializeField<<<grid,block>>>(d_a0,d_phase,d_field,n); CUDA_CHECK(cudaGetLastError());
    TimingGPU timer; timer.start();
    for (int it=0; it<iterations; ++it) {
        if (mode=="fourier") {
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
            projectAmplitude<<<grid,block>>>(d_field,d_a1,n); CUDA_CHECK(cudaGetLastError());
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
            projectAmplitude<<<grid,block>>>(d_field,d_a0,n); CUDA_CHECK(cudaGetLastError());
        } else {
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
            multiplyTransfer<<<grid,block>>>(d_field,d_transfer,n,0); CUDA_CHECK(cudaGetLastError());
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
            projectAmplitude<<<grid,block>>>(d_field,d_a1,n); CUDA_CHECK(cudaGetLastError());
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_FORWARD));
            multiplyTransfer<<<grid,block>>>(d_field,d_transfer,n,1); CUDA_CHECK(cudaGetLastError());
            CUFFT_CHECK(cufftExecC2C(plan,d_field,d_field,CUFFT_INVERSE));
            projectAmplitude<<<grid,block>>>(d_field,d_a0,n); CUDA_CHECK(cudaGetLastError());
        }
        // cuFFT inverse transforms are unnormalized. The following amplitude projection
        // restores the requested amplitude, so its phase is the same as for a normalized inverse.
    }
    float milliseconds=timer.stopMilliseconds();
    std::vector<cufftComplex> host(n); CUDA_CHECK(cudaMemcpy(host.data(),d_field,n*sizeof(cufftComplex),cudaMemcpyDeviceToHost));
    writeComplex(output,host);
    std::cout << "Mode: " << mode << "\nIterations: " << iterations << "\nGPU iteration time: "
              << milliseconds << " ms total; " << milliseconds/iterations << " ms/iteration\n";
    CUFFT_CHECK(cufftDestroy(plan)); CUDA_CHECK(cudaFree(d_a0)); CUDA_CHECK(cudaFree(d_a1));
    CUDA_CHECK(cudaFree(d_field)); CUDA_CHECK(cudaFree(d_phase)); if (d_transfer) CUDA_CHECK(cudaFree(d_transfer));
    return 0;
}
