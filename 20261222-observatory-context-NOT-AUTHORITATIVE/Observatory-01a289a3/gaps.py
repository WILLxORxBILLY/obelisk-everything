from review import *
import collections,hashlib
counts=collections.Counter()
for x in json.load(open('manifest.json'))['records']:
 pool={z[-1].strip()for z in rows(x['id'])};missing=[]
 if x['name'].upper()=='P VS NP':continue
 for p,n,h in x['segments']:
  if p.endswith('zst'):continue
  sh=hashlib.sha256()
  for i,l in enumerate(open(p,'rb'),1):
   if i>n:break
   sh.update(l)
   if b'"response_item"' not in l[:130] or b'"message"' not in l[:260]:continue
   a=json.loads(l)['payload']
   if a.get('role') not in ['user','assistant']:continue
   s='\n'.join(v.get('text','')for v in a.get('content',[])).split('<oai-mem-citation>')[0].strip()
   if s and s not in pool:
    counts[s[:18]]+=1;missing.append((i,s[:25]))
  assert sh.hexdigest()==h
 if missing:print(x['id'][:8],len(missing),missing[:2])
print(counts.most_common(16))
