// Birdhouse, watch size. The app is the house; each thought is a bird.
// Nothing happens unless you tap. Birds stay in this browser for now (localStorage);
// later they go to fcad's notes/ folder on your own computer.

const BIRDS = 'birdhouse.birds';   // the kept thoughts
const DRAFT = 'birdhouse.draft';   // what you are typing, so a reload never loses it

const house = document.querySelector('#house');
const write = document.querySelector('#write');
const birds = document.querySelector('#birds');
const list = document.querySelector('#bird-list');
const thought = document.querySelector('#thought');
const count = document.querySelector('#count');

function load(key, fallback) {
  try { return JSON.parse(localStorage.getItem(key)) ?? fallback; } catch { return fallback; }
}

function save(key, value) {
  try { localStorage.setItem(key, JSON.stringify(value)); } catch { /* private window: keep going */ }
}

// Show one screen, hide the others.
function show(screen) {
  for (const each of document.querySelectorAll('.screen')) each.hidden = each !== screen;
}

function showCount() {
  const n = load(BIRDS, []).length;
  count.textContent = n === 0 ? 'No birds inside' : n === 1 ? '1 bird inside' : `${n} birds inside`;
}

document.querySelector('#new-bird').addEventListener('click', () => {
  thought.value = load(DRAFT, '');
  show(write);
  thought.focus();
});

thought.addEventListener('input', () => save(DRAFT, thought.value));

document.querySelector('#back').addEventListener('click', () => show(house));   // the draft stays

document.querySelector('#keep').addEventListener('click', () => {
  const text = thought.value.trim();
  if (!text) { thought.focus(); return; }   // an empty bird is not kept
  save(BIRDS, [...load(BIRDS, []), { text, when: new Date().toISOString() }]);
  save(DRAFT, '');
  thought.value = '';
  showCount();
  show(house);
});

// See birds: newest first. Text is set as text, never as HTML.
document.querySelector('#see-birds').addEventListener('click', () => {
  const kept = load(BIRDS, []).slice().reverse();
  list.replaceChildren(...kept.map(bird => {
    const item = document.createElement('li');
    const when = document.createElement('time');
    item.className = 'bird';
    when.dateTime = bird.when;
    when.textContent = new Date(bird.when).toLocaleString([], { dateStyle: 'short', timeStyle: 'short' });
    item.append(when, bird.text);
    return item;
  }));
  if (kept.length === 0) list.innerHTML = '<li class="bird">No birds yet.</li>';
  show(birds);
});

document.querySelector('#birds-back').addEventListener('click', () => show(house));

showCount();
