import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
from collections import Counter
R=json.load(open('cubes.json'))
out=[]
for bit in (0,1):
 for n in (0,1,2,3):
    cols=Counter();s=0
    for t,a,c,h in R:
        assert all(edge(i,j)in Pset for i,j in C([a,c,h],2))
        assert all(B[t][u]for u in [a,c,h]) and not Q(t)
        V0={t:0}
        for u in [a,c,h]:
            for p,b in list(V0.items()):
                w=p^u
                V0[w]=b^bit*D[I[edge(w,p)]]^(p.bit_count()+w.bit_count())%2
        assert len(V0)==8
        for u in V0:
            for p in [a,c,h]:assert V0[u]^V0[p^u]==bit*D[I[edge(u,u^p)]]^(u.bit_count()+(u^p).bit_count())%2
        for x,y,z in [(a,c,h),(c,h,a),(h,a,c)]:
            for u in [t,t^x]:
                f=tuple(sorted(square(u,y,z)))
                s^=V0[f[n]];cols[f]+=1
    assert all(v%2==0 for v in cols.values()) and s==bit
    out.append(s)
print(len(R),len(cols),Counter(cols.values()),out)
