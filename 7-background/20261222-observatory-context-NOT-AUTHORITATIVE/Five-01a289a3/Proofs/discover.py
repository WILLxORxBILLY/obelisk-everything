from pathlib import Path
from collections import Counter,defaultdict
import json,zipfile,re,urllib.parse,hashlib,csv
links=json.load(open('../Corpus/data/links.json'))
refs=defaultdict(set)
for k in 'OJCBPX':
 for i,t in enumerate(json.load(open('data/'+k+'.json')),1):
  for z in t:
   for p in re.findall(r'/Users/will/[^\n"<>)\x60\] \t#|;,]+',z['text']):
    p=urllib.parse.unquote(re.sub(r':\d+$','',p.strip('.*}')))
    if len(p)<1000 and Path(p).is_file():refs[p].add(f'{k}{i:03}')
for p,v in links.items():
 if Path(p).is_file():refs[p].update(v['turns'])
print('paths',len(refs),Counter(Path(p).suffix.lower() for p in refs if p not in links).most_common(20))
keys={x['sha'] for x in json.load(open('../Corpus/data/files.json')).values()}
zs={};missing={};total=Counter()
for p in sorted(refs):
 if not p.endswith('.zip') or not zipfile.is_zipfile(p):continue
 with zipfile.ZipFile(p) as z:
  for u in z.infolist():
   e=Path(u.filename).suffix.lower()
   if e not in {'.md','.tex','.lean','.pdf','.html','.ipynb','.glb','.svg'} or '__MACOSX' in u.filename:continue
   total[e]+=1
   if u.file_size>20000000:continue
   sh=hashlib.sha256(z.read(u)).hexdigest()
   if sh in keys:continue
   zs.setdefault(sh,(p,u.filename,e,u.file_size))
print(total,len(zs),Counter(v[2] for v in zs.values()),sum(v[3] for v in zs.values()))
Path('data/bundles.json').write_text(json.dumps(zs))
Path('data/refs.json').write_text(json.dumps({p:sorted(v) for p,v in refs.items()}))
