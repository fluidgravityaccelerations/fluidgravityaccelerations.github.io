/* GoatCounter tracking and official embedded per-post counter. */
(() => {
  'use strict';
  const panel = document.querySelector('[data-post-visits]');
  if (!panel || panel.dataset.initialized === 'true') return;
  panel.dataset.initialized = 'true';
  const value = panel.querySelector('[data-post-visits-value]');
  const host = window.location.hostname.toLowerCase();
  if (!/^https?:$/.test(window.location.protocol) ||
      host === 'localhost' || host.endsWith('.localhost') ||
      host === '127.0.0.1' || host === '[::1]' || host === '::1') {
    panel.hidden = true;
    return;
  }

  const account = 'https://fluidgravityaccelerations.goatcounter.com';
  const path = window.location.pathname;
  const counterStyle = [
    'html,body{margin:0;padding:0;background:transparent;}',
    'div{border:0;background:transparent;color:#ffe13b;padding:0;margin:0;text-align:left;}',
    '#gcvc-for,#gcvc-by{display:none;}',
    '#gcvc-views{font:600 14px/26px system-ui,sans-serif;margin:0;padding:0;}'
  ].join('');
  const counter = document.createElement('iframe');
  counter.src = account + '/counter/' + encodeURIComponent(path) + '.html' +
    '?no_branding=1&style=' + encodeURIComponent(counterStyle);
  counter.title = 'Visits recorded for this post by GoatCounter';
  counter.width = '150';
  counter.height = '34';
  counter.style.border = '0';
  counter.style.background = 'transparent';
  counter.style.display = 'block';
  counter.style.maxWidth = '100%';
  counter.setAttribute('scrolling', 'no');
  counter.addEventListener('error', () => {
    value.textContent = '—';
    panel.title = 'The public visit counter could not be loaded.';
  });
  // Official HTML embeds are rendered directly by GoatCounter. No cross-origin
  // JSON fetch, local interpretation of the count, or fabricated zero is used.
  value.textContent = '';
  value.appendChild(counter);
  panel.title = 'GoatCounter public counts can take up to four hours to refresh.';

  if (document.querySelector('script[data-goatcounter]')) return;
  const tracker = document.createElement('script');
  tracker.async = true;
  tracker.src = 'https://gc.zgo.at/count.js';
  tracker.setAttribute('data-goatcounter', account + '/count');
  tracker.setAttribute('data-goatcounter-settings', JSON.stringify({path: path, no_events: true}));
  document.head.appendChild(tracker);
})();
