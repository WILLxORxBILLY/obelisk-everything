"""Exact incidence ceilings. Here the relaxed controller can identify an oriented edge."""
from pathlib import Path
from collections import Counter
import json
if not __debug__:raise RuntimeError
root=Path(__file__).resolve().parents[2]
v=json.loads(Path(__file__).with_name('edges.json').read_text())
X,G,H,T=(v[k]for k in ('X','g','h','t'))
E=[i for i in range(512)if G[i] and G[(i+1)%512] and H[i]!=H[(i+1)%512]]
R=json.loads((root/'marked/descent.json').read_text())['records']
expected=[12,30,28,28,20,28,28,30,8,12,44,16,14,10,22,34,26,54]
assert len(R)==18
for n,r in enumerate(R):
    lab=r['labels']
    c=Counter((lab[X[i]],H[i])for i in E if lab[X[i]]==lab[X[(i+1)%512]])
    usable=sum(min(c[k,0],c[k,1])*2 for k in set(lab))
    assert usable==expected[n]
    print('record',n+1,'eligible by colour',[(c[k,0],c[k,1])for k in sorted(set(lab))],'max',usable)
together=[i for i in E if T[i]!=T[(i+1)%512]]
a=Counter((H[i],T[i]) for i in together)
assert a=={(0,0):9,(1,1):5,(0,1):6,(1,0):9}
print('Joint flips 00,01,10,11',a[0,0],a[0,1],a[1,0],a[1,1])
print('Joint marginal ceiling',2*(min(a[0,0],a[1,1])+min(a[0,1],a[1,0])))
