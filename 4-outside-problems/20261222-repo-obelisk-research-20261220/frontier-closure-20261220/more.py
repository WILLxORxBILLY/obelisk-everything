from pathlib import Path as P
import gzip,json,re,hashlib,collections
base=P('/Volumes/Seagate/2026-11-03-192630.inprogress/Data/Users/founder/Developer/Obelisk_real')
a=[json.loads(x) for x in open('October-hits.jsonl')]
d=collections.defaultdict(list)
for p in (base/'catalog').glob('*.jsonl'):
 for l in p.open():
  r=json.loads(l)
  if 'sha256' in r:d[r['sha256']].append(r.get('source',''))
pat=rb'(?i)(REMAINING-SCOPE\.(?:md|json)|build_remaining_research_scope|OPEN-ITEMS.md|obelisk-reconciliation(?:-handoff)?-20261013|548a48488369dd3a929c9d42f3df7f9a3f34175038ae5cdeaeefef7cc8587a88)'
for path,size,h,mg,terms in a[128:]:
 p=base/path.split('/',1)[1]
 if not p.is_file() or not path.endswith('.gz'):continue
 b=gzip.open(p).read()
 assert hashlib.sha256(b).hexdigest()==h
 print(h[:10],size,str(d[h][:1])[:156],len(re.findall(pat,b)),','.join(terms),sep='\t',flush=True)
 for term in terms:
  m=b.find(term.encode())
  if m!=-1:
   with open('oct-targets.txt','a') as f:print(h[:10],b[max(m-60,0):m+len(term)+90].decode(errors='ignore').replace('\n',' '),file=f)
