"""Read-only MediaWiki acquisition; preserves exact API response bytes (gzip storage).
From repository root: python path/to/acquire.py search|meta|html.
meta reads acquisition-plan.json; html takes revision metadata from the responses.
Existing captures are never refetched. API search ranks are convenience sampling only.
"""
import datetime as dt, gzip, hashlib, json, sys, time, urllib.parse as up, urllib.request as ur
from pathlib import Path
D=Path(__file__).resolve().parent
Q=['Pluto "ninth planet"','Pluto "9th planet"','Pluto "former planet"','Pluto reclassification planet','Pluto "ninth planet"']
API='https://en.wikipedia.org/w/api.php'
def capture(name,params):
    path=D/'raw'/f'{name}.json.gz'; path.parent.mkdir(exist_ok=True)
    if path.exists(): return json.loads(gzip.decompress(path.read_bytes()))
    url=API+'?'+up.urlencode(dict(format='json',formatversion=2,**params)); t=dt.datetime.now(dt.timezone.utc).isoformat()
    with ur.urlopen(ur.Request(url,headers={'User-Agent':'ObeliskHistoricalRevisionResearch/1.0 (read-only public-source verification; https://github.com/WILLxORxBILLY)'}), timeout=18) as response: body=response.read()
    obj=json.loads(body)
    if 'error' in obj: raise RuntimeError(obj['error'])
    path.write_bytes(gzip.compress(body,mtime=0));
    with (D/'receipts.jsonl').open('a') as f: f.write(json.dumps(dict(file='raw/'+path.name,url=url,retrieved_utc=t,raw_sha256=hashlib.sha256(body).hexdigest(),raw_bytes=len(body)))+'\n')
    time.sleep(.2); return obj
if __name__=='__main__':
    if sys.argv[1]=='search':
        for n,q in enumerate(Q):
            obj=capture(f'search{n}',dict(action='query',list='search',srsearch=q,srnamespace=1 if n==4 else 0,srlimit=35,srprop=''))
            print(n,[r['title'] for r in obj['query']['search']],flush=True)
    else:
        for i,item in enumerate(json.loads((D/'acquisition-plan.json').read_text()),1):
            if sys.argv[1]=='meta':
                result=capture(f'meta{i:02}',dict(action='query',titles=item['title'],prop='revisions',rvprop='ids|sha1|timestamp',rvstart=item['cutoff'],rvlimit=1))
                print(i,result['query']['pages'][0].get('revisions'),flush=True)
            elif sys.argv[1]=='html':
                pg=json.loads(gzip.decompress((D/'raw'/f'meta{i:02}.json.gz').read_bytes()))['query']['pages'][0]
                if 'revisions' not in pg: continue
                result=capture(f'html{i:02}',dict(action='parse',oldid=pg['revisions'][0]['revid'],prop='text|revid',disableeditsection='1',disabletoc='1'))['parse'];print(i,result['title'],flush=True)
