import factors as f
from bank import L,G,A
import sys,os
from pathlib import Path
D=Path(os.environ['OUT'])
with open(D/'instance','w') as w:
 print(*f.axes,file=w)
 print(*f.local,file=w)
 for t in f.turns:print(*t,file=w)
 for g in L:
    r=G[g]
    for i in r[1:]:
        e=sorted(v for v in g if A[v][r[0]]!=A[v][i])
        assert len(e)==8
        print(*e,file=w)
 for b in f.bases:print(*b,file=w)
 for v in f.axes:
    print(*f.transport[v],file=w)
    for s in f.ov[v]:print(*s,file=w)
