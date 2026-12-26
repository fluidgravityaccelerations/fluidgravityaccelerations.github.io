/* Public per-post count. Show the real JSON count or an explicit unavailable state. */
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
  const note = panel.querySelector('[data-count-note]');
  const path = panel.dataset.counterPath || location.pathname;
  const endpoint = 'https://fluidgravityaccelerations.goatcounter.com/counter/' + encodeURIComponent(path) + '.json';
  const fail = message => {
    panel.dataset.countState = 'unavailable';
    panel.title = message + ' Use Counter help to inspect the public response and path.';
    value.textContent = 'Unavailable';
    value.hidden = false;
    fallback.hidden = true;
    note.hidden = false;
    note.textContent = 'Counter help';
  };
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 8000);
  fetch(endpoint + '?_=' + Date.now(), {signal: controller.signal, credentials: 'omit', cache: 'no-store'})
    .then(async response => {
      if (!response.ok) throw new Error('Public count returned HTTP ' + response.status);
      const data = await response.json();
      const count = data.count;
      const valid = (typeof count === 'string' && /^\d[\d\s,.\u00a0\u202f]*$/.test(count)) ||
                    (typeof count === 'number' && Number.isSafeInteger(count) && count >= 0);
      if (!valid) throw new Error('Public count response has no valid count field');
      value.textContent = String(count);
      value.hidden = false;
      fallback.hidden = true;
      note.hidden = true;
      panel.dataset.countState = 'ready';
      panel.title = 'Public GoatCounter count for ' + path + '; GoatCounter may cache public counts for up to four hours.';
    })
    .catch(error => fail(error.name === 'AbortError' ? 'Public count timed out.' : error.message))
    .finally(() => clearTimeout(timer));
})();
