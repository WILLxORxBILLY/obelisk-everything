"""Recheck every distinct study archive. Compare Lean entries by SHA-256 with the two study editions and reference sources."""
import csv,hashlib,zipfile,json,os
from pathlib import Path
from collections import Counter
os.chdir(Path(__file__).resolve().parent)
sha=lambda b:hashlib.sha256(b).hexdigest()
hashes={x.split('  ')[0] for x in Path('../Obeliskal-Theory/SHA256SUMS').read_text().splitlines()}
new={w['sha256'] for g in json.load(open('plan.json')).values() for w in g.values()}
core=Path.home()/'Developer/obelisk-v6/core'
repo={sha(x.read_bytes()) for x in (core/'ObeliskV6').rglob('*.lean')}
paths=[Path(r['path']) for r in csv.DictReader(open('paths.tsv'),delimiter='\t') if r['path'].lower().endswith('.zip')]
paths+=[Path('../Obelisk-return-from-otherness.zip'), Path('sessions/Obelisk-Stress.zip')]
zips=set();n=0;ids={};counts=Counter()
with open('archive-lean.tsv','w') as f:
 t=csv.writer(f,delimiter='\t');t.writerow('zip sha256 name lean_sha256 match'.split())
 for p in paths:
  digest=sha(p.read_bytes())
  if digest in zips:continue
  zips.add(digest)
  with zipfile.ZipFile(p) as z:
   for fi in z.infolist():
    if fi.is_dir():continue
    data=z.read(fi);n+=1
    if fi.filename.endswith('.lean'):
     h=sha(data)
     source='study' if h in new else 'earlier edition' if h in hashes else 'v6 reference' if h in repo else 'unmatched'
     if source=='unmatched':print('No match',p.name,fi.filename)
     ids[h]=source;counts[source]+=1;t.writerow([p.name,digest,fi.filename,h,source])
print(len(paths),'paths',len(zips),'unique ZIPs',n,'direct members fully read and CRC checked')
print(sum(counts.values()),'Lean entries',dict(counts),len(ids),'distinct',dict(Counter(ids.values())))
