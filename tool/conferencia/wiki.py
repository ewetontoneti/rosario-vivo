import sys,json,urllib.request,urllib.parse
import time
def get(u):
    for i in range(6):
        try: return _get(u)
        except Exception as e:
            time.sleep(4*(i+1))
    raise
def _get(u):
    time.sleep(1.2)
    r=urllib.request.Request(u,headers={'User-Agent':'conferencia-santos/1.0 (verificacao de conteudo)'})
    return json.load(urllib.request.urlopen(r,timeout=30))
def search(q,lang='fr'):
    d=get(f'https://{lang}.wikipedia.org/w/api.php?action=query&list=search&srsearch={urllib.parse.quote(q)}&srlimit=1&format=json')
    h=d['query']['search']
    return h[0]['title'] if h else None
def extract(t,lang='fr',n=1800):
    d=get(f'https://{lang}.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&exintro=1&titles={urllib.parse.quote(t)}&format=json&redirects=1')
    p=list(d['query']['pages'].values())[0]
    return p.get('extract','')[:n]
if __name__=='__main__':
    for q in sys.argv[1:]:
        t=search(q); print('###',q,'->',t); print(extract(t)); print()

def extract_full(t, lang='fr', n=60000):
    d = get(f'https://{lang}.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&titles={urllib.parse.quote(t)}&format=json&redirects=1')
    p = list(d['query']['pages'].values())[0]
    return p.get('extract', '')[:n]
