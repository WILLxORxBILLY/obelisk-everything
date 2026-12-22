import json,hashlib,re
from pathlib import Path
def load(x):return json.load(open('data/'+x+'.json'))
ledger=load('ledger');files=load('files');m=load('manifest');byid={}
for k,s in m['threads'].items():
 for i,t in enumerate(load(k),1):byid[k+str(i).zfill(3)]=t
prior=[
 ('Foundations','The reduction','Main'),('Kernel','The common equations','Main'),('Dependencies','Fifteen connections','Main'),('Joins','One closure, two clock laws','Main'),('Carrier','A single physical realization','Main'),('Renewal','The price of the next fault','Main'),
 ('chapters/O','Otherness','Six derivations'),('chapters/P','Proofs and prior art','Six derivations'),('chapters/J','Joint records','Six derivations'),('chapters/C','Clock','Six derivations'),('chapters/B','One bit','Six derivations'),('chapters/X','Copy','Six derivations'),
 ('bridges/Algebra','Algebra and composition','Three integrations'),('bridges/Physics','Physics and enactment','Three integrations'),('bridges/Information','Probability and memory','Three integrations'),
 ('studies/Reversible','The reversible recursion','Proof supplements'),('studies/Copy','Growth of COPY','Proof supplements'),('Order','Order of repair','Proof supplements'),('studies/Square','Common encodings','Proof supplements'),('studies/Coherence','Phase comparison','Proof supplements'),('Scope','Sources and verification','Evidence')]
sections=[('Foundations','A present under composition','Third pass'),('Origins','Which eight generated the 136?','New theorems'),('Local','A connected world that forgets','New theorems'),('Sharp','Sharp finite merger costs','New theorems'),('Inverse','Reconstructing the previous world','New theorems'),('Fresh','The cost of fresh answers','New theorems')]+[('audits/'+k,t,'Six audits') for k,t in zip('JOPCBX',['Joint records','Otherness','Proofs and prior art','Clock','One bit','Copy'])]+[('bridges/'+k,t,'Three integrations') for k,t in zip(['Time','Access','Physical'],['Time and erasure','Access and observability','Physical realization'])]+[('../Foundations/'+n,t,'Earlier edition · '+a) for n,t,a in prior if n not in ['Foundations','Scope']]+[('Scope','Coverage and checks','Evidence')]
def key(n):return ('Full' if '/chapters/' in n else '')+Path(n).stem
paths={str(Path(n+'.md').resolve()):key(n) for n,_,_ in sections}
docs={};smap={p:k for k,x in files.items() for p in x['paths']}
for name,title,part in sections:
 f=Path(name+'.md')
 if not f.exists():continue
 def link(m):
  t=m[1]
  if '://' in t or t.startswith('#'):return m[0]
  p=str((f.parent/t.split('#')[0]).resolve())
  if p in smap:return '](#file/'+smap[p]+')'
  if p in paths:return '](#book/'+paths[p]+')'
  if Path(p).is_relative_to(Path.cwd()):return ']('+str(Path(p).relative_to(Path.cwd()))+')'
  if Path(p).is_relative_to(Path.cwd().parent):return '](../'+str(Path(p).relative_to(Path.cwd().parent))+')'
  return '](file://'+p+')'
 caption=('> Earlier chapter. See the [new audit](#book/'+f.stem+') for corrections and later results.\n\n' if '/chapters/' in name else '')
 docs[key(name)]=dict(title=title,part=part,path=str(f),body=caption+re.sub(r'\]\(([^)\n]+)\)',link,f.read_text()))
for k,x in files.items():
 if not k.endswith('pdf'):x['body']=Path(x['stored']).read_text()
out=dict(ledger=ledger,files=files,index=load('index'),docs=docs,turns=byid,meta=m)
Path('Book.html').write_text(Path('book.in').read_text().replace('CODEHERE',Path('app.js').read_text()).replace('DATAHERE',json.dumps(out,separators=(',',':'),ensure_ascii=False).replace('<',r'\u003c')))
print('documents',len(docs),'words',sum(len(x['body'].split()) for x in docs.values()),'turns',len(byid),'bytes',Path('Book.html').stat().st_size)
