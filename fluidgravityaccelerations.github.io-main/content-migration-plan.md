# Orange Owl Solutions → FluidGravity Accelerations: migration plan

Source: WordPress export dated 10 January 2018. It contains **176 published posts** (2012–2017), in addition to attachments, download entries, and pages. This draft preserves the titles and original URLs in `legacy-articles.csv`; it does not copy old CUDA code into the live pages or imply that it is current.

## What is integrated in this draft

- A searchable legacy index on `legacy-archive.html`, with the original article title, date, categories, original URL, and editorial tags. The archive page explicitly says that its entries are historical leads, not current technical guidance.
- A refreshed home page that connects the existing repositories to a learning section.
- `learning-paths.html` translates the strongest recurring themes into course paths and technically grounded YouTube ideas. Course plans are marked as drafts/proposals, not as published products.
- A concise editorial selection of articles to revisit is separated from items that should remain historical. The full record-by-record decision is in the CSV and below.

## Recommended content paths

| Path | Legacy material to revisit | Editorial direction |
|---|---|---|
| Basic CUDA Programming | thread indexing, kernel launch workflow, memory access, timing, error checking | Retain the current lesson sequence; use old posts only as prompts for small examples.
| Advanced CUDA Programming | coalescing, data dependency, tiled matrix multiplication, atomics, reductions, streams, pinned memory, profiling | Rebuild around current CUDA tooling and measured examples; avoid old IDE screenshots and architecture-specific claims.
| GPU Numerical Computing | interpolation, finite differences, FDTD, FFTs, convolution/moving averages, sparse systems | Organize by numerical problem and validation; compare CPU and GPU results, then discuss performance.
| GPU Optimization and Algorithms | genetic algorithms, particle swarm, ant colony, differential evolution | A separate applied course, with algorithmic explanation first and a current GPU implementation only where it adds value.
| GPU Graphical/Hierarchical Algorithms | direct N-body and Barnes–Hut | Use modern notebooks already developed for the book as the current source; the old Barnes–Hut article is a historical lead.

## YouTube topics worth developing

1. What coalesced global-memory access means, with a transaction diagram and a measured example.
2. Why independent work can hide instruction latency, and how to benchmark it responsibly.
3. Shared memory: a case where tiling helps, and a case where caching makes it unnecessary.
4. Atomics and contention, using a small histogram or particle-counting example.
5. Matrix transpose and tiled matrix multiplication: mapping data layout to memory transactions.
6. Interpolation on GPUs: nearest, bilinear, and cubic methods, with a valid reference and error visualization.
7. Direct N-body versus Barnes–Hut: force approximation, tree traversal, and visual comparison.
8. GPU timing: kernel time versus end-to-end time, warm-up, repeated batches, and validation.
9. FFTs and streams: batching and overlap, rebuilt using supported current libraries and APIs.
10. FDTD as a numerical stencil: stability, boundary conditions, and GPU data movement.

These are tutorial ideas with technical substance, not advertisements. Each should end with a tested repository/notebook link and should not promise portable speedups.

## Material to keep historical or omit from the public site

- Visual Studio 2010/2013 setup steps, old MATLAB MEX workflows, NVIDIA Visual Profiler screens, Fermi and Jetson TK1 details, and legacy NVCC flags: retain only if someone needs historical compatibility.
- Texture-memory interpolation and texture-vs-global-memory performance claims: do not carry forward as current recommendations; interpolation itself remains valuable, independent of texture memory.
- Narrow C++/Thrust recipes: keep searchable in the archive, but select only a few for teaching after checking current library APIs and alternatives.
- Unrelated VB.NET/Twitter/OAuth, Blender, and desktop Linux tutorials: exclude from FluidGravity's scientific-computing site unless those areas become an explicit focus.

## Article-by-article inventory

The complete, editable data is in `legacy-articles.csv`. The compact table below is also complete; multiple tags may apply to the same entry.

| Date | Article | Site | YouTube | Course path |
|---|---|---|---|---|
| 2012-10-29 | Expression Templates | — | — | Archive only |
| 2012-10-29 | Genetic Algorithms | — | — | Applied optimization |
| 2012-11-07 | Particle Swarm optimization | — | — | Applied optimization |
| 2012-12-14 | Ant Colony Optimization | — | — | Applied optimization |
| 2012-12-14 | How to integrate Cuda in a Visual C++ Project | — | — | Archive only |
| 2012-12-19 | Finite Difference Time Domain Method | Revisit for site | — | Numerical computing on GPUs |
| 2012-12-21 | Tricks and Tips:  Using CUDA dynamic parallelism in Visual Studio 2010 | — | — | Archive only |
| 2012-12-28 | Tricks and Tips:(Unefficient) Use of Texture Memory for linear interpolation with CUDA | — | — | Archive only |
| 2012-12-30 | Tricks and Tips:  Measuring elapsed time in CUDA | — | — | Archive only |
| 2013-01-07 | Tricks and Tips: CUDA Atomics | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-01-08 | Tricks and Tips: FFTShift in CUDA | — | — | Archive only |
| 2013-01-08 | Tricks and Tips:  Modified Bessel function of zeroth order (I0) in CUDA | — | — | Archive only |
| 2013-01-10 | Tricks and Tips:  CUDA Coalesced memory access in shared and global memories | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-01-10 | CUDA Optimization of instruction limited kernels | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-01-26 | Tricks and Tips:  Use of Cuda Texture Memory for 1D linear interpolation | — | — | Archive only |
| 2013-01-27 | CUDA - 1D Linear Interpolation with Global Memory, Texture Memory or Texture Filtering | — | — | Archive only |
| 2013-01-30 | Tricks and Tips: On the use of the __restrict__ keyword in C/C++ and Cuda | — | — | Archive only |
| 2013-02-13 | Tricks and Tips:  CUDA Constant memory definition and initialization | — | — | Archive only |
| 2013-02-16 | Tricks and Tips:  Using FFTW (the fastest FFT in the west) under Visual Studio 2010 | — | — | Archive only |
| 2013-02-21 | Tricks and Tips:   NVIDIA GPU compute capability | — | — | Archive only |
| 2013-02-27 | Tricks and Tips:  The importance of using const and reference operator in C++ templates | — | — | Archive only |
| 2013-03-08 | Tricks and Tips:  The const keyword in C++ classes | — | — | Archive only |
| 2013-03-31 | NVIDIA Fermi Architecture | — | — | Archive only |
| 2013-04-04 | Tricks and Tips: Generating CUDA ptx files from Visual Studio | — | — | Archive only |
| 2013-04-27 | Tricks and Tips: C++ functions with default arguments | — | — | Archive only |
| 2013-05-22 | CUDA Pinned memory | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-05-31 | Tricks and Tips: Generate CUDA PTX file in Visual Studio | — | — | Archive only |
| 2013-07-13 | Bluebird library | — | — | Archive only |
| 2013-09-04 | CUDA Optimization Strategies Introduction | Revisit for site | — | Advanced CUDA programming |
| 2013-09-04 | CUDA Optimization Strategies Data dependency | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-09-21 | CUDA tiled matrix-matrix multiplication with matrix dimensions not multiple of the tile dimensions | Revisit for site | Video candidate | Advanced CUDA programming |
| 2013-09-23 | Tricks and Tips:  Setting Visual Studio 2010 Intellisense for CUDA projects | — | — | Archive only |
| 2013-09-25 | Tricks and Tips:  Setting Visual Studio 2010 support (syntax highlighting) for CUDA projects | — | — | Archive only |
| 2013-10-04 | Tricks and Tips: Obtaining CUDA assembly | — | — | Archive only |
| 2013-10-06 | Tricks and Tips: The NVCC –arch and –code options | — | — | Archive only |
| 2013-10-07 | Trick and Tips: Debugging CUDA Matlab Mex file codes | — | — | Archive only |
| 2013-10-08 | Tricks and Tips: Profiling CUDA Matlab Mex file codes | — | — | Archive only |
| 2013-10-16 | Tricks and Tips: Using vote intrinsics to check for thread divergence | — | — | Archive only |
| 2013-10-19 | Tricks  and Tips: The volatile qualifier in CUDA | — | — | Archive only |
| 2013-10-21 | Tricks and Tips: Convert NVIDIA CUDA NVCC warnings into errors | — | — | Archive only |
| 2013-10-28 | Tricks and Tips: Using CUDA constant memory symbols in separate compilation mode | — | — | Archive only |
| 2013-10-30 | Tricks and Tips: cudaMallocPitch and cudaMemcpy2D | — | — | Archive only |
| 2013-11-01 | Lagrange polynomials for interpolation | — | — | Archive only |
| 2013-11-02 | OAuth for HTTP requests in VB.NET - Twitter Example | — | — | Archive only |
| 2013-11-02 | Bluebird Library  - New Features: Stand-alone components for Complex Type management | — | — | Archive only |
| 2013-11-17 | CUDA Texture memory fetches vs global memory fetches: the complex case | — | — | Archive only |
| 2013-12-02 | CUDA Texture memory fetches vs global memory fetches: the real case | — | — | Archive only |
| 2013-12-08 | Gaussian elimination with CUDA | — | — | Archive only |
| 2014-01-03 | Tricks and Tips: Estimating the size of a CUDA cuFFT execution | — | — | Archive only |
| 2014-01-08 | Implementations of the BiConjugate Gradient Stabilized optimizer on CPU and GPU | — | — | Archive only |
| 2014-02-01 | Tricks and Tips:  Compiling CUDA mex files with Visual Studio - The case of dynamic parallelism | — | — | Archive only |
| 2014-03-09 | Matrix transposition in CUDA | Revisit for site | Video candidate | Advanced CUDA programming |
| 2014-04-02 | CUDA Thrust: Computing finite differences with Thrust | Revisit for site | — | Numerical computing on GPUs |
| 2014-04-07 | CUDA Thrust: Finding the index of the first element in a vector satisfying a predicate | — | — | Archive only |
| 2014-04-14 | Batched FFTs by cufftPlanMany | Revisit for site | Video candidate | Numerical computing on GPUs |
| 2014-04-15 | Tricks and Tips: cudaMalloc3D and cudaMemcpy3D | — | — | Archive only |
| 2014-04-21 | Tricks and Tips :  Emulating Matlab's colon operator by CUDA Thrust | — | — | Archive only |
| 2014-04-21 | Tricks and Tips :  Emulating Matlab's linspace command by CUDA Thrust | — | — | Archive only |
| 2013-12-26 | About Orange Owls | — | — | Archive only |
| 2014-04-26 | OAuth for Twitter HTTP requests in VB.NET: send tweets programmatically | — | — | Archive only |
| 2014-04-25 | Simpson's integration of real valued functions by CUDA Thrust | Revisit for site | — | Numerical computing on GPUs |
| 2014-04-27 | Romberg's integration of real valued functions by CUDA Thrust | Revisit for site | — | Numerical computing on GPUs |
| 2014-04-29 | Conditional reduction in CUDA | — | — | Archive only |
| 2014-04-30 | Elementwise exponentiation of a CUDA array by CUDA Thrust | — | — | Archive only |
| 2014-05-10 | Implementing an exponential moving average filter by CUDA Thrust | — | — | Archive only |
| 2014-05-13 | Finding the minimum of an array by skipping some elements in CUDA Thrust | — | — | Archive only |
| 2014-05-14 | Checking if an array contains NANs or infinite values | — | — | Archive only |
| 2014-05-15 | Cheching for infinite values in CUDA | — | — | Archive only |
| 2014-05-20 | Sorting with CUDA libraries | Revisit for site | — | Advanced CUDA programming |
| 2014-05-28 | Tricks and Tips: Using CUDA printf outside the kernel to print device variables | — | — | Archive only |
| 2014-05-30 | Sorting Arrays of Structures and Structures of Arrays by CUDA Thrust | — | — | Archive only |
| 2014-06-03 | Reordering elements of an array according to an indices list by CUDA Thrust (emulating Matlab's vect[indices]) | — | — | Archive only |
| 2014-06-05 | Finite Impulse Response Filter in CUDA | Revisit for site | — | — |
| 2014-06-16 | Finding the maxima of matrix columns with Thrust | — | — | Archive only |
| 2014-07-16 | Barnes-Hut N-body approach in CUDA: Construction of the bounding box | Revisit for site | Video candidate | GPU algorithms: N-body and hierarchical methods |
| 2014-07-15 | Reading a cudaArray from within a kernel | — | — | Archive only |
| 2014-07-28 | 1D linear interpolation in CUDA | Revisit for site | Video candidate | Numerical computing on GPUs |
| 2014-08-07 | CuFFT and streams - Kepler architecture | — | Video candidate | — |
| 2014-08-25 | Asynhcronous executions of CUDA  memory copies and cuFFT | — | — | Archive only |
| 2014-11-20 | Tricks and Tips:  Exchanging data between Matlab and C++ in ASCII format | — | — | Archive only |
| 2014-11-20 | Tricks and Tips:  Exchanging data between Matlab and C++ in binary format | — | — | Archive only |
| 2014-09-01 | NVIDIA Tegra K1 Processor and Jetson TK1 - A short introduction | — | — | Archive only |
| 2014-08-25 | CUDA DeviceQuery for NVIDIA Tegra K1 on Jetson DevKit | — | — | Archive only |
| 2014-10-11 | Differential Evolutionary Algorithm in CUDA | Revisit for site | — | Applied optimization |
| 2014-10-31 | Smoothing a 1D array in CUDA using shared memory | Revisit for site | Video candidate | Advanced CUDA programming |
| 2014-11-11 | Efficiency of CUDA vector types (float2, float4) | — | — | Archive only |
| 2014-11-14 | 1D Finite Difference Time Domain (FDTD) in CUDA for the Helmholtz equation | Revisit for site | Video candidate | Numerical computing on GPUs |
| 2014-11-16 | Tricks and Tips: Finding the minimum element position of a cudaMalloc'ed array by thrust::min element | — | — | Archive only |
| 2014-11-16 | 1D Moving Average in CUDA | Revisit for site | — | Numerical computing on GPUs |
| 2014-11-20 | Tricks and Tips: Calling CUDA Thrust primitives from within a kernel | — | — | Archive only |
| 2014-11-24 | Performing several 1D moving averages in parallel using CUDA | Revisit for site | — | Numerical computing on GPUs |
| 2014-12-01 | 1D FFTs of columns and rows of a 3D matrix in CUDA | Revisit for site | — | Numerical computing on GPUs |
| 2014-12-03 | Tricks and Tips: 1D batched FFTs of real arrays | — | — | Archive only |
| 2014-12-07 | Particle cell counting (1D and 2D histogram generation) in CUDA | Revisit for site | Video candidate | Advanced CUDA programming |
| 2014-12-10 | Tricks and Tips: Timing CPU and GPU (CUDA) operations | Revisit for site | Video candidate | Advanced CUDA programming |
| 2014-12-10 | Bilinear interpolation in CUDA: an interview | Revisit for site | Video candidate | Numerical computing on GPUs |
| 2015-01-08 | Arduino on Jetson TK1 -  Simple serial port reader for Ubuntu with C++ | — | — | Archive only |
| 2015-03-27 | Solution of linear systems of equations in CUDA | — | — | Archive only |
| 2015-04-10 | Tricks and Tips: Reduce matrix rows with CUDA | — | — | Archive only |
| 2015-04-18 | Tricks and Tips: Reduce matrix columns with CUDA | — | — | Archive only |
| 2015-04-25 | Trick and Tips: Computing all-pairs distances between points in different sets with CUDA | — | — | Archive only |
| 2015-04-28 | Tricks and Tips: Covariance calculation with CUDA | — | — | Archive only |
| 2015-04-29 | Tricks and Tips: Determining the 2 largest elements and their positions in each matrix row with CUDA Thrust | — | — | Archive only |
| 2015-04-30 | Tricks and Tips: Determining the least element and its position in each matrix column with CUDA Thrust | — | — | Archive only |
| 2015-04-30 | Tricks and Tips: Concurrently sorting many arrays with CUDA Thrust | — | — | Archive only |
| 2015-05-15 | Tricks and Tips: Reduction by key with tuple key | — | — | Archive only |
| 2015-05-19 | Tricks and Tips: Reordering matrix rows by key | — | — | Archive only |
| 2015-05-25 | Tricks and Tips: Finding the number of occurrences of keys and the positions of first occurrences of keys by CUDA Thrust | — | — | Archive only |
| 2015-06-03 | Tricks and Tips: Scaling the rows of a matrix with CUDA | — | — | Archive only |
| 2015-06-08 | Tricks and Tips: Replicate a vector multiple times using CUDA Thrust | — | — | Archive only |
| 2015-06-16 | Tricks and Tips: Row-wise/Column-wise operations on matrices with CUDA | — | — | Archive only |
| 2015-06-26 | Tricks and Tips: Submatrix multiplication in CUDA using cuBLAS | — | — | Archive only |
| 2015-07-01 | Calculating the l2 norm of an array using CUDA Thrust | — | — | Archive only |
| 2015-07-06 | Calculating the projection of a vector on a set with CUDA | — | — | Archive only |
| 2015-07-06 | Computing the Euclidean distances between corresponding rows of matrices with CUDA | — | — | Archive only |
| 2015-07-09 | Find the minima of the rows of a matrix along with their corresponding column indices with CUDA Thrust | — | — | Archive only |
| 2015-07-09 | Find the minima of the columns of a matrix along with their corresponding row indices with CUDA Thrust | — | — | Archive only |
| 2015-07-14 | On the correct use of cuRAND initialization and random number generation | — | — | Archive only |
| 2015-08-13 | Calling CUDA Thrust primitives from within a kernel | — | — | Archive only |
| 2015-08-13 | Warp reduction in CUDA | Revisit for site | — | Advanced CUDA programming |
| 2015-08-17 | Block reduction in CUDA | Revisit for site | — | Advanced CUDA programming |
| 2015-08-17 | Residual calculation with CUB | — | — | Advanced CUDA programming |
| 2015-08-24 | Cost functional calculation for local and global optimization in CUDA | — | — | Archive only |
| 2015-08-26 | Finite Impulse Response (FIR) Filter in CUDA implemented as a 1D convolution | — | — | Archive only |
| 2015-09-08 | Tricks and Tips: CUDA Surface Memory | — | — | Archive only |
| 2015-09-08 | Dealing with boundary conditions in CUDA | — | — | Archive only |
| 2015-09-09 | Writing to a CUDA texture across kernels | — | — | Archive only |
| 2015-09-17 | Emulating Matlab's meshgrid in CUDA | — | — | Archive only |
| 2015-09-17 | Tricks and Tips: Reverse an Array in CUDA | — | — | Archive only |
| 2015-09-21 | Calculating the basis expansion of a function in CUDA | — | — | Archive only |
| 2015-10-05 | Solving General Sparse Linear Systems in CUDA | — | — | Archive only |
| 2015-12-26 | Nature inspires algorithms | — | — | Archive only |
| 2015-12-26 | Complexity may be easy! | — | — | Archive only |
| 2015-12-26 | Give wings to your code! | — | — | Archive only |
| 2015-12-27 | Solving sparse linear systems by LU factorization | — | — | Archive only |
| 2016-01-11 | Solving tridiagonal linear systems in CUDA | — | — | Archive only |
| 2016-01-11 | Solving sparse positive definite linear systems by Cholesky factorization | — | — | Archive only |
| 2016-01-26 | Optimizing the solution of the 2D diffusion (heat) equation in CUDA | Revisit for site | — | Numerical computing on GPUs |
| 2016-02-01 | Sparse matrix-vector multiplication in CUDA | Revisit for site | — | GPU linear algebra and scientific computing |
| 2016-02-22 | Sparse matrix-matrix multiplication in CUDA using cuSPARSE | Revisit for site | — | GPU linear algebra and scientific computing |
| 2016-02-01 | Solving general sparse linear systems with LU factorization and graph coloring | — | — | GPU linear algebra and scientific computing |
| 2016-02-22 | Sorting many small arrays in CUDA | — | — | Archive only |
| 2016-03-14 | Sorting many small arrays by key in CUDA | — | — | Archive only |
| 2016-03-14 | Concurrency in CUDA multi-GPU executions | Revisit for site | Video candidate | Advanced CUDA programming |
| 2016-03-14 | CUDA Timing for Multi-GPU Applications | Revisit for site | — | Advanced CUDA programming |
| 2016-10-13 | Sorting many small packed arrays by key in CUDA | — | — | Archive only |
| 2016-10-17 | CUDA Thrust saxpy with placeholders and lambda expressions | — | — | Archive only |
| 2016-10-18 | Sorting tuples with CUDA Thrust | — | — | Archive only |
| 2016-10-24 | Sorting by key with tuple key and customized comparison operator | — | — | Archive only |
| 2016-11-12 | Using OpenMP and CUDA with Visual Studio | — | — | Archive only |
| 2016-12-12 | Sparse 3D Matrices in Matlab | — | — | Archive only |
| 2017-01-09 | Using CUDA dynamic parallelism in Visual Studio | — | — | Advanced CUDA programming |
| 2017-02-14 | Singular values calculation only of a real matrix with CUDA | — | — | Archive only |
| 2017-02-28 | Customized Stream Compaction | Revisit for site | — | Advanced CUDA programming |
| 2017-03-02 | Sorting 2 or 3 arrays by key with CUDA Thrust | — | — | Archive only |
| 2017-03-03 | Removing starting cube and camera in Blender | — | — | Archive only |
| 2017-03-03 | Generate a STY triangular planar mesh in Blender | — | — | Archive only |
| 2017-03-03 | Generate a STY triangular cylindrical mesh in Blender | — | — | Archive only |
| 2017-03-03 | Generate a STY triangular spherical mesh in Blender | — | — | Archive only |
| 2017-04-10 | Compiling Cuda mex files with Visual Studio 2013 | — | — | Archive only |
| 2017-04-10 | Complex numbers product using only three real multiplications | — | — | Archive only |
| 2017-04-18 | Number of operation counts for radix-2 FFTs | — | — | Archive only |
| 2017-04-18 | Radix-2 Decimation-In-Time Iterative FFT | — | — | Archive only |
| 2017-04-19 | Radix-2 Decimation-In-Frequency Iterative FFT | — | — | Archive only |
| 2017-04-19 | Understanding the radix-2 FFT recursive algorithm | — | — | Archive only |
| 2017-04-24 | Radix-4 Decimation-In-Frequency Iterative FFT | — | — | Archive only |
| 2017-04-24 | Count the occurrences of numbers in a CUDA array | — | — | Archive only |
| 2017-05-08 | A thing to care about when passing a struct to a CUDA kernel | — | — | Archive only |
| 2017-05-09 | Compiling mex files with Visual Studio 2013 | — | — | Archive only |
| 2017-05-16 | Tricks and Tips - Using omp_set_num_threads and omp_get_num_threads | — | — | Archive only |
| 2017-07-25 | Implementing a critical section in CUDA | Revisit for site | Video candidate | Advanced CUDA programming |
| 2017-07-25 | Graphical connections to Ubuntu Linux from Windows | — | — | Archive only |
| 2017-09-12 | CudaMallocPitch and cudaMemcpy2D - Update | — | — | Archive only |
| 2017-09-12 | CUDA mex function using real data residing on the host and producing real results on the host | — | — | Archive only |
| 2017-09-12 | SVD of a real matrix in CUDA | Revisit for site | — | GPU linear algebra and scientific computing |
| 2017-09-28 | Limiting register usage in CUDA | — | — | Archive only |
