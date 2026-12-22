from pathlib import Path
import re,hashlib,json,csv,urllib.parse
d=json.load(open('../Derivations/data/files.json'))
for k,x in d.items():
 x['stored']=str(Path('../Derivations',x['stored'])) if not x['stored'].startswith('../') else x['stored']
def add(p,t,direct=False):
 if not p.is_file() or p.suffix.lower() not in ['.md','.lean','.tex','.pdf']:return
 p=p.resolve()
 if p.is_relative_to(Path.cwd()):return
 data=p.read_bytes();sha=hashlib.sha256(data).hexdigest();key=sha[:12]+p.suffix.lower()
 if key not in d:
  if p.suffix=='.pdf':dest=p
  else:
   dest=Path('sources',key);dest.write_bytes(data)
  h=re.search(r'^# (.+)',data.decode(),re.M) if p.suffix!='.pdf' else None
  d[key]=dict(paths=[],turns=[],direct=[],title=(h[1][:130] if h else p.parent.name+' / '+p.name),sha=sha,bytes=len(data),stored=str(dest))
 x=d[key];assert x['sha']==sha
 for f,v in [('paths',str(p)),('turns',t)]+([('direct',t)] if direct else []):
  if v not in x[f]:x[f].append(v)
links={};models={}
for k in 'JOCBPX':
 for i,t in enumerate(json.load(open('data/'+k+'.json')),1):
  code=k+str(i).zfill(3)
  for r in t:
   for label,link in re.findall(r'\[([^\]\n]*)\]\(<?(/Users/will/[^)>\n]+)>?\)',r['text']):
    p=Path(urllib.parse.unquote(link.split('#')[0]));s=str(p)
    z=links.setdefault(s,dict(turns=[],label=label,exists=p.is_file(),type=p.suffix))
    if code not in z['turns']:z['turns'].append(code)
    if p.is_file() and p.suffix.lower() in ('.html','.htm','.glb','.gltf','.obj','.mp4','.mov','.webm','.gif','.nb','.ipynb'):
     models[s]=z
    add(p,code,True)
    if p.suffix.lower() in ['.lean','.html','.md','.tex','.pdf']:
     for name in ['Report.md','REPORT.md','README.md','Probe.lean']:add(p.parent/name,code)
base='location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked'
for t,folder in [('O062',base),('O063',base+'/directions'),('O064',base+'/directions/joint'),('P039','continuation-readout/finite-reach'),('P040','continuation-readout/closure-verdict'),('P041','continuation-readout/whole-theory')]+[('C0'+str(i+36),'/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/'+s) for i,s in enumerate(['crossing-composition','boundary-mediation','junction-condensation','coherent-erasure'])]:
 for p in Path('../..',folder).iterdir():add(p,t)
# Follow evidence-bearing siblings only in the specific study folders cited by these transcripts.
for f,z in links.items():
 p=Path(f)
 if p.suffix.lower() not in ('.md','.lean','.tex','.html','.pdf','.log','.py'):continue
 if not p.is_file() or p.parent==Path('../..').resolve() or len(p.parts)<7:continue
 for a in p.parent.iterdir():
  if a.suffix.lower() in ('.md','.tex','.lean') and a.stat().st_size < 3000000:
   for t in z['turns']:add(a,t)
for name,x in [('files',d),('links',links),('models',models)]:Path('data/'+name+'.json').write_text(json.dumps(x,ensure_ascii=False))
print('files',len(d),'links',len(links),'models',len(models))
with open('Models.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['turns','type','title','path'])
 for k,v in models.items():w.writerow([' '.join(v['turns']),v['type'],v['label'],k])
