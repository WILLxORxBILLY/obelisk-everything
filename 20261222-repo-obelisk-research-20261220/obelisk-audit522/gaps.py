from source import *
ignore=set('.git .lake .venv __pycache__ vendor .gitlab .build build .cache node_modules dist .builds .elan mathlib .deps .npm .cargo venv .rustup .mypy_cache target'.split())
def scope(p):
 s=str(p).lower()
 return not re.search(r'cryptograph|cryptanal|factoring|lattice.attack|/rsa[-_/.]|malware|key.recovery|hash.inver|/password|phish|/secret|log4j|discrete.log|\.env|/secp|biosecurity|key.extraction|key.search|/creds',s)
def walk(p):
 for d,ds,fs in os.walk(p):
  ds[:]=[s for s in ds if s not in ignore and not s.startswith('.') and not s.endswith('.app')]
  if not scope(d):ds.clear();continue
  for s in sorted(fs):
   if not s.startswith('.') and s.lower().endswith(('.md','.tex','.lean','.obl','.pdf','.docx','.org','.rst','.typ','.mdx')) and scope(s):
    f=Path(d)/s
    if f.is_file():yield f
def weight(p):
 n=p.stem.lower()
 return (0 if n in ['readme','read','theorem','report','result','results','paper','proof','findings','main','index','resultat','research'] else 1 if re.search('theorem|proof|result|finding|claim|derivation|study|note|report',n) else 2, {'.md':0,'.tex':1,'.lean':2,'.pdf':3}.get(p.suffix.lower(),4),len(p.parts),len(p.name),p.name)
if __name__=='__main__':
 rows=[]
 for root in [W,*[W.parent/k for k in ['obelisk-v7-wt','obelisk-frontier','obelisk-v5-pr70','obelisk-v4']],V/'research/v7',Path.home()/'open-probs']:
  if not root.exists():continue
  for d in sorted(root.iterdir()):
   if d==Path.cwd() or d.name in ignore or d.name.startswith('.') or not d.is_dir() or d.is_symlink() or not scope(d):continue
   if root.name=='open-probs' and not any(str(d)+'/' in p for p in ref['index']):continue
   files=sorted(walk(d),key=weight)
   if not files:continue
   each={k:sum(str(p) in a for p in files) for k,a in ref.items()}
   rows.append(dict(root=root,folder=d.name,docs=len(files),lean=sum(p.suffix=='.lean'for p in files),**each,first=files[0],second=files[1]if len(files)>1 else ''))
 save('coverage.csv',rows)
 print(collections.Counter((Path(x['root']).name,bool(x['211']),bool(x['index']))for x in rows))
