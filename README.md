# FluidGravity Accelerations website

Static GitHub Pages site. Publish the contents of this folder at the root of the `fluidgravityaccelerations.github.io` repository. No build step is required.

## Pages

- `index.html` — home page and selected project repositories.
- `documents.html` — book chapters and public comments through Utterances.
- `videos.html` — YouTube series.
- `articles.html` — article topics and editorial shortlist.
- `fft-based-algorithms.html` — six Colab and download links for the FFT notebooks.
- `computational-differential-equations.html` — numerical-methods documentation.

## Assets and code

- `styles.css` and `assets/` — site styling, logo, and favicon.
- `documents/chapter01_a_first_cuda_program.pdf` — downloadable chapter PDF.
- `articles.csv` — editable article-topic inventory; no external source links.
- `fft/` — six FFT notebooks, their shared Python helper package, and CUDA/PyCUDA sources.

The FFT notebooks are stored in this site repository under `fft/`. The “Open in Colab” links point to those notebooks in the `main` branch. Their setup cells clone this same website repository and install the helper package from its `fft/` subfolder; no separate FFT repository is required. Direct notebook downloads are also available on the FFT page.

The old archive containing external legacy article links and internal migration files is not part of this public package. The current article index remains in `articles.html`, with its editable topic inventory in `articles.csv`.

## Utterances

The comments widget on `documents.html` uses GitHub Issues through Utterances. Visitors do not install Utterances; the site owner installs the app once for the website repository. Commenters sign in with GitHub in the widget. Comments are public and can be moderated from the repository's Issues tab.
