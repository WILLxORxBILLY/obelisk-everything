from pathlib import Path
import re,hashlib,json
d=json.load(open('../Foundations/data/files.json'))
for k,x in d.items():x['stored']='../Foundations/sources/'+k
Path('sources').mkdir(exist_ok=True)
def add(p,t,direct=False):
 if not p.is_file() or p.suffix.lower() not in ['.md','.lean','.tex']:return
 p=p.resolve()
 if p.is_relative_to(Path.cwd().parent):return
 data=p.read_bytes();sha=hashlib.sha256(data).hexdigest();key=sha[:12]+p.suffix.lower()
 if key not in d:
  dest=Path('sources',key);dest.write_bytes(data)
  h=re.search(r'^# (.+)',data.decode(),re.M)
  d[key]=dict(paths=[],turns=[],direct=[],title=(h[1][:130] if h else p.parent.name+' / '+p.name),sha=sha,bytes=len(data),stored=str(dest))
 x=d[key];assert x['sha']==sha
 for f,v in [('paths',str(p)),('turns',t)]+([('direct',t)] if direct else []):
  if v not in x[f]:x[f].append(v)
for k,n in zip('JOCPBX',[66,60,34,37,15,39]):
 for i,t in enumerate(json.load(open('data/'+k+'.json'))[n-1:],n):
  code=k+str(i).zfill(3)
  for r in t:
   for link in re.findall(r'\]\(<?(/Users/will/[^)>\n]+)>?\)',r['text']):
    p=Path(link.split('#')[0]);add(p,code,True)
    for a in ['README.md','REPORT.md','Report.md','Probe.lean','Rigidity.md','Switch.md']:
     add((p if p.is_dir() else p.parent)/a,code)
for t,folder in [('O061','location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access'),('P038','continuation-readout/self-trigger'),('B015','joint-successors'),('C035','/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/junction-selection')]:
 for p in Path('../..',folder).iterdir():add(p,t)
Path('data/files.json').write_text(json.dumps(d,ensure_ascii=False))
