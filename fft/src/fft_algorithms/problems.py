"""Deterministic, self-consistent synthetic phase-retrieval cases."""
import numpy as np


def _smooth_amplitude(shape):
    h, w = shape
    y, x = np.mgrid[-1:1:complex(h), -1:1:complex(w)]
    # A non-symmetric smooth aperture avoids a visually trivial test case.
    a = 0.22 + 0.78 * np.exp(-2.2 * ((x + 0.12) ** 2 + 0.72 * (y - 0.08) ** 2))
    a *= 0.78 + 0.22 * np.exp(-7.0 * ((x - 0.34) ** 2 + (y + 0.27) ** 2))
    return np.asarray(a, dtype=np.float32)


def _hidden_phase(shape, seed):
    rng = np.random.default_rng(seed)
    h, w = shape
    y, x = np.mgrid[-1:1:complex(h), -1:1:complex(w)]
    smooth = 1.8 * np.sin(2.4 * x + 0.5) * np.cos(1.7 * y - 0.3)
    smooth += 0.9 * np.sin(1.1 * x + 2.2 * y)
    return np.asarray(smooth + rng.normal(0.0, 0.12, size=shape), dtype=np.float32)


def make_fourier_problem(shape=(128, 128), seed=2026):
    """Return input amplitude, Fourier magnitude and hidden complex field."""
    amplitude = _smooth_amplitude(shape)
    phase = _hidden_phase(shape, seed)
    hidden = amplitude * np.exp(1j * phase)
    target = np.abs(np.fft.fft2(hidden)).astype(np.float32)
    return amplitude, target, hidden


def fresnel_transfer(shape, wavelength=532e-9, distance=0.25, pixel_size=8e-6):
    """Unit-modulus paraxial Fresnel transfer function on an FFT grid."""
    h, w = shape
    fy = np.fft.fftfreq(h, d=pixel_size)
    fx = np.fft.fftfreq(w, d=pixel_size)
    fx2, fy2 = np.meshgrid(fx, fy)
    phase = -np.pi * wavelength * distance * (fx2 * fx2 + fy2 * fy2)
    return np.asarray(np.cos(phase) + 1j * np.sin(phase), dtype=np.complex64)


def make_fresnel_problem(shape=(128, 128), seed=2026, wavelength=532e-9,
                         distance=0.25, pixel_size=8e-6):
    """Return amplitudes at two planes and the known Fresnel propagator."""
    amplitude0 = _smooth_amplitude(shape)
    phase0 = _hidden_phase(shape, seed)
    hidden0 = amplitude0 * np.exp(1j * phase0)
    transfer = fresnel_transfer(shape, wavelength, distance, pixel_size)
    hidden1 = np.fft.ifft2(np.fft.fft2(hidden0) * transfer)
    amplitude1 = np.abs(hidden1).astype(np.float32)
    return amplitude0, amplitude1, transfer, hidden0
