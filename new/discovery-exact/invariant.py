import os,json
from pathlib import Path
from fractions import Fraction as Q
d=Path(os.environ['OUT'])
z=json.loads((d/'verified.json').read_text())
actual={int(k):v for k,v in z['counts'].items() if k!='0'}
rows={int(f):list(map(int,row)) for f,*row in [line.split() for line in (d/'exits.out').read_text().splitlines()]}
assert list(rows)==list(actual)
for f,v in rows.items():
    assert len(v)==89 and all(0<=a<=b for a,b in zip(v,actual[f]))
print('unresolved',[(f,270-sum(row)) for f,row in rows.items() if sum(row)<270])
def close(seeds,reverse):
    ages={r:0 for r in seeds}
    for k in range(1,len(rows)+1):
        adds=set()
        for a,v in rows.items():
            for b,x in zip(rows,v):
                if not x:continue
                i,j=(b,a) if reverse else (a,b)
                if i in ages and j not in ages:adds.add(j)
        if not adds:break
        for r in adds:ages[r]=k
    return ages
for r in (759,2062):
    v=close([r],True)
    print('must reach',r,len(v),'max distance',max(v.values()))
v=close([759],False)
print('reachable from 759',len(v),'others',set(rows)-v.keys())
assert all(sum(rows[f])==270 for f in v)
assert len(close([759],True))==len(rows)
pi={int(k):Q(v) for k,v in json.loads((d/'study.json').read_text())['pi'].items()}
assert {k for k,v in pi.items() if v}==set(v)
penalty=(pi[759]+pi[2062])*Q(12,270)
reads=Q(23,2)+penalty
assert reads==sum(pi[int(f)]*sum(Q(k*b,270) for b,t,k in a) for f,a in z['joint'].items() if int(f))
print('excess',float(penalty),'minimum reads',float(reads),'eighth path probability floor',float(pi[759]/4320))
print('reads',reads)
