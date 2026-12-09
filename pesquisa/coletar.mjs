import gplay from 'google-play-scraper';
import store from 'app-store-scraper';
import fs from 'fs';
const play = {
  rosario_it: 'app.rosario.it', cancaonova: 'com.cancaonova.liturgia', danoa: 'danoasoftware.daily_liturgy',
  avemaria: 'tepteev.ihar.biblia_ave_maria.AOUNVFLAKOECSYLY', pocketterco: 'com.edsonteco.pocketterco',
  ibreviary: 'com.netguru.ibreviary', oracaoplay: 'org.carmelitasmensageiros.benfeitor', evangelizo: 'org.evangelizo',
  hozana: 'com.hozana.rosario', missal: 'com.fasabeteam.misal',
};
const ios = {
  pocketterco: 460726832, hallow: 1405323394, danoa: 1558173003, avemaria_estudo: 990217358, oracaoplay: 1436660924,
  vk_catolico: 1035140621, capela: 6741879870, iliturgia: 366297822, cancaonova: 914272972, oremus: 6569225353,
  devocionario: 6450877370, cathoplus: 6755986634,
};
const MAX = 3000;
async function pull(appId, sort) {
  let all = [], token;
  while (all.length < MAX) {
    const r = await gplay.reviews({ appId, lang: 'pt', country: 'br', sort, num: 150, paginate: true, nextPaginationToken: token });
    all.push(...r.data); token = r.nextPaginationToken;
    if (!token || !r.data.length) break;
  }
  return all;
}
for (const [k, id] of Object.entries(play)) {
  const f = `data/play_${k}.json`; if (fs.existsSync(f)) continue;
  try {
    const d = await gplay.app({ appId: id, lang: 'pt', country: 'br' });
    const map = new Map();
    for (const r of [...await pull(id, gplay.sort.HELPFULNESS), ...await pull(id, gplay.sort.NEWEST)])
      map.set(r.id, { score: r.score, text: r.text, thumbs: r.thumbsUp, date: r.date, version: r.version, reply: r.replyText ? 1 : 0 });
    const reviews = [...map.values()].filter(r => r.text && r.text.length > 15);
    fs.writeFileSync(f, JSON.stringify({ key: 'play_' + k, id, title: d.title, installs: d.maxInstalls, score: d.score, ratings: d.ratings, histogram: d.histogram, free: d.free, offersIAP: d.offersIAP, iapRange: d.IAPRange, adSupported: d.adSupported, containsAds: d.containsAds, genre: d.genre, updated: d.updated, version: d.version, developer: d.developer, summary: d.summary, description: d.description, recentChanges: d.recentChanges, reviews }, null, 1));
    console.log('play', k, reviews.length);
  } catch (e) { console.log('play', k, 'ERR', e.message); }
}
for (const [k, id] of Object.entries(ios)) {
  const f = `data/ios_${k}.json`; if (fs.existsSync(f)) continue;
  try {
    const d = await store.app({ id, country: 'br', ratings: true });
    const map = new Map();
    for (const sort of [store.sort.HELPFUL, store.sort.RECENT])
      for (let page = 1; page <= 10; page++) {
        let r; try { r = await store.reviews({ id, country: 'br', sort, page }); } catch { break; }
        if (!r.length) break;
        for (const x of r) map.set(x.id, { score: x.score, text: (x.title ? x.title + '. ' : '') + x.text, thumbs: 0, date: x.updated, version: x.version, reply: 0 });
      }
    const reviews = [...map.values()].filter(r => r.text && r.text.length > 15);
    fs.writeFileSync(f, JSON.stringify({ key: 'ios_' + k, id, title: d.title, installs: null, score: d.score, ratings: d.reviews, histogram: d.histogram, free: d.free, offersIAP: null, iapRange: null, containsAds: null, genre: d.primaryGenre, updated: d.updated, version: d.version, developer: d.developer, description: d.description, recentChanges: d.releaseNotes, reviews }, null, 1));
    console.log('ios', k, reviews.length);
  } catch (e) { console.log('ios', k, 'ERR', e.message); }
}
