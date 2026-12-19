// Standalone cuFFT GS; build two targets from this file, selecting USE_THRUST.
#include <cuda_runtime.h>
#include <cufft.h>
#include <thrust/device_ptr.h>
#include <thrust/transform.h>
#include <thrust/iterator/zip_iterator.h>
#include <thrust/tuple.h>
#include <thrust/system/cuda/execution_policy.h>
#include <cmath>
#include <complex>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <chrono>
#include <limits>
#include <filesystem>

void ck(cudaError_t s){if(s!=cudaSuccess)throw std::runtime_error(cudaGetErrorString(s));}
void cf(cufftResult s){if(s!=CUFFT_SUCCESS)throw std::runtime_error("cuFFT status "+std::to_string(s));}
struct Stream{cudaStream_t s{};Stream(){ck(cudaStreamCreate(&s));}~Stream(){cudaStreamDestroy(s);}};
struct Event{cudaEvent_t e{};Event(){ck(cudaEventCreate(&e));}~Event(){cudaEventDestroy(e);}};
template<class T> struct Buffer{
 T* p{}; explicit Buffer(size_t n){ck(cudaMalloc(reinterpret_cast<void**>(&p),n*sizeof(T)));}
 ~Buffer(){cudaFree(p);} Buffer(const Buffer&)=delete; Buffer& operator=(const Buffer&)=delete;
};
struct Plan{cufftHandle p{};Plan(int ny,int nx){cf(cufftPlan2d(&p,ny,nx,CUFFT_C2C));}~Plan(){cufftDestroy(p);}};
struct Projection{
 template<class Tuple> __host__ __device__ cufftComplex operator()(Tuple t)const{
   auto u=thrust::get<0>(t);float a=thrust::get<1>(t);float m=hypotf(u.x,u.y);
   return m>0 ? make_cuFloatComplex(a*u.x/m,a*u.y/m):make_cuFloatComplex(a,0.f);
 }
};
struct Scale{float s;__host__ __device__ cufftComplex operator()(cufftComplex u)const{return make_cuFloatComplex(u.x*s,u.y*s);}};
__global__ void projection_kernel(cufftComplex* u,const float* a,size_t n){
 size_t i=size_t(blockIdx.x)*blockDim.x+threadIdx.x;
 if(i<n){float m=hypotf(u[i].x,u[i].y);u[i]=m>0?make_cuFloatComplex(a[i]*u[i].x/m,a[i]*u[i].y/m):make_cuFloatComplex(a[i],0.f);}
}
__global__ void scale_kernel(cufftComplex* u,size_t n,float s){
 size_t i=size_t(blockIdx.x)*blockDim.x+threadIdx.x;if(i<n){u[i].x*=s;u[i].y*=s;}
}
void project(cufftComplex* u,float* a,size_t n,cudaStream_t stream){
#if USE_THRUST
 auto first=thrust::make_zip_iterator(thrust::make_tuple(thrust::device_pointer_cast(u),thrust::device_pointer_cast(a)));
 thrust::transform(thrust::cuda::par.on(stream),first,first+n,thrust::device_pointer_cast(u),Projection{});
#else
 projection_kernel<<<(n+255)/256,256,0,stream>>>(u,a,n);ck(cudaGetLastError());
#endif
}
void scale(cufftComplex* u,size_t n,cudaStream_t stream){
#if USE_THRUST
 auto first=thrust::device_pointer_cast(u);
 thrust::transform(thrust::cuda::par.on(stream),first,first+n,first,Scale{1.f/float(n)});
#else
 scale_kernel<<<(n+255)/256,256,0,stream>>>(u,n,1.f/float(n));ck(cudaGetLastError());
#endif
}
template<class T> std::vector<T> read(const std::string& path,size_t n){
 std::ifstream f(path,std::ios::binary|std::ios::ate);if(!f||f.tellg()!=std::streamoff(n*sizeof(T)))throw std::runtime_error("Wrong size: "+path);
 std::vector<T> v(n);f.seekg(0);if(!f.read(reinterpret_cast<char*>(v.data()),n*sizeof(T)))throw std::runtime_error("Cannot read "+path);return v;
}

int main(int argc,char**argv){try{
 if(argc!=6){std::cerr<<"Usage: gs_cufft_{thrust,kernels} fixture ny nx iterations output_directory\n";return 2;}
 uint16_t endian=1;if(*reinterpret_cast<unsigned char*>(&endian)!=1)throw std::runtime_error("Fixture requires a little-endian host");
 int ny=std::stoi(argv[2]),nx=std::stoi(argv[3]),iterations=std::stoi(argv[4]);
 if(ny<2||nx<2||iterations<1)throw std::runtime_error("Invalid dimensions or iterations");
 size_t n=size_t(ny)*size_t(nx);if(n>size_t(std::numeric_limits<int>::max()))throw std::runtime_error("This example limits size to INT_MAX");
 std::string d=argv[1],out=argv[5];
 auto a=read<float>(d+"/a.bin",n),b=read<float>(d+"/b.bin",n);auto initial=read<cufftComplex>(d+"/initial.bin",n);
 double anorm=0,bnorm=0;for(size_t i=0;i<n;++i){
  if(!std::isfinite(a[i])||!std::isfinite(b[i])||a[i]<0||b[i]<0||!std::isfinite(initial[i].x)||!std::isfinite(initial[i].y))throw std::runtime_error("Invalid fixture values");
  anorm+=double(a[i])*a[i];bnorm+=double(b[i])*b[i];}
 if(anorm==0||bnorm==0)throw std::runtime_error("Zero amplitude norm");
 // Runtime/context startup is deliberately excluded. No graphics/data generation in timers.
 ck(cudaFree(nullptr));Stream stream;Event begin,end;
 auto elapsed=[](auto t){return std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-t).count();};
 auto t=std::chrono::steady_clock::now();Plan plan(ny,nx);cf(cufftSetStream(plan.p,stream.s));
 Buffer<float> da(n),db(n);Buffer<cufftComplex> u(n),v(n);ck(cudaStreamSynchronize(stream.s));double setup=elapsed(t);
 t=std::chrono::steady_clock::now();
 ck(cudaMemcpyAsync(da.p,a.data(),n*sizeof(float),cudaMemcpyHostToDevice,stream.s));
 ck(cudaMemcpyAsync(db.p,b.data(),n*sizeof(float),cudaMemcpyHostToDevice,stream.s));
 ck(cudaMemcpyAsync(u.p,initial.data(),n*sizeof(cufftComplex),cudaMemcpyHostToDevice,stream.s));ck(cudaStreamSynchronize(stream.s));double h2d=elapsed(t);
 ck(cudaEventRecord(begin.e,stream.s));
 for(int k=0;k<iterations;++k){
  cf(cufftExecC2C(plan.p,u.p,v.p,CUFFT_FORWARD));project(v.p,db.p,n,stream.s);
  cf(cufftExecC2C(plan.p,v.p,u.p,CUFFT_INVERSE));scale(u.p,n,stream.s);project(u.p,da.p,n,stream.s);
 }
 ck(cudaEventRecord(end.e,stream.s));ck(cudaEventSynchronize(end.e));float loop=0;ck(cudaEventElapsedTime(&loop,begin.e,end.e));
 std::vector<cufftComplex> field(n),spectrum(n);t=std::chrono::steady_clock::now();
 ck(cudaMemcpyAsync(field.data(),u.p,n*sizeof(cufftComplex),cudaMemcpyDeviceToHost,stream.s));ck(cudaStreamSynchronize(stream.s));double d2h=elapsed(t);
 // Final diagnostics outside timed loop, on the same returned spatial field.
 cf(cufftExecC2C(plan.p,u.p,v.p,CUFFT_FORWARD));
 ck(cudaMemcpyAsync(spectrum.data(),v.p,n*sizeof(cufftComplex),cudaMemcpyDeviceToHost,stream.s));ck(cudaStreamSynchronize(stream.s));
 double ra=0,rb=0;for(size_t i=0;i<n;++i){double ea=std::hypot(field[i].x,field[i].y)-a[i],eb=std::hypot(spectrum[i].x,spectrum[i].y)-b[i];ra+=ea*ea;rb+=eb*eb;}
 std::filesystem::create_directories(out);
 std::ofstream f(out+"/field.bin",std::ios::binary);f.write(reinterpret_cast<const char*>(field.data()),n*sizeof(cufftComplex));if(!f)throw std::runtime_error("Cannot write output");
 int driver=0,runtime=0,fftversion=0;ck(cudaDriverGetVersion(&driver));ck(cudaRuntimeGetVersion(&runtime));cf(cufftGetVersion(&fftversion));
 std::ofstream m(out+"/metrics.json");
 m<<"{\n\"backend\":\"cuda-"<<(USE_THRUST?"thrust":"kernels")<<"\",\n\"precision\":\"complex64\",\n\"shape\":["<<ny<<','<<nx<<"],\n\"iterations\":"<<iterations<<",\n\"setup_ms\":"<<setup<<",\n\"h2d_ms\":"<<h2d<<",\n\"loop_ms\":"<<loop<<",\n\"d2h_ms\":"<<d2h<<",\n\"timed_total_ms\":"<<setup+h2d+loop+d2h<<",\n\"residual_a_final\":"<<std::sqrt(ra/anorm)<<",\n\"residual_b_final\":"<<std::sqrt(rb/bnorm)<<",\n\"driver\":"<<driver<<",\n\"runtime\":"<<runtime<<",\n\"cufft_version\":"<<fftversion<<",\n\"diagnostics_in_loop\":false\n}\n";
 if(!m)throw std::runtime_error("Cannot write metrics");
 std::cout<<"Loop ms: "<<loop<<"; Fourier residual: "<<std::sqrt(rb/bnorm)<<'\n';
 return 0;
}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
