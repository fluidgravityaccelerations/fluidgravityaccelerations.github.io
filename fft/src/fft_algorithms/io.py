"""Raw binary interchange helpers for the standalone CUDA C++ executable."""
from pathlib import Path
import numpy as np


def save_fourier_case(directory, amplitude, target, initial_phase):
    directory = Path(directory); directory.mkdir(parents=True, exist_ok=True)
    np.asarray(amplitude, dtype=np.float32).tofile(directory / "amplitude0.bin")
    np.asarray(target, dtype=np.float32).tofile(directory / "amplitude1.bin")
    np.asarray(initial_phase, dtype=np.float32).tofile(directory / "phase0.bin")
    (directory / "shape.txt").write_text(f"{amplitude.shape[0]} {amplitude.shape[1]}
", encoding="utf-8")


def save_fresnel_case(directory, amplitude0, amplitude1, transfer, initial_phase):
    directory = Path(directory); directory.mkdir(parents=True, exist_ok=True)
    np.asarray(amplitude0, dtype=np.float32).tofile(directory / "amplitude0.bin")
    np.asarray(amplitude1, dtype=np.float32).tofile(directory / "amplitude1.bin")
    np.asarray(transfer, dtype=np.complex64).tofile(directory / "transfer.bin")
    np.asarray(initial_phase, dtype=np.float32).tofile(directory / "phase0.bin")
    (directory / "shape.txt").write_text(f"{amplitude0.shape[0]} {amplitude0.shape[1]}
", encoding="utf-8")


def load_complex_field(path, shape):
    return np.fromfile(path, dtype=np.complex64).reshape(shape)
