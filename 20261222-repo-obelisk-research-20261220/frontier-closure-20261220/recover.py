from pathlib import Path as P
import os,csv,subprocess as sp,tarfile,hashlib,concurrent.futures
old=P('../frontier-second-pass-20261220')
rows=list(csv.DictReader((old/'AdjacentLeads.csv').open()))
def run(z):
 h=z['blob'];a=next(r for r in rows if r['sha']==h)
 base='repos/'+a['repo']+'/'
 out=P('packets')/h
 env={**os.environ,'GODEBUG':'http2client=0'}
 for path in ['contents/'+a['path']+'?ref='+a['commit'],'git/blobs/'+h]:
  if not out.exists():
   with open(str(out)+'.tmp','wb') as g:
    try:v=sp.run(['gh','api',base+path,'-H','Accept: application/vnd.github.raw+json'],env=env,stdout=g,timeout=260).returncode
    except Exception as e: print(h,str(e),flush=True);continue
   b=P(str(out)+'.tmp')
   print(h,v,b.stat().st_size,flush=True)
   if v or hashlib.sha1(b'blob '+str(b.stat().st_size).encode()+b'\0'+b.read_bytes()).hexdigest()!=h:continue
   b.rename(out)
  with tarfile.open(out,'r:gz') as t,open(str(out)+'.tsv','w') as f:
   for x in t:
    print(x.name,x.size,hashlib.sha256(t.extractfile(x).read()).hexdigest() if x.isfile() else '-',sep='\t',file=f)
  return
with concurrent.futures.ThreadPoolExecutor(3) as pool:list(pool.map(run,[x for x in csv.DictReader((old/'HistoricalPackets.csv').open()) if x['valid']=='0']))
