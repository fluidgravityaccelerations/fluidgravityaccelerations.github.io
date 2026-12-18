# FluidGravity Accelerations website

Static GitHub Pages site. Publish the contents of this folder at the root of the `fluidgravityaccelerations.github.io` repository. No build step is required.

## Pages

- `index.html` — home page and research themes.
- `documents.html` — book chapters and public comments through Utterances.
- `videos.html` — YouTube series.
- `articles.html` — current article list and searchable legacy topic inventory.
- `fft-based-algorithms.html` — a three-step reading path: Python/NumPy, PyCUDA/CuPy, and CUDA C++/cuFFT.
- `gerchberg-saxton-phase-retrieval.html`, `gerchberg-saxton-pycuda.html`, and `gerchberg-saxton-cufft-thrust.html` — the current Gerchberg–Saxton articles.
- `computational-differential-equations.html` — numerical-methods documentation.

## Code and assets

- `styles.css`, `fft-series.css`, and `assets/` — site styles, figures, logo, and favicon.
- `documents/chapter01_a_first_cuda_program.pdf` — downloadable chapter PDF.
- `articles.csv` — legacy topic inventory.
- `notebooks/` — companion and supplementary notebooks; the three current articles link to the Python, PyCUDA, and CUDA C++ examples.
- `fft/` — shared Python helpers and CUDA/PyCUDA sources.

The Colab buttons in the current Gerchberg–Saxton articles open notebooks stored in this site repository.

## Comments

Utterances is configured on `documents.html` through GitHub Issues. Visitors use the embedded comments widget; the site owner installs the app once for the repository.
