/* Public per-post count; independent from the standard tracking script. */
(() => {
  'use strict';
  const panel = document.querySelector('[data-post-visits]');
  if (!panel || panel.dataset.initialized === 'true') return;
  panel.dataset.initialized = 'true';
  const host = location.hostname.toLowerCase();
  if (!/^https?:$/.test(location.protocol) || ['localhost', '127.0.0.1', '[::1]'].includes(host)) {
    panel.hidden = true;
    return;
  }
  const value = panel.querySelector('[data-post-visits-value]');
  const fallback = panel.querySelector('[data-count-fallback]');
  const badge = panel.querySelector('[data-count-badge]');
  const note = panel.querySelector('[data-count-note]');
  const path = panel.dataset.counterPath || location.pathname;
  const endpoint = 'https://fluidgravityaccelerations.goatcounter.com/counter/' + encodeURIComponent(path) + '.json';
  let badgeFailed = false;
  const failure = message => {
    panel.dataset.countState = 'fallback';
    panel.title = message + (badgeFailed ? '' : ' The SVG counter fallback is available.');
    // A working SVG count is still useful when the JSON request is blocked.
    // Show troubleshooting only when the image fallback also fails.
    note.hidden = !badgeFailed;
    note.textContent = 'Counter help';
    fallback.hidden = badgeFailed;
    value.hidden = !badgeFailed;
    if (badgeFailed) value.textContent = 'Unavailable';
  };
  badge.addEventListener('error', () => {
    badgeFailed = true;
    // Do not replace a successfully obtained numeric count with an image error.
    if (panel.dataset.countState !== 'ready') {
      fallback.hidden = true;
      failure('Both public count methods failed. Open Counter help for the exact path and response.');
    }
  });
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 8000);
  fetch(endpoint, {signal: controller.signal, credentials: 'omit'})
    .then(async response => {
      if (!response.ok) throw new Error('Public count returned HTTP ' + response.status);
      const data = await response.json();
      // Preserve the server's formatted count and genuine zero; never invent a value.
      if (typeof data.count !== 'string' || !/^\d[\d\s,.\u00a0\u202f]*$/.test(data.count)) {
        throw new Error('Public count response has no valid count field');
      }
      value.textContent = data.count;
      value.hidden = false;
      fallback.hidden = true;
      note.hidden = true;
      panel.dataset.countState = 'ready';
      panel.title = 'Public GoatCounter count for ' + path + '; the public counter image may be cached by GoatCounter for up to four hours.';
    })
    .catch(error => failure(error.name === 'AbortError' ? 'Public count timed out.' : error.message))
    .finally(() => clearTimeout(timer));
})();
