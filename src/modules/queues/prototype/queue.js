'use strict';
const form = document.querySelector('#controls');
const display = document.querySelector('#display');
const view = document.querySelector('#view');
const sample = document.querySelector('#sample');
let latestRequest = 0;

function line(tag, content, className = '') {
  const node = document.createElement(tag);
  node.textContent = content;
  node.className = className;
  return node;
}

async function refresh() {
  const request = ++latestRequest;
  const mode = view.value;
  display.replaceChildren(line('h2', 'Loading queue…'));
  try {
    // The error sample deliberately requests a missing local fixture.
    const response = await fetch('fixtures/' + mode + '-' + sample.value + '.json');
    if (!response.ok) throw new Error('Queue unavailable');
    const {data} = await response.json();
    if (request !== latestRequest) return;
    if (mode === 'public') {
      display.replaceChildren(line('h2', 'Now serving'),
        line('p', data.servingTokens.join(', ') || 'No token is being served.', 'token'));
    } else if (data.token) {
      display.replaceChildren(line('h2', 'Your token'), line('p', data.token, 'token'),
        line('p', 'Queue position: ' + data.position),
        line('p', 'Estimated wait: ' + data.estimatedMinutes + ' minutes'));
    } else {
      display.replaceChildren(line('h2', 'No active queue entry'));
    }
  } catch {
    if (request === latestRequest)
      display.replaceChildren(line('h2', 'Queue unavailable'), line('p', 'Select Serving or Empty and refresh to retry.'));
  }
}
form.addEventListener('submit', event => { event.preventDefault(); refresh(); });
form.addEventListener('change', refresh);
refresh();
