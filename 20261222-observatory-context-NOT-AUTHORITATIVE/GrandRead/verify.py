from page import *
import json,re,collections
data=json.load(open('corpus.json'))
data.update(json.load(open('downloads/extra.json')))
data.update(json.load(open("downloads/extended.json")))
def verify(k):
 src=Path(f'notes/{k}.md')
 if not src.exists():return None
 s=src.read_text();errors=[];count=0
 for key in [k]+(['add'+k]if Path('history/add'+k).exists()else []):
  a=pages(key);count+=len(a);words=[digest(x)for x in a]
  if not all(w in s for w in words):errors.append('codes '+','.join(str(i)for i,w in enumerate(words,1)if w not in s))
  for i,w in enumerate(words,1):
   prefix=f'reads/{key}-{i}';ok=lambda p:Path(p).exists()and Path(p).read_text()==w
   if not(ok(prefix)or(ok(prefix+'-1')and ok(prefix+'-2'))):errors.append('missing page '+str(i))
 return dict(id=k,pages=count,words=len(s.split()),errors=errors,sha=hashlib.sha256(s.encode()).hexdigest())
if __name__=='__main__':
 a=[verify(k)for k in data];print('written',sum(bool(x)for x in a),'pages',sum(x['pages']for x in a if x));print('next',[k for k,r in zip(data,a)if not r][:9])
 for x in a:
  if x and x['errors']:print(x['id'],x['errors'][:3])
 Path('coverage.json').write_text(json.dumps([x for x in a if x],indent=1))
