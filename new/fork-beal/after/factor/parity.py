"""Checks the parity-invariant grid, the weight lemma and its parity caveat."""
import json,sys
from pathlib import Path
from itertools import product
from collections import Counter

def weight():
    # f=8, q=4, t<=2. Worst-case error term 2*4*(1/sqrt(2))^8=1/2.
    masks=[sum(1<<x for x in range(256) if (i&x).bit_count()%2==0) for i in range(256)]
    residues=[sum(1<<x for x in range(256) if x.bit_count()%4==j) for j in range(4)]
    kernels={a&b for a in masks for b in masks}
    profiles=Counter(tuple((s&r).bit_count() for r in residues) for s in kernels)
    assert all(a and c for a,b,c,d in profiles)
    assert any(b==d==0 for a,b,c,d in profiles)
    print('all kernels f=8 t<=2 q=4',len(kernels),'minimum even bins',
          min(z[0] for z in profiles),min(z[2] for z in profiles))
    return [[*z,t] for z,t in sorted(profiles.items())]

def syndrome(mask,columns):
    out=0
    for i,v in enumerate(columns):
        if mask>>i&1:out^=v
    return out

def basis(available,columns):
    s={0:0}
    keep=[]
    for i in available:
        if columns[i] not in s:
            s.update({v^columns[i]:m|(1<<i) for v,m in list(s.items())})
            keep.append(i)
    return keep,s

def grid(R,C):
    n=len(R)
    A=list(range(n))
    B,b=basis(A,R)
    D,d=basis([i for i in A if i not in B],C)
    live=[i for i in A if i not in B+D]
    rows=[]
    cols=[]
    for x in range(1<<len(live)):
        v=sum(((x>>l)&1)<<j for l,j in enumerate(live))
        a=v^b[syndrome(v,R)]
        c=v^d[syndrome(v,C)]
        assert syndrome(a,R)==syndrome(c,C)==0
        rows.append(a)
        cols.append(c)
    for x,a in enumerate(rows):
        for y,c in enumerate(cols):
            assert (a&c).bit_count()==(x&y).bit_count()
            assert sum(v.bit_count() for v in [a,c,a^((1<<n)-1),c^((1<<n)-1)])==2*n
    return dict(R=R,C=C,basisRow=B,basisCol=D,live=live,rows=rows,cols=cols)

def run():
    hist=Counter()
    for R in product(range(2),repeat=6):
        for C in product(range(2),repeat=6):
            h=grid(R,C)
            hist[len(h['live'])]+=1
    assert min(hist)==4
    print('all 4096 one-bit syndrome pairs on six edges',dict(hist))
    g=grid([1,2,3,1,0,1,2,3,3,1],[1,0,2,3,1,2,1,3,3,0])
    print('two-bit grid',g['basisRow'],g['basisCol'],g['live'])
    assert len(g['live'])==6
    return dict(grid=g,counts=hist,weights=weight())

if __name__=='__main__':
    data=json.dumps(run(),sort_keys=True,indent=2)+'\n'
    p=Path(__file__).with_suffix('.json')
    if '--write' in sys.argv:p.write_text(data)
    assert p.read_text()==data
    print('PASS')
