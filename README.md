# FluidGravity Accelerations website

Static GitHub Pages site. Upload the contents of this folder to the root of the `fluidgravityaccelerations.github.io` repository. No build step is required.

## Main content streams

- `documents.html`: technical documentation, selected chapters, and companion material.
- `videos.html`: YouTube playlist landing page; planned series are labeled as such until links are available.
- `articles.html`: searchable article-topic index and editorial shortlist.

## Other files

- `index.html`: site home and project gallery.
- `computational-differential-equations.html`: numerical-methods documentation.
- `articles.csv`: editable editorial inventory; contains no external source links.
- `editorial-plan.md`: guidance for the three content streams and future paid publications.
- `styles.css`, `assets/`: site styling and brand assets.

Before publishing, verify the GitHub repository links and add YouTube playlist URLs after the playlists are public. Future paid books and courses can be added as a separate stream when ready.

## Documents comments

The comments widget on `documents.html` uses Utterances and GitHub Issues. Commenters do not install Utterances: they sign in with GitHub in the widget, authorize the app, and then post or reply. Comments are public.

One-time setup for the site owner:

1. Confirm that `fluidgravityaccelerations/fluidgravityaccelerations.github.io` is public and that Issues are enabled under the repository's **Settings → General → Features**.
2. Open the [Utterances app on GitHub Marketplace](https://github.com/marketplace/utterances) and choose **Install**.
3. Select **Only select repositories**, then choose `fluidgravityaccelerations/fluidgravityaccelerations.github.io`. Approve the installation. For a repository owned by an organization, you need permission to install apps there.
4. Keep the widget configuration in `documents.html` pointed at this repository. It maps the discussion to the page pathname.
5. After deployment, test the widget. Utterances creates or finds the matching GitHub issue; review, reply to, or remove comments in the repository's **Issues** tab.

GitHub sign-in reduces anonymous submissions, but does not automatically classify every low-quality message. Use GitHub's issue moderation tools to handle unwanted comments.
