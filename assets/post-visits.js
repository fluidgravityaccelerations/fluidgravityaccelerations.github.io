
/* GoatCounter integration for FluidGravity post pages. No API key is needed. */
(() => {
  'use strict';
  const panel = document.querySelector('[data-post-visits]');
  if (!panel || panel.dataset.initialized === 'true') return;
  panel.dataset.initialized = 'true';
  const value = panel.querySelector('[data-post-visits-value]');
  const host = window.location.hostname.toLowerCase();
  // Opening downloaded HTML or a local preview must not create real visits.
  if (!/^https?:$/.test(window.location.protocol) ||
      host === 'localhost' || host.endsWith('.localhost') ||
      host === '127.0.0.1' || host === '[::1]' || host === '::1') {
    panel.hidden = true;
    return;
  }

  const account = 'https://fluidgravityaccelerations.goatcounter.com';
  // Ignore query strings and fragments: campaign links belong to the same post.
  const path = window.location.pathname;
  const url = account + '/counter/' + encodeURIComponent(path) + '.json';
  let reading = false;

  function unavailable() {
    value.textContent = '—';
    panel.title = 'Visit count is temporarily unavailable.';
  }

  async function readCount(attempt = 0) {
    if (reading) return;
    reading = true;
    const controller = new AbortController();
    const timer = window.setTimeout(() => controller.abort(), 8000);
    try {
      const response = await fetch(url, {signal: controller.signal, credentials: 'omit'});
      // The first tracked visit may not have been processed when the count is read.
      if (response.status === 404 && attempt < 2) {
        window.setTimeout(() => readCount(attempt + 1), 1500 * (attempt + 1));
        return;
      }
      if (!response.ok) throw new Error('Public count unavailable');
      const data = await response.json();
      const count = data.count;
      // GoatCounter returns a formatted string. Never invent zero on failure.
      if (typeof count === 'number' && Number.isFinite(count) && count >= 0) {
        value.textContent = count.toLocaleString();
      } else if (typeof count === 'string' && /^\d[\d\s,.\u00a0\u202f]*$/.test(count)) {
        value.textContent = count;
      } else {
        throw new Error('Invalid public count');
      }
      panel.title = 'Visits recorded for this post by GoatCounter.';
    } catch (error) {
      unavailable();
    } finally {
      window.clearTimeout(timer);
      reading = false;
    }
  }

  const existing = document.querySelector('script[data-goatcounter]');
  if (existing) {
    // Do not register a second tracker if one was already added to the page.
    window.setTimeout(() => readCount(), 1000);
    return;
  }
  const tracker = document.createElement('script');
  tracker.async = true;
  tracker.src = 'https://gc.zgo.at/count.js';
  tracker.setAttribute('data-goatcounter', account + '/count');
  tracker.setAttribute('data-goatcounter-settings', JSON.stringify({path: path, no_events: true}));
  tracker.addEventListener('load', () => window.setTimeout(() => readCount(), 1000));
  tracker.addEventListener('error', unavailable);
  document.head.appendChild(tracker);
})();
