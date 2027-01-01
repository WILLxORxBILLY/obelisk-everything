"""Find a short script on actual occupied roles. No global optimality claim."""
from itertools import product
from functools import reduce
from operator import xor
import json
from pathlib import Path
B=(22,41,73,134,97,146,148,104)
def bit(x,y):return (x&y).bit_count()%2
def lin(A,u):return reduce(xor,(a for i,a in enumerate(A) if u>>i&1),0)
def dot(x,y):return bit(lin(B,x),y)
D=[lin(B,x)for x in range(256)]
def b(x,y):return bit(D[x],y)
def q(x):return ((x.bit_count()+sum(bit(B[i]&((1<<i)-1),x) for i in range(8) if x>>i&1))%2)
def span(xs):
    s={0}
    for x in xs:s|={x^i for i in s}
    return s
rosters={'E':[1,2,4,8,16,32,64,128],'U':[14,13,11,7,16,32,64,128]}
roles=[27,91,58,7,134,226]
def plan(V):
    # Beam search over row bases. Track coordinates of the desired rows.
    T=tuple(roles)
    def labels(v):
        a={lin(v,i):i for i in range(256)}
        return tuple(a[i]for i in T)
    def weight(m):
        return sum((u.bit_count()-1)**.7 for u in m)
    frontier=[(V,labels(V),())]
    seen={tuple(sorted(V))}
    for depth in range(32):
        ns=[]
        for v,mask,path in frontier:
            for j,y in enumerate(v):
                for i,x in enumerate(v):
                    if b(x,y):
                        t=list(v);t[j]^=x
                        k=tuple(sorted(t))
                        if k in seen:continue
                        seen.add(k)
                        p=path+((i,j),)
                        n=tuple(a^(((a>>j)&1)<<i)for a in mask)
                        if not weight(n):return dict(initial=V,steps=p,installed=t,order=[t.index(x) for x in T])
                        ns.append((t,n,p))
        ns.sort(key=lambda row:weight(row[1]))
        frontier=ns[:500]
    raise RuntimeError()
if __name__=='__main__':
    I={key:plan(v) for key,v in rosters.items()}
    for k,d in I.items():print(k,len(d['steps']),d)
    Path('data/install.json').write_text(json.dumps(I,indent=1)+'\n')
