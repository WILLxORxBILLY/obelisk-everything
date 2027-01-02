from repair import repair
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
oldsections=[('Foundations','A present under composition','Third pass'),('Origins','Which eight generated the 136?','New theorems'),('Local','A connected world that forgets','New theorems'),('Sharp','Sharp finite merger costs','New theorems'),('Inverse','Reconstructing the previous world','New theorems'),('Fresh','The cost of fresh answers','New theorems')]+[('audits/'+k,t,'Six audits') for k,t in zip('JOPCBX',['Joint records','Otherness','Proofs and prior art','Clock','One bit','Copy'])]+[('bridges/'+k,t,'Three integrations') for k,t in zip(['Time','Access','Physical'],['Time and erasure','Access and observability','Physical realization'])]+[('../Foundations/'+n,t,'Earlier edition · '+a) for n,t,a in prior if n not in ['Foundations','Scope']]+[('Scope','Coverage and checks','Evidence')]
import csv,os
six=list(zip('OCPBJX',['Otherness','CLOCK','Comparisons and prior art','ONE BIT','Joint records','COPY']))
sections=[('Foundations','The foundational reduction','Synthesis'),('Cuts','From missing generators to COPY','New results'),('Network','How many meetings suffice?','New results'),('Eight','Eight questions and 384 origins','New results'),('Operators','Replies, phase and coherent control','New results'),('Growth','The growth of reversible memory','New results'),('Composition','What survives composition','New results')]+[('links/'+n,t,'Cross-session derivations') for n,t in [('Symmetry','Symmetry and transport'),('Rank','Rank and physical memory'),('Dynamics','Composition and time')]]+[('volumes/'+k,t,'Six new derivations') for k,t in six]+[('Scope','Coverage and checks','Sources')]+[(n if n.startswith('../') else '../Pass3/'+n,t,('Third edition' if a=='Third pass' else 'Earlier results' if a=='New theorems' else a)) for n,t,a in oldsections if n!='Scope']
previous=sections
sections=[('Root','The common construction','Foundations'),('Support','How small can a hidden law be?','Foundations'),('Carrier','A common dynamical realization','Foundations'),('Transport','Composition and the choice of a lift','Foundations'),('Plates','The assumptions behind each result','Foundations')]
sections+=[('chapters/'+k,title,'Restored derivations') for k,title in six]+[('links/'+k,k,'Three integrations') for k in ['Structure','Information','Dynamics']]+[('Evidence','Provenance and verification','This edition')]
sections+=[('../Reduction/'+n,title,'Previous reduction') for n,title in [('Start','The symmetry price'),('Network','Resilience to loss'),('Pool','Repeated eigenvalues'),('Curvature','Geometry and entropy'),('join/Time','Observation delay'),('join/Control','Equivariant decisions'),('join/Quantum','The improved quantum interval')]]+[('../Reduction/read/'+k,title,'Previous reductions') for k,title in six]
sections+=[(n if n.startswith('../') else '../Derivations/'+n,title,('Earlier proofs' if part=='New results' else 'Previous integrations' if part=='Cross-session derivations' else 'Previous detailed volumes' if part=='Six new derivations' else part)) for n,title,part in previous if n!='Scope']
def key(n):
 if n.startswith('chapters/'):return 'Proof'+Path(n).stem
 if n.startswith('links/'):return 'Joint'+Path(n).stem
 if n.startswith('../Reduction/'):return 'Reduction'+Path(n).stem
 if n in ['Root','Support','Carrier','Plates','Transport','Evidence']:return 'Main'+n
 if '/chapters/' in n:return 'Full'+Path(n).stem
 if '/audits/' in n:return 'Audit'+Path(n).stem
 if n=='../Pass3/Foundations':return 'Previous'
 return Path(n).stem
paths={str(Path(n+'.md').resolve()):key(n) for n,_,_ in sections}
docs={};smap={p:k for k,x in files.items() for p in x['paths']}
for name,title,part in sections:
 f=Path(name+'.md')
 if not f.exists():continue
 def link(m):
  t=m[1].strip('<>')
  if '://' in t or t.startswith('#'):return m[0]
  p=str((f.parent/t.split('#')[0]).resolve())
  if name=='../Pass3/Foundations' and t=='Scope.md':return '](../Pass3/Scope.md)'
  if p in smap:return '](#file/'+smap[p]+')'
  if p in paths:return '](#book/'+paths[p]+')'
  if Path(p).is_relative_to(Path.cwd()):return ']('+str(Path(p).relative_to(Path.cwd()))+')'
  if Path(p).is_relative_to(Path.cwd().parent):return '](../'+str(Path(p).relative_to(Path.cwd().parent))+')'
  return '](file://'+p+')'
 caption=('> Earlier chapter. See the [new audit](#book/'+f.stem+') for corrections and later results.\n\n' if name.startswith('../Foundations/chapters/') else '')
 if name.startswith('../Pass3/'):caption='> Third edition. The [new synthesis](#book/Foundations) incorporates subsequent results, including the unrestricted O062 census.\n\n'
 if name.startswith('../Derivations/volumes/'):
  caption='> Historical proof volume. Consult the [restored derivations](#book/Proof'+f.stem+') and [later results](#book/Reduction'+f.stem+') with it. The current joint-record upper bound is $3/2$.\n\n'
 if name.startswith('../Reduction/'):caption='> Earlier reduction. The [current edition](#book/MainRoot) expands its proofs.\n\n'
 assert key(name) not in docs, name
 docs[key(name)]=dict(title=title,part=part,path=str(f),body=caption+re.sub(r'\]\(([^)\n]+)\)',link,repair(name,f.read_text())))
for k,x in files.items():
 if not k.endswith('pdf'):x['body']=Path(x['stored']).read_text()
index=load('index')
models=load('media')
outline=[]
for k,v in docs.items():
 body=v['body'];hh=list(re.finditer(r'^#{2,3} (.+)',body,re.M))
 for j,h in enumerate(hh):
  B=body[h.start():hh[j+1].start() if j+1<len(hh) else None];T=set()
  for a,i,b,l in re.findall(r'\b([JOCBPX])(\d{3})(?:[–—-]([JOCBPX]?)(\d{3}))?\b',B):
   if not b or b==a:
    for ii in range(int(i),int(l or i)+1):
     t=a+str(ii).zfill(3)
     if t in byid:T.add(t)
  outline.append(dict(k=k,j=j,h=h[1],refs=sorted(T),start=h.start(),end=h.start()+len(B),part=v['part']))
with open('Derivations.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['chapter','section','heading','turns','route'])
 for u in outline:w.writerow([u['k'],u['j'],u['h'],' '.join(u['refs']),'#book/'+u['k']+'/'+str(u['j'])])
print('sections',len(outline),'linked turns',len(set(t for u in outline for t in u['refs'])))
import collections
excerpts=[]
for t,records in byid.items():
 for z in records:
  if z['role']!='A':continue
  val=z['text']
  hh=[0]+[h.start() for h in re.finditer(r'^#{1,5} ',val,re.M) if h.start()>0]+[len(val)]
  for a,b in zip(hh,hh[1:]):
   chunk=val[a:b].strip()
   if not chunk:continue
   excerpts.append(dict(id=t,o=z['o'],a=a,b=b,label=chunk.splitlines()[0].strip('#* ')[:155],count=len(chunk.split())))
with open('Passages.tsv','w') as f:
 w=csv.DictWriter(f,fieldnames=list(excerpts[0]),delimiter='\t');w.writeheader();w.writerows(excerpts)
print('answer passages',len(excerpts),'words',sum(x['count'] for x in excerpts))
out=dict(relocated=load('relocated'),excerpts=excerpts,outline=outline,models=models,ledger=ledger,files=files,index=index,docs=docs,turns=byid,meta=m)
Path('Book.html').write_text(Path('book.in').read_text().replace('CODEHERE',Path('app.js').read_text()).replace('DATAHERE',json.dumps(out,separators=(',',':'),ensure_ascii=False).replace('<',r'\u003c')))
print('documents',len(docs),'words',sum(len(x['body'].split()) for x in docs.values()),'turns',len(byid),'bytes',Path('Book.html').stat().st_size)
