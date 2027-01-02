"""Check actual grade records and presence of common partners at every tested station."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base24 import *
def anchors():
 for t in range(1,256):
    if Q(t)or t in HH:continue
    L={a for a in triangles if (a,t)in X}
    assert all(not set(dict(paths[a][t]))&dead for a in L)
    i=next(i for i,e in enumerate(E)if t in e and i not in J)
    H=carried(*E[i]);assert set(H)<=L and check3(gr(H))
    choices=[]
    for a,h in C(sorted(L&set(R0)),2):
        if a not in g[h]:continue
        for c in sorted(g[a]&g[h]&L):choices.append([idx[v]for v in (a,h,c)])
    yield t,len(L),len(choices),choices[0]
if __name__=='__main__':
 s=list(anchors());assert len(s)==130
 print('stations and anchors',sorted(collections.Counter((n,k)for t,n,k,h in s).items()))
 print('example',s[0],list(map(triangles.__getitem__,s[0][-1])))
