from reduce import run
import json
from collections import defaultdict
from pathlib import Path
d=json.load(open('data/ledger.json'));rows=d['rows']
evidence={
'J062':'Completion among recruits','J063':'Detection outside the recruited set','J064':'Reversible erasure reserve','J065':'Recovery of the last trigger',
'O056':'Named completion index','O057':'Anchored square','O058':'Unrestricted square lower bound','O059':'Fixed probe repair','O060':'Order of adaptive repair',
'C033':'Intersection and multiplicity','C034':'Transport maps on balanced strings'}
G=defaultdict(list)
for x in rows:G[x['class']].append(x['id'])
groups=[t for t in G.values() if len(t)>1]
assert set(sum(groups,[]))==set(evidence)
st=[]
for t in groups:
 m=len(t);q=list(range(m))
 st.append(('finite',dict(records=[0]*m,targets=q,probes=[[(x>>i)&1 for x in q] for i in range((m-1).bit_length())])))
res=run('lost-targets',st)
for t,v in zip(groups,res):
 print(t,v['repair']['minimum']);assert v['repair']['minimum']==(len(t)-1).bit_length()
Path('data/residuals.json').write_text(json.dumps(evidence,indent=2))
