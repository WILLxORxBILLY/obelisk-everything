from common import *
import subprocess,gzip
hist={r['source']:r for r in read(B/'sources.csv')}
pdf={x['source']:int(x['pages']) for x in read(B/'pdfs.csv')}
out=[]
for path in sorted(source_set()):
 p=str(path);old=hist.get(p,{}).get('sha256','')
 if not path.is_file():
  print('unavailable',p);out.append(dict(source=p,unit='unavailable',extent='',sha256='',prior_sha256=old,comparison='catalogue retained'));continue
 h=hashlib.sha256();size=0;last=b''
 with path.open('rb') as f:
  for b in iter(lambda:f.read(1024*1024),b''):h.update(b);size+=b.count(b'\n');last=b[-1:]
 size+=int(last!=b'\n' and bool(last));unit='line'
 if path.suffix=='.pdf':
  unit='page'
  if p in pdf and old==h.hexdigest():size=pdf[p]
  else:
   import pypdf
   try:size=len(pypdf.PdfReader(p).pages)
   except Exception:size=1;unit='document'
 if path.suffix in ('.gz','.zst') and '.jsonl.' in p:
  z=subprocess.Popen(['zstd','-qdc',p],stdout=subprocess.PIPE) if path.suffix=='.zst' else None
  with z.stdout if z else gzip.open(p,'rb') as f:size=sum(1 for l in f)
  if z: assert not z.wait()
  unit='decoded line'
 v=h.hexdigest()
 out.append(dict(source=p,unit=unit,extent=size,sha256=v,prior_sha256=old,comparison=('same' if v==old else 'changed') if old else 'new checksum'))
for url in sorted({r[k] for r in L for k in ['source','companion'] if r[k].startswith('https:')}):
 out.append(dict(source=url,unit='remote URL',extent='',sha256='',prior_sha256='',comparison='historical reference'))
save('sources.csv',out)
print(collections.Counter(x['unit'] for x in out),collections.Counter(x['comparison']for x in out))
