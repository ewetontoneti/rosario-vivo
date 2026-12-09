import gplay from 'google-play-scraper';
import store from 'app-store-scraper';
import fs from 'fs';
const termos = ['liturgia diária','terço','bíblia católica','santo do dia','orações católicas','liturgia das horas','missa','novena','católico','rosário','bíblia ave maria','evangelho do dia'];
const play = new Map(), ios = new Map();
for (const t of termos) {
  try {
    const r = await gplay.search({ term: t, lang: 'pt', country: 'br', num: 30, fullDetail: false });
    for (const a of r) { const x = play.get(a.appId) || { ...a, termos: [] }; x.termos.push(t); play.set(a.appId, x); }
  } catch (e) { console.log('play', t, e.message); }
  try {
    const r = await store.search({ term: t, country: 'br', lang: 'pt', num: 30 });
    for (const a of r) { const x = ios.get(a.id) || { ...a, termos: [] }; x.termos.push(t); ios.set(a.id, x); }
  } catch (e) { console.log('ios', t, e.message); }
}
// detalhes da Play (instalações) para os que aparecem em 2+ buscas ou com nota
const det = [];
for (const [id, a] of play) {
  try { const d = await gplay.app({ appId: id, lang: 'pt', country: 'br' });
    det.push({ id, title: d.title, installs: d.maxInstalls, score: d.score, ratings: d.ratings, dev: d.developer, ads: d.adSupported, iap: d.IAPRange, updated: new Date(d.updated).toISOString().slice(0,10), termos: a.termos.length, genre: d.genre });
  } catch {}
}
det.sort((a,b)=>b.installs-a.installs);
const iosl = [...ios.values()].map(a=>({ id:a.id, appId:a.appId, title:a.title, score:a.score, reviews:a.reviews, dev:a.developer, free:a.free, genre:a.primaryGenre, termos:a.termos.length })).sort((a,b)=>(b.reviews||0)-(a.reviews||0));
fs.writeFileSync('descoberta.json', JSON.stringify({ play: det, ios: iosl }, null, 1));
console.log('PLAY top 30'); for (const a of det.slice(0,30)) console.log(a.installs, a.score?.toFixed(2), a.ratings, '|', a.title, '|', a.id, '|', a.dev, '| ads', a.ads, '| t', a.termos);
console.log('IOS top 25'); for (const a of iosl.slice(0,25)) console.log(a.reviews, a.score?.toFixed?.(2), '|', a.title, '|', a.id, a.appId, '|', a.dev, '| t', a.termos);
