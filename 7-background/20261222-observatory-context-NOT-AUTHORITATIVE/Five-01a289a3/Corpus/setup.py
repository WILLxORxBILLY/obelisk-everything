from pathlib import Path
s=Path('../Derivations/build.py').read_text()
s=s.replace('def key(n):', '''previous=sections
sections=[('Root','The common construction','Foundations'),('Support','How small can a hidden law be?','Foundations'),('Carrier','A common dynamical realization','Foundations'),('Transport','Composition and the choice of a lift','Foundations'),('Plates','The assumptions behind each result','Foundations')]
sections+=[('chapters/'+k,title,'Restored derivations') for k,title in six]+[('links/'+k,k,'Three integrations') for k in ['Structure','Information','Dynamics']]+[('Evidence','Provenance and verification','This edition')]
sections+=[('../Reduction/'+n,title,'Previous reduction') for n,title in [('Start','The symmetry price'),('Network','Resilience to loss'),('Pool','Repeated eigenvalues'),('Curvature','Geometry and entropy'),('join/Time','Observation delay'),('join/Control','Equivariant decisions'),('join/Quantum','The improved quantum interval')]]+[('../Reduction/read/'+k,title,'Previous reductions') for k,title in six]
sections+=[(n if n.startswith('../') else '../Derivations/'+n,title,('Earlier proofs' if part=='New results' else 'Previous integrations' if part=='Cross-session derivations' else 'Previous detailed volumes' if part=='Six new derivations' else part)) for n,title,part in previous if n!='Scope']
def key(n):
 if n.startswith('chapters/'):return 'Proof'+Path(n).stem
 if n.startswith('links/'):return 'Joint'+Path(n).stem
 if n.startswith('../Reduction/'):return 'Reduction'+Path(n).stem
 if n in ['Root','Support','Carrier','Plates','Transport','Evidence']:return 'Main'+n''')
s=s.replace("caption=('> Earlier", "caption=('> Earlier").replace("if '/chapters/' in name else ''","if name.startswith('../Foundations/chapters/') else ''")
s=s.replace(" docs[key(name)]",''' if name.startswith('../Derivations/volumes/'):
  caption='> Historical proof volume. Consult the [restored derivations](#book/Proof'+f.stem+') and [later results](#book/Reduction'+f.stem+') with it. The current joint-record upper bound is $3/2$.\\\\n\\\\n'
 if name.startswith('../Reduction/'):caption='> Earlier reduction. The [current edition](#book/MainRoot) expands its proofs.\\\\n\\\\n'
 assert key(name) not in docs, name
 docs[key(name)]''')
s=s.replace("out=dict(outline=",'''import collections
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
 w=csv.DictWriter(f,fieldnames=list(excerpts[0]),delimiter='\\\\t');w.writeheader();w.writerows(excerpts)
print('answer passages',len(excerpts),'words',sum(x['count'] for x in excerpts))
out=dict(excerpts=excerpts,outline=''')
Path('build.py').write_text(s)
