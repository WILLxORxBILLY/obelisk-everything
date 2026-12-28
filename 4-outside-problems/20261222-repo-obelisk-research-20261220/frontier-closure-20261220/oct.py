import sys,tarfile,gzip,os,collections,hashlib,io,zipfile,time,json
from pathlib import Path as P
name=sys.argv[1];start=time.time()
hits=[b'REMAINING-SCOPE.md',b'REMAINING-SCOPE.json',b'build_remaining_research_scope',b'OPEN-ITEMS.md',b'obelisk-reconciliation-20261013',b'obelisk-reconciliation-handoff-20261013',b'548a48488369dd3a929c9d42f3df7f9a3f34175038ae5cdeaeefef7cc8587a88',b'O01. What this closeout',b'O01 \xe2\x80\x94 What this closeout']
stats=collections.Counter()
with tarfile.open(mode='r|',fileobj=sys.stdin.buffer,bufsize=1048576) as arc,open(name+'-hits.jsonl','w') as F:
 for x in arc:
  if not x.isfile():continue
  stats['files']+=1
  f=arc.extractfile(x);g=gzip.GzipFile(fileobj=f) if x.name.endswith('.gz') and not P(x.name).name.startswith('._') else f
  if g is not f:stats['gzip']+=1
  kinds=set();h=hashlib.sha256();size=0;tail=b'';magic=b''
  try:
   while True:
    b=g.read(1024*1024)
    if not b:break
    if not magic:magic=b[:4]
    size+=len(b);h.update(b)
    buf=tail+b
    for k in hits:
     if k in buf:kinds.add(k.decode())
    tail=buf[-95:]
   stats['bytes']+=size
   if magic==b'PK\x03\x04':stats['zip']+=1
   if kinds or h.hexdigest()==hits[6].decode():
    print(json.dumps([x.name,size,h.hexdigest(),magic.hex(),sorted(kinds)]),file=F,flush=True);stats['hit']+=1
   if '/objects/' in x.name and x.name.endswith('.gz') and h.hexdigest()!=P(x.name).stem:stats['mismatch']+=1
  except Exception as e:
   stats['error']+=1;print('ERROR',x.name,type(e).__name__,flush=True)
  if stats['files']%10000==0:print(stats,time.time()-start,flush=True)
print('DONE',stats,time.time()-start)
