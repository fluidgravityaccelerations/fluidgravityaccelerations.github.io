"""Runtime helpers for the PyCUDA + CuPy Colab notebooks."""
import shutil
import subprocess
import sys


def cuda_major_version():
    nvcc = shutil.which("nvcc")
    if not nvcc:
        raise RuntimeError("Enable a GPU runtime with the CUDA toolkit before installing GPU packages.")
    output = subprocess.check_output([nvcc, "--version"], text=True)
    for line in output.splitlines():
        if "release " in line:
            return int(line.split("release ", 1)[1].split(".", 1)[0])
    raise RuntimeError("Could not determine the CUDA toolkit version from nvcc.")


def install_pycuda_cupy():
    """Install the matching CuPy wheel and PyCUDA in the active notebook runtime."""
    major = cuda_major_version()
    if major not in (12, 13):
        raise RuntimeError(f"This notebook supports CUDA 12.x or 13.x; found CUDA {major}.")
    cupy_package = "cupy-cuda12x" if major == 12 else "cupy-cuda13x"
    subprocess.check_call([sys.executable, "-m", "pip", "install", "-q", "pycuda", cupy_package])
    return cupy_package
