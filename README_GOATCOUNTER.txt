GOATCOUNTER — FLUIDGRAVITY POST VISITS

1. Copy the eight HTML files and the assets folder into the root of your local
   SITE repository, retaining directory structure. Merge assets; do not delete
   existing images or other files. Commit and Push origin in GitHub Desktop.
2. In https://fluidgravityaccelerations.goatcounter.com/ enable the setting
   "Allow adding visitor counts on your website" if it is not already enabled.
3. Open an actual published post to register its first visit. The dashboard
   should show that post's pathname. The public counter can lag behind because
   GoatCounter caches these counts for up to four hours.

The counter appears below the post tags. Each pathname gets its own count;
query strings and fragments do not create extra post entries. By default,
GoatCounter groups repeated loads during a session rather than treating every
reload as a new visit. The service settings control this behaviour.

Counting starts when this integration is published; previous visits are not
reconstructed. HTML opened from disk and localhost previews do not send visits.
If the service is blocked, the public-count setting is disabled or no count is
yet available, the number stays as a dash; no fictional zero is displayed.
No password, private API token or local-browser counter is used.

This update preserves the revised first GS post, its theory/implementation
structure and the four-panel figure reference. It does not replace Articles,
Documents, the FFT landing page, notebook files or figure images.

Reusable for a future post: add the same data-post-visits paragraph and include
assets/post-visits.css and assets/post-visits.js. The script uses the current
pathname automatically. Do not include an additional GoatCounter tracker.

Documentation:
https://www.goatcounter.com/help/visitor-counter
https://www.goatcounter.com/help/sessions
