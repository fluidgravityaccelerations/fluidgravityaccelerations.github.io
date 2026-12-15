(() => {
 const candidate = new URLSearchParams(location.search).get('path') || '/gerchberg-saxton-phase-retrieval.html';
 const path = /^\/[a-zA-Z0-9_\-/]+\.html$/.test(candidate) ? candidate : '/gerchberg-saxton-phase-retrieval.html';
 const base = 'https://fluidgravityaccelerations.goatcounter.com/counter/' + encodeURIComponent(path);
 document.querySelector('#counter-path').textContent = path;
 document.querySelector('#json-link').href = base + '.json';
 document.querySelector('#html-link').href = base + '.html';
 document.querySelector('#counter-badge').src = base + '.svg?no_branding=1';
 const controller = new AbortController();
 const timer = setTimeout(() => controller.abort(), 8000);
 fetch(base + '.json', {signal:controller.signal,credentials:'omit'}).then(async response => {
   document.querySelector('#counter-status').textContent = 'Public endpoint returned HTTP ' + response.status;
   document.querySelector('#counter-response').textContent = await response.text();
 }).catch(error => {
   document.querySelector('#counter-status').textContent = 'The public response could not be read in this browser.';
   document.querySelector('#counter-response').textContent = error.name + ': ' + error.message + '\nOpen the direct response link to distinguish an endpoint error from a browser/network restriction.';
 }).finally(() => clearTimeout(timer));
})();
