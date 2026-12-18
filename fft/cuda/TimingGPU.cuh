#pragma once
#include "CUDA_CHECK.cuh"

class TimingGPU {
public:
    TimingGPU() { CUDA_CHECK(cudaEventCreate(&start_)); CUDA_CHECK(cudaEventCreate(&stop_)); }
    ~TimingGPU() { cudaEventDestroy(start_); cudaEventDestroy(stop_); }
    void start() { CUDA_CHECK(cudaEventRecord(start_)); }
    float stopMilliseconds() { CUDA_CHECK(cudaEventRecord(stop_)); CUDA_CHECK(cudaEventSynchronize(stop_)); float ms=0.0f; CUDA_CHECK(cudaEventElapsedTime(&ms,start_,stop_)); return ms; }
private:
    cudaEvent_t start_{}, stop_{};
};
