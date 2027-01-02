"""Exhaust all paths independently of the generating function in distance/check.py."""
from collections import defaultdict, Counter
from itertools import product
from fractions import Fraction
from math import prod,isqrt
from pathlib import Path
import json
assert __debug__
def neg(b):return tuple(-x for x in b)
def paths(m):return product((1,-1),repeat=m)
def match(y,f):
    if any(y) and next(x for x in y if x)<0:
        return {neg(b):neg(c) for b,c in match(neg(y),list(map(neg,f))).items()}
    w=min(b.count(-1) for b in f)
    assert all((b.count(-1)-w)%4==0 for b in f)
    classes=[[b for b in f if (b.count(-1)-w)%8==i] for i in [0,4]]
    if not all(classes):return {b:b for b in f}
    if not any(y):
        if (len(f[0])-2*w)%8==4:return {b:neg(b) for b in f}
        classes=[[b for b in c if b[0]>0] for c in classes]
    M={b:b for b in f}
    for b,c in zip(*map(sorted,classes)):
        M[b]=c; M[c]=b
        if not any(y):M[neg(b)]=neg(c);M[neg(c)]=neg(b)
    return M
def slots(t,u,groups):
    swaps=[]
    for group in groups:
        a,b=([i for i in group if t[i]==sign and t[i]!=u[i]] for sign in (1,-1))
        assert len(a)==len(b)
        swaps.extend(tuple(sorted(pair)) for pair in zip(a,b))
    return tuple(sorted(swaps))
rows=[]
visibility=json.loads(Path('distance/visibility.json').read_text())
for m in range(1,7):
    signs=list(paths(m))
    for dims in [(3,),(2,1),(1,1,1)]:
        groups=[range(m*sum(dims[:i]),m*sum(dims[:i+1])) for i in range(len(dims))]
        count=0;rad=Counter()
        for S in product([c for c in paths(3) if prod(c)==1],repeat=m):
            data={b:tuple(S[j][i]*b[j] for i in range(3) for j in range(m)) for b in signs}
            fibres=defaultdict(list)
            for b,t in data.items():
                fibres[tuple(sum(t[i] for i in group) for group in groups)].append(b)
            action={}
            for y,f in fibres.items():
                M=match(y,f)
                action.update(M)
                c=Counter(b.count(-1)%8 for b in f)
                if len(c)>1:
                    a,k=c.values()
                    assert sum(b!=M[b] for b in f)==2*min(a,k)
                    l=max(i for i in range(1,isqrt(a*k)+1) if a*k%(i*i)==0)
                    rad[a*k//(l*l)]+=2*l
            for b,c in action.items():
                assert action[c]==b and action[neg(b)]==neg(c)
                t,u=data[b],data[c]
                if m==4 and len(dims)==3:
                    assert (b!=c)==(abs(sum(b))==4 and all(sum(t[i] for i in g)==0 for g in groups))
                if b==c:continue
                count+=1
                assert (b.count(-1)-c.count(-1))%8==4
                sl=slots(t,u,groups)
                assert sl==slots(u,t,groups)==slots(neg(t),neg(u),groups)
                state=list(t)
                for i,j in sl:state[i],state[j]=state[j],state[i]
                assert tuple(state)==u
        if m>=4:
            rec=next(r for r in visibility if r['groups']==list(dims) and r['m']==m)
            assert {int(k):v for k,v in rec['radicals'].items()}==rad
            if m==4:assert rad=={1:count}
        else:assert count==0
        rows.append(dict(m=m,groups=dims,matched=count,paths=8**m))
        print(dims,m,Fraction(count,8**m),'of',8**m,'paths')
if __name__=='__main__':
    import sys
    if len(sys.argv)>1: Path(sys.argv[1],'pool.json').write_text(json.dumps(rows,indent=1)+'\n')
