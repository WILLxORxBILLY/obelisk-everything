import json,hashlib,re
from pathlib import Path
def load(x):return json.load(open('data/'+x+'.json'))
ledger=load('ledger');files=load('files');m=load('manifest');byid={}
for k,s in m['threads'].items():
 for i,t in enumerate(load(k),1):byid[k+str(i).zfill(3)]=t
sections=[
 ('Foundations','The reduction','Main'),('Kernel','The common equations','Main'),('Dependencies','Fifteen connections','Main'),('Joins','One closure, two clock laws','Main'),('Carrier','A single physical realization','Main'),('Renewal','The price of the next fault','Main'),
 ('chapters/O','Otherness','Six derivations'),('chapters/P','Proofs and prior art','Six derivations'),('chapters/J','Joint records','Six derivations'),('chapters/C','Clock','Six derivations'),('chapters/B','One bit','Six derivations'),('chapters/X','Copy','Six derivations'),
 ('bridges/Algebra','Algebra and composition','Three integrations'),('bridges/Physics','Physics and enactment','Three integrations'),('bridges/Information','Probability and memory','Three integrations'),
 ('studies/Reversible','The reversible recursion','Proof supplements'),('studies/Copy','Growth of COPY','Proof supplements'),('Order','Order of repair','Proof supplements'),('studies/Square','Common encodings','Proof supplements'),('studies/Coherence','Phase comparison','Proof supplements'),('Scope','Sources and verification','Evidence')]
docs={};smap={p:k for k,x in files.items() for p in x['paths']}
for name,title,part in sections:
 f=Path(name+'.md')
 if not f.exists():continue
 def link(m):
  t=m[1]
  if '://' in t or t.startswith('#'):return m[0]
  p=str((f.parent/t.split('#')[0]).resolve())
  if p in smap:return '](#file/'+smap[p]+')'
  if t.endswith('.md') and any(t.split('/')[-1]==n.split('/')[-1]+'.md' for n,_,_ in sections):return '](#book/'+Path(t).stem+')'
  if Path(p).is_relative_to(Path.cwd()):return ']('+str(Path(p).relative_to(Path.cwd()))+')'
  if Path(p).is_relative_to(Path.cwd().parent):return '](../'+str(Path(p).relative_to(Path.cwd().parent))+')'
  return '](file://'+p+')'
 docs[f.stem]=dict(title=title,part=part,path=str(f),body=re.sub(r'\]\(([^)\n]+)\)',link,f.read_text()))
for k,x in files.items():
 if not k.endswith('pdf'):x['body']=Path('sources',k).read_text()
out=dict(ledger=ledger,files=files,index=load('index'),docs=docs,turns=byid,meta=m)
Path('Book.html').write_text(Path('book.in').read_text().replace('CODEHERE',Path('app.js').read_text()).replace('DATAHERE',json.dumps(out,separators=(',',':'),ensure_ascii=False).replace('<',r'\u003c')))
print('documents',len(docs),'words',sum(len(x['body'].split()) for x in docs.values()),'turns',len(byid),'bytes',Path('Book.html').stat().st_size)
