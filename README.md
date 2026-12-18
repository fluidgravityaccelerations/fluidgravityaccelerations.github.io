# FluidGravity Accelerations website

Static GitHub Pages site. Publish the contents of this folder at the root of the `fluidgravityaccelerations.github.io` repository. No build step is required.

## Pages

- `index.html` — home page and selected projects.
- `documents.html` — book chapters and public comments through Utterances.
- `videos.html` — YouTube series.
- `articles.html` — the FFT series entry and searchable topic inventory.
- `fft-based-algorithms.html` — a concise reading path from Python/NumPy to PyCUDA/CuPy and CUDA C++/cuFFT.
- `gerchberg-saxton-*.html` and `fftshift-modulation-note.html` — eight focused articles. Each article with a companion notebook has a “Try it in Colab” button and a notebook download.
- `computational-differential-equations.html` — numerical-methods documentation.

## FFT examples

The eight article pages link to companion notebooks in `notebooks/`. The directory also contains a phase-only GS example. The `fft/` directory contains the shared Python helper package, CUDA/PyCUDA sources, and project documentation. The Colab buttons open notebooks from the `main` branch of this website repository; no separate FFT repository is needed.

## Site files

- `styles.css`, `fft-series.css`, and `assets/` — styles, logo, figures, and favicon.
- `chapter01_a_first_cuda_program.pdf` and `documents/` — downloadable chapter material.
- `articles.csv` — editable legacy topic inventory.
- `downloads/` — source and example packages.

## Comments

Utterances is configured on `documents.html` through GitHub Issues. Visitors do not install Utterances; they use the embedded comments widget.
