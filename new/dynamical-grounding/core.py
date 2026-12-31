"""All coordinates in this file are for verification, never detector inputs."""
from source.model import *
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import json

P=(32,2,1,4,64)
A=table(rows(cube))
Q=charge(rows(cube))
S=set(close(A,axes(8)))
C=59647201
cubeF=P+(8,128,16)
twin=P+(41,128,16)
W=P+(30,)
D=table(W)
chart=table([79,65,68,180,49,3,28,69])
J=range(1,32)
interval=tuple(sorted(close(table(rows([(i,i+1) for i in range(4)],5)),axes(5))))
panels={
 'unique':[2,3,8,15,24,30,31],
 'majority':[1,3,6,7,12,14,16,24],
 'count':[1,3,5,10,24],
 'interval':[2,3,6,7,8,12,24]}
# A row request is (target pin, sensor mask over P followed by the reader).
# 5 as target instead denotes the entire transvection at that mask.
mixed=[(0,38),(1,20),(1,48),(2,33),(3,5),(3,33),(4,41),(5,21)]
gates=[(0,20),(0,38),(1,20),(1,48),(2,16),(2,48),(3,5),(3,33),(4,44)]
def graph(F):
    return [(i,j) for i,j in pairs if polar(A,F[i],F[j])]
def ct(v):return sum(polar(A,p,v)<<i for i,p in enumerate(W))
column=list(map(ct,range(256)))
def outside(F):return [column[x]&31 for x in F[5:]]
def volume(cols,x):return sum((x&v).bit_count()%2 for v in cols)
def answer(name,n):
    return int(n==1) if name=='unique' else int(n>=2) if name=='majority' else n
def qd(x):return Q[x]^polar(A,30,x)
def dump(path,obj):
    Path(path).write_text(json.dumps(obj,separators=(',',':'))+'\n')
def census():
    """Independently rebuild the previous pinned masking and multiplicities."""
    prior={int(m):int(n) for m,n in (r.split() for r in Path('source/pins.tsv').read_text().splitlines()[1:])}
    buckets=defaultdict(list)
    for X in combinations(sorted(S-set(P)),3):
        if rank(P+X)!=8:continue
        def code(x):
            a,b,c=x
            return (column[a]&31,column[b]&31,column[c]&31,polar(A,a,b),polar(A,a,c),polar(A,b,c))
        f=min(permutations(X),key=code)
        buckets[code(f)].append(P+f)
    retained={}
    for lifts in buckets.values():
        F=lifts[0]
        # Spanning positive orbit by the eight seed turns.
        R=gram(A,F)
        todo=axes(8);seen=set(todo)
        for v in todo:
            for i,h in enumerate(R):
                w=v^(1<<i)
                if (v&h).bit_count()%2 and w not in seen:
                    seen.add(w);todo.append(w)
        if len(todo)==120:
            m=mask(graph(F))
            assert m not in retained and prior[m]==len(lifts)
            retained[m]=lifts
    assert set(retained)==set(prior) and len(retained)==7632 and sum(map(len,retained.values()))==89208
    assert len(retained[C])==12 and cubeF in retained[C] and twin in retained[25568481]
    return retained

# Every bit j of blocks i records a forbidden dependency of the i-th row
# from the linear sensor with mask j. Row 5 uses the complementary convention
# (the full turn IS local). Only XOR comparisons use the packed signatures.
@lru_cache(None)
def failmask(i,c):
    return 0 if c>>i&1 else sum(1<<x for x in range(1,64) if (x&c).bit_count()%2)
@lru_cache(None)
def rowpack(c):
    return sum(reduce(int.__or__,(failmask(i,v) for j,v in enumerate(c) if j!=i),0)<<(64*i)
               for i in range(5))
def pack(F,local_axes):
    V=table(F)
    inv={a:j for j,a in enumerate(D)}
    return rowpack(tuple(column[x] for x in F)) | sum(1<<(320+inv[V[x]]) for x in local_axes if V[x] in inv)
def bit(i,x):return 1<<(64*i+x)
def project(t,panel):return [int(bool(bit(i,x)&t))^int(i<5) for i,x in panel]
def test_dependencies(F,i,j):
    # direct difference on each site perturbation, in the basis F
    a=D[j];V=table(F)
    out=F[i] if i<5 else a
    dst=list(ones(V.index(out)))
    src=[k for k,x in enumerate(F) if polar(A,a,x)]
    bad=[(s,d) for s in src for d in dst if s!=d and not polar(A,F[s],F[d])]
    return src,dst,bad
def from_outside(c):
    return [volume(c,i) for i in J]
def minimal(family):
    out=[]
    for h in sorted(set(family),key=lambda x:(x.bit_count(),x)):
        if all(g&h!=g for g in out):out.append(h)
    return tuple(out)
def solve(family):
    """Count minimum hitting sets exactly. Branch on FIRST chosen element."""
    C=minimal(family)
    if 0 in C:return None
    @lru_cache(None)
    def rec(U):
        if not U:return (0,1,0)
        best=500;n=0;example=0;ban=0
        for i in ones(U[0]):
            b=1<<i
            child=tuple(sorted({h&~ban for h in U if not h&b},key=lambda x:(x.bit_count(),x)))
            if not child or child[0]:
                k,r,y=rec(child)
                if k+1<best:best,n,example=k+1,0,y|b
                if k+1==best:n+=r
            ban|=b
        return best,n,example
    return rec(C)
