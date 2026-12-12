GOATCOUNTER PUBLIC COUNTER FIX

Replace only assets/post-visits.js in your SITE repository with the file in
this package. Do not remove the other files in assets. No HTML or CSS files
need to be replaced. Commit and Push origin in GitHub Desktop.

After deployment, reload the post with Ctrl+F5 (Windows) so that the previous
JavaScript is not reused from browser cache.

The fix retains the same tracking endpoint and per-post path, but displays
the official GoatCounter HTML visitor counter directly in a small iframe.
It no longer uses a JavaScript fetch of the public JSON response. A numeric
zero is the actual service value, not an error and not a local fallback.

Keep the public visitor-count setting enabled. Public counts can be cached
by GoatCounter for up to four hours; a first visit in the dashboard may not
immediately appear in the public counter.

Configuration and static integration were checked locally; the published
site/account rendering must be checked after deployment. No test visits
were sent to the production account.
