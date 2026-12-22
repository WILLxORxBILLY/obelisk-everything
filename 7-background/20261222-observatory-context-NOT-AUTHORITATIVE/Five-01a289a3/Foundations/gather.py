import re,json,hashlib,collections,urllib.parse
from pathlib import Path
files=collections.defaultdict(set); allrefs=collections.defaultdict(set)
for k in 'JOCBPX':
 for i,t in enumerate(json.load(open('data/'+k+'.json')),1):
  code=k+str(i).zfill(3)
  for r in t:
   for path in re.findall(r'\]\((/Users/will/[^)\n]+)\)',r['text']):
    path=urllib.parse.unquote(path.split('#')[0]);p=Path(re.sub(r':\d+$','',path))
    allrefs[str(p)].add(code)
    if p.suffix.lower() in {'.md','.lean','.tex','.pdf'}:files[p].add(code)
    if p.suffix.lower()=='.pdf' and p.parent.name=='pdf':
     for g in p.parent.parent.parent.glob('*.tex'):files[g].add(code)
for p,ids in list(allrefs.items()):
 f=Path(p)
 if f.suffix in {'.html','.md','.lean','.pdf','.zip'} and f.is_file():
  for name in ['REPORT.md','Report.md','Proof.md','Proofs.md','RESULTS.md','Results.md','Derivation.md','DERIVATION.md','README.md','THEORY.md','Research.md','Theorems.md','Contract.md','Theory.md','Result.md','RESULT.md','Proof.lean','Probe.lean']:
   g=f.parent/name
   if g.is_file() and g.parent!=Path('../..').resolve() and g not in files:files[g].update(ids)
for name,code in [('joint-record-memory/joint-records.tex','J001'),('joint-record-memory/shared-cut/shared-cut.tex','J002'),('future-separation/REPORT.md','B014'),('01a2820c-untracked-v7/record-optimum/README.md','B005'),('v7-overflow-dec18/record-optimum/README.md','B005')]:
 files[(Path('../..')/name).resolve()].add(code)
files[Path('../../Obeliskal-Theory/notes/steering.md').resolve()].add('O008')
for folder,key,patterns in [(Path('/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs'),'O060',['*.lean','Report.md']),(Path('/Users/will/Developer/obelisk-v7-wt/topological-twist/research/v7/topological-twist'),'C034',['Junction*.lean','Junctions.md','Whisker.lean'])]:
 for pat in patterns:
  for f in folder.glob(pat):files[f].add(key)
# chapterproof
for f in list(Path('chapters').glob('*.md'))+list(Path('studies').glob('*.md')):
 for m in re.finditer(r'\]\(([^)\n]+)\)',f.read_text()):
  target=(f.parent/m[1].split('#')[0]).resolve()
  if target.is_file() and target.suffix in {'.lean','.md','.tex'} and not target.is_relative_to(Path.cwd()) and target not in files:
   sub=f.read_text()[:m.start()];turns=re.findall(r'\b[JPOBCX][0-9]{3}\b',sub)
   if turns:files[target].add(turns[-1])
idx={};bad=[]
for f in sorted(files):
 if not f.is_file():bad.append(str(f));continue
 b=f.read_bytes();s=b.decode() if f.suffix!='.pdf' else '';sha=hashlib.sha256(b).hexdigest()
 name=sha[:12]+f.suffix
 if name not in idx:
  (Path('sources')/name).write_bytes(b)
  idx[name]=dict(paths=[],turns=[],direct=[],sha=sha,title=next((h[:165].strip('# ') for h in s.splitlines() if h.startswith('# ')),f.parent.name+' / '+f.name),bytes=len(b))
 x=idx[name];x['paths'].append(str(f));x['turns']=sorted(set(x['turns'])|files[f]);x['direct']=sorted(set(x['direct'])|allrefs.get(str(f),set()))
print('artifacts',len(idx),'bytes',sum(x['bytes'] for x in idx.values()),'direct',sum(bool(x['direct']) for x in idx.values()),'missing',len(bad));print(*bad[:12],sep='\n')
print('largest',sorted([(v['bytes'],v['title']) for v in idx.values()])[-6:])
Path('data/files.json').write_text(json.dumps(idx,ensure_ascii=False,indent=1))
Path('data/links.json').write_text(json.dumps([dict(path=k,turns=sorted(v),exists=Path(k).is_file()) for k,v in allrefs.items()],ensure_ascii=False,indent=1))
