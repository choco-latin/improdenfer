const burger = document.querySelector('.burger');
burger.addEventListener('click', () => {
  const open = document.body.classList.toggle('menu-open');
  burger.setAttribute('aria-expanded', open);
});
document.querySelectorAll('.nav a').forEach(a =>
  a.addEventListener('click', () => document.body.classList.remove('menu-open')));

const load = document.querySelector('.insta-load');
if (load) load.addEventListener('click', () => {
  const s = document.createElement('script');
  s.src = 'https://www.instagram.com/embed.js';
  document.body.appendChild(s);
  load.parentElement.classList.add('loaded');
});
