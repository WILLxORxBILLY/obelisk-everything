from pathlib import Path
import json,hashlib,zipfile,collections,csv,re
def load(x):return json.load(open(x+'.json'))
docs=load('../Corpus/data/files');media=load('../Corpus/data/media');refs=load('data/refs')
out=Path('recovered');out.mkdir(exist_ok=True)
seen={d['sha']:d['stored'] for d in docs.values()}
for p in list(media)+list(refs):
 if Path(p).suffix.lower() not in {'.md','.tex','.lean','.pdf','.html','.glb','.svg','.png'} or not Path(p).is_file():continue
 seen[hashlib.sha256(Path(p).read_bytes()).hexdigest()]=p
rows=[]
for sh,(p,n,e,b) in load('data/bundles').items():
 a=seen.get(sh); tag='same bytes on disk' if a else 'archive'
 if not a and e in ('.md','.lean','.tex','.pdf','.glb','.svg'):
  with zipfile.ZipFile(p) as z:raw=z.read(n)
  assert hashlib.sha256(raw).hexdigest()==sh
  dest=out/(sh[:16]+e)
  if e=='.svg' and re.search(b'(?i)script|foreignObject|onload=',raw):continue
  dest.write_bytes(raw);a=str(dest)
 rows.append([' '.join(refs[p]),tag,p,n,e,b,sh,a or ''])
for p in refs:
 if p not in media and Path(p).suffix in ['.html','.glb','.png','.svg','.pdf']:
  media[p]=dict(turns=refs[p],label=Path(p).stem,type=Path(p).suffix)
with open('Recovered.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow('turns origin archive member extension bytes sha256 file'.split());w.writerows(rows)
print(collections.Counter((r[1],r[4]) for r in rows));print('media',len(media))
Path('data/media.json').write_text(json.dumps(media))
