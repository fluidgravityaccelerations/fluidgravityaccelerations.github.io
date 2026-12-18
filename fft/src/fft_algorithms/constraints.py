"""Small, backend-independent constraint helpers."""
import numpy as np


def impose_amplitude(field, target_amplitude, eps=1.0e-12):
    """Replace a complex field's amplitude while retaining its phase."""
    magnitude = np.abs(field)
    phase = np.divide(field, magnitude, out=np.ones_like(field), where=magnitude > eps)
    return target_amplitude * phase


def project_amplitude(field, target_amplitude, eps=1.0e-12):
    """In-place-compatible alias returning an amplitude-projected array."""
    return impose_amplitude(field, target_amplitude, eps)
