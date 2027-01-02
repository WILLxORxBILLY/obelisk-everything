exec(open('recover.py').read().split('def run(z)')[0])
import time,urllib.request as u
def go(z):
 h=z['blob'];a=next(r for r in rows if r['sha']==h)
 out=P('packets')/h
 if out.exists():return
 b=P(str(out)+'.tmp')
 for i in range(6):
  try:
   url=sp.check_output(['gh','api','repos/'+a['repo']+'/contents/'+a['path']+'?ref='+a['commit'],'--jq','.download_url'],timeout=30).decode().strip()
   assert url.startswith('https://raw.githubusercontent.com/')
   while True:
    n=b.stat().st_size if b.exists() else 0
    with u.urlopen(u.Request(url,headers={'Range':f'bytes={n}-{n+7999999}'}),timeout=60) as resp:
     print(h[:6],n,resp.status,resp.headers.get('Content-Range'),flush=True)
     if resp.status==206:assert resp.headers['Content-Range'].startswith('bytes '+str(n)+'-')
     with b.open('ab' if resp.status==206 else 'wb') as f:
      while x:=resp.read(262144):f.write(x)
    if b.stat().st_size==int(dict(x.split() for x in open('sizes.txt'))[h]):break
    if resp.status!=206:break
   if hashlib.sha1(b'blob '+str(b.stat().st_size).encode()+b'\0'+b.read_bytes()).hexdigest()==h:
    b.rename(out);print(h,'OK',flush=True);return
  except Exception as e:print(h[:6],type(e).__name__,getattr(e,'code',''),flush=True);time.sleep(1)
with concurrent.futures.ThreadPoolExecutor(2) as pool:list(pool.map(go,[x for x in csv.DictReader((old/'HistoricalPackets.csv').open()) if x['valid']=='0' and not x['blob'].startswith('03c')]))
