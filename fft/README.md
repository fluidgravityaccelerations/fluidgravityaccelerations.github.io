# FFT-Based Algorithms

Companion and supplementary notebooks stored inside the FluidGravity Accelerations website repository. The examples implement Gerchberg–Saxton (GS) with a Fourier-plane magnitude constraint and with Fresnel propagation between two planes. Each problem has a NumPy reference, a PyCUDA/CuPy version, and a CUDA C++/cuFFT version.

## Notebooks

| Notebook | Implementation | Problem |
|---|---|---|
| `01_gerchberg_saxton_fourier_numpy.ipynb` | NumPy | Fourier-plane constraint |
| `02_gerchberg_saxton_fresnel_numpy.ipynb` | NumPy | Two-plane Fresnel propagation |
| `03_gerchberg_saxton_fourier_pycuda.ipynb` | PyCUDA kernels + CuPy FFT | Fourier-plane constraint |
| `04_gerchberg_saxton_fresnel_pycuda.ipynb` | PyCUDA kernels + CuPy FFT | Two-plane Fresnel propagation |
| `05_gerchberg_saxton_fourier_cuda_cufft.ipynb` | CUDA C++ + cuFFT | Fourier-plane constraint |
| `06_gerchberg_saxton_fresnel_cuda_cufft.ipynb` | CUDA C++ + cuFFT | Two-plane Fresnel propagation |

## Run locally

From the website repository root, install the shared helper package:

```bash
python -m pip install -e fft/
```

Open a notebook under `fft/notebooks/` in Jupyter. Its setup cell can find the package in this checkout. PyCUDA examples need a CUDA-enabled Python environment; CUDA C++ notebooks need `nvcc` and cuFFT.

## Run in Google Colab

The public article page follows the Python, PyCUDA, and CUDA C++ implementations. Additional notebooks in this folder remain available as code examples. For GPU notebooks, choose **Runtime → Change runtime type → GPU**. The first setup cell clones the website repository and installs the helper package from `fft/`. PyCUDA notebooks install PyCUDA and the CuPy wheel matching the CUDA toolkit. CUDA C++ notebooks compile the included source with `nvcc`.

The notebooks and helpers are versioned together with the site. No separate FFT repository or PyPI package is needed. The GS notebooks are the open teaching examples; a more advanced Fienup product can be developed separately.
