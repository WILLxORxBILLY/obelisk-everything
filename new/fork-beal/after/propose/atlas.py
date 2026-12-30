"""Build the standalone explorer. Test both legal and failed auxiliary circuits."""
import json,sys
from itertools import product
from pathlib import Path
from collections import Counter
root=Path(__file__).resolve().parent
data=json.loads((root/'controls.json').read_text())
data['native']=json.loads((root/'native/fixtures.json').read_text())
data['trace']=json.loads((root/'wires.json').read_text())
def trial(a,b):
    return a if a is not None else b
def worlds(k):
    names=['bit 0','bit 1','empty','mixed','thin']
    queries=[[0,0,None,None],[1,1,None,None],[None]*4,[1,0,None,None],[None,None,None,1]]
    out=[]
    for j in range(k):
        for ix,aux in enumerate(queries):
            seen=Counter()
            for u,v,x,y in product([j,None],[j,None],aux,aux):
                a=trial(u,v)
                seen[None if a is None else a+1 if a else trial(x,y)]+=1
            counts=[seen[z] for z in range(k+1)]
            assert sum(counts)+seen[None]==64
            if j:assert counts[j+1]==48
            else:assert sum(counts)==[36,36,0,36,21][ix]
            legal=sum(counts)>=32 and sum(bool(c) for c in counts)==1
            replies=[z for z,c in enumerate(counts) if not (legal and c)]
            for e in replies:
                if e>1:assert e-1!=j
                elif not j and ix<2:assert 1-e==ix
            out.append(dict(k=k,j=j,aux=names[ix],i=ix,counts=counts,legal=legal,
                            blank=seen[None],replies=replies))
    return out
data['worlds']=sum([worlds(k) for k in range(2,7)],[])
data['multipliers']=[dict(q=q,t=t,minimum=q*t,alphabet=q*t+1,
                           labels=[list(range(t*i,t*i+t)) for i in range(q)])
                      for q in range(2,7) for t in range(1,6)]
for rec in data['multipliers']:
    assert sum(rec['labels'],[])==list(range(rec['minimum']))
print('PASS',len(data['worlds']),'shield cases,',sum(len(w['replies']) for w in data['worlds']),'admissible replies')
print('PASS',len(data['multipliers']),'arithmetic examples under the hierarchy premises')
raw=json.dumps(data,separators=(',',':'))+'\n'
doc=(root/'template.html').read_text()
assert doc.count('@@DATA@@')==1 and '<' not in raw
for name,s in [('atlas.json',raw),('atlas.html',doc.replace('@@DATA@@',raw.strip()))]:
    if '--write' in sys.argv:(root/name).write_text(s)
    assert (root/name).read_text()==s
    print('PASS',name,len(s.encode()),'bytes')
