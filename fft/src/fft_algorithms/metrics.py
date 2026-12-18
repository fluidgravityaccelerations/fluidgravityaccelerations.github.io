"""Error metrics shared by the CPU and GPU examples."""
import numpy as np


def relative_l2(actual, target):
    """Relative L2 distance; returns zero for two zero arrays."""
    numerator = np.linalg.norm(np.asarray(actual) - np.asarray(target))
    denominator = np.linalg.norm(target)
    return float(numerator / denominator) if denominator else float(numerator)
