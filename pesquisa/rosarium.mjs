import gplay from 'google-play-scraper';
import store from 'app-store-scraper';
const p = await gplay.search({ term: 'Rosarium', lang: 'pt', country: 'br', num: 30 });
for (const a of p.filter(a => /rosarium/i.test(a.title))) {
  const d = await gplay.app({ appId: a.appId, lang: 'pt', country: 'br' });
  console.log('PLAY |', d.title, '|', d.appId, '|', d.developer, '|', d.maxInstalls, 'inst | nota', d.score?.toFixed(2), '| atualizado', new Date(d.updated).toISOString().slice(0,10), '| idioma desc:', d.description.slice(0,80).replace(/\s+/g,' '));
}
for (const c of ['br','us','it']) {
  const i = await store.search({ term: 'Rosarium', country: c, num: 30 });
  for (const a of i.filter(a => /rosarium/i.test(a.title))) console.log('IOS', c, '|', a.title, '|', a.developer, '| avaliações', a.reviews, '| nota', a.score?.toFixed?.(2));
}
