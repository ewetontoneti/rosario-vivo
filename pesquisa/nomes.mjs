import gplay from 'google-play-scraper';
import store from 'app-store-scraper';
const nomes = process.argv.slice(2);
const norm = s => s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
for (const n of nomes) {
  let p = [], i = [];
  try { p = await gplay.search({ term: n, lang: 'pt', country: 'br', num: 20 }); } catch {}
  try { i = await store.search({ term: n, country: 'br', num: 20 }); } catch {}
  const hit = a => norm(a.title).includes(norm(n));
  const ph = p.filter(hit).map(a => a.title).slice(0, 3), ih = i.filter(hit).map(a => a.title).slice(0, 3);
  console.log(`${n} | Play: ${ph.length ? ph.join(' ; ') : '—'} | iPhone: ${ih.length ? ih.join(' ; ') : '—'}`);
}
