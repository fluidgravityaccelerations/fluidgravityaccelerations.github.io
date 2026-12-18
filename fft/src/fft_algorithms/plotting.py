"""Compact plotting helpers used by the notebooks."""
import numpy as np
import matplotlib.pyplot as plt


def show_fourier_results(input_amplitude, target_magnitude, field, history, title="Fourier GS"):
    fig, axes = plt.subplots(1, 4, figsize=(14, 3.5))
    axes[0].imshow(input_amplitude, cmap="gray", origin="lower"); axes[0].set_title("Input amplitude")
    axes[1].imshow(np.log1p(np.fft.fftshift(target_magnitude)), cmap="magma", origin="lower"); axes[1].set_title("Target Fourier magnitude")
    axes[2].imshow(np.angle(field), cmap="twilight", origin="lower", vmin=-np.pi, vmax=np.pi); axes[2].set_title("Recovered phase")
    axes[3].semilogy(np.maximum(history, 1e-12)); axes[3].set_title("Fourier constraint residual"); axes[3].set_xlabel("Iteration")
    for ax in axes[:3]: ax.set_xticks([]); ax.set_yticks([])
    fig.suptitle(title); fig.tight_layout(); plt.show()


def show_fresnel_results(amplitude0, amplitude1, field0, history, title="Fresnel GS"):
    fig, axes = plt.subplots(1, 4, figsize=(14, 3.5))
    axes[0].imshow(amplitude0, cmap="gray", origin="lower"); axes[0].set_title("Plane 0 amplitude")
    axes[1].imshow(amplitude1, cmap="gray", origin="lower"); axes[1].set_title("Plane 1 amplitude")
    axes[2].imshow(np.angle(field0), cmap="twilight", origin="lower", vmin=-np.pi, vmax=np.pi); axes[2].set_title("Recovered phase, plane 0")
    axes[3].semilogy(np.maximum(history, 1e-12)); axes[3].set_title("Plane 1 residual"); axes[3].set_xlabel("Iteration")
    for ax in axes[:3]: ax.set_xticks([]); ax.set_yticks([])
    fig.suptitle(title); fig.tight_layout(); plt.show()
