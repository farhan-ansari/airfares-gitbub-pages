const filters = document.querySelector('.filters');
if (filters) {
  const cards = [...document.querySelectorAll('.card')];
  filters.hidden = false;
  filters.addEventListener('click', event => {
    const choice = event.target.closest('button');
    if (!choice) return;
    for (const button of filters.querySelectorAll('button')) {
      button.setAttribute('aria-pressed', String(button === choice));
    }
    for (const card of cards) {
      card.hidden = choice.dataset.filter !== 'All' && card.dataset.region !== choice.dataset.filter;
    }
    document.querySelector('#results').textContent = `${cards.filter(card => !card.hidden).length} destinations shown.`;
  });
}
const menu = document.querySelector('nav details');
document.addEventListener('click', event => {
  if (!menu.contains(event.target)) menu.open = false;
});
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && menu.open) {
    menu.open = false;
    menu.querySelector('summary').focus();
  }
});
