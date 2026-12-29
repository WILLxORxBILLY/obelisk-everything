"""Check the local certificates and all-run criterion on actual products."""
from collections import Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'sparse'))
from Verify import quotient, submonoids, laws
from Hazards import cycle
from itertools import product
from Completion import mask

def infinite(T,allow):
    # Greatest fixed point of having a changing successor.
    keep=set(range(len(T)))
    while True:
        newer={x for x in keep if any(z in keep and x!=z and allow(x,z) for z in T[x])}
        if newer==keep:return keep
        keep=newer

def inspect(T,e,v,counts):
    S=range(len(v))
    Q=[mask(z for z in S if v[T[x][z]]) for x in S]
    R=list(map(set,T))
    live=infinite(T,lambda x,z:True)
    scc={frozenset(z for z in R[x] if x in R[z]) for x in S}
    changing=[c for c in scc if len(c)>1]
    J=[{T[T[p][x]][q] for p,q in product(S,repeat=2)} for x in S]
    filters={mask(x for x in S if a in J[x]) for a in S}
    for b in filters-{(1<<len(v))-1}:
        bit=lambda x:b>>x&1
        if not all(bit(T[x][y])==bit(x)*bit(y) for x,y in product(S,repeat=2)):continue
        counts['bits']+=1
        pair=lambda x,z:bool(bit(x) and Q[x]^Q[z]==b)
        edges=[(a,z) for a,z in product(S,repeat=2) if v[T[a][z]] and Q[a]^Q[z]==b]
        transition=any(pair(x,z) for x in S for z in R[x])
        assert bool(edges)==transition
        for a,z in edges:
            prev=e
            for _ in range(2*len(v)+1):
                p=T[prev][a]
                if T[p][p]==p:break
                prev=p
            else:raise AssertionError('no idempotent')
            w=T[prev][z]
            assert T[p][w]==T[w][p]==w and T[w][w]==p and bit(p)
            for x in S:
                r=T[x][p]
                assert bit(r)==bit(x)
                assert Q[T[r][w]]==(Q[r]^b if bit(r) else Q[r])
                assert T[T[r][w]][w]==r
            assert {x for x in S if bit(x)}<=live
        if not changing or Q[e]^b in Q:continue
        counts['nonvacuous missing']+=1
        forced=e not in infinite(T,lambda x,z:not pair(x,z))
        exact=all(len(c)==2 and pair(*c) for c in changing)
        assert forced==exact
        if forced:
            counts['forced']+=1
            assert live=={x for x in S if bit(x)}
    return Q,live

def named(avoid):
    def f(a,b):
        if a>b:return f(b,a)
        if a==0:return b
        if b==5:return 5
        if b==4:return 5 if a==4 else 4
        if a==b==1:return 0 if avoid else 2
        return 3 if a!=3 and b==3 else 2
    S=range(6)
    T=[[f(a,b) for b in S] for a in S]
    v=[int(i in (1,3,4)) for i in S]
    assert all(f(a,f(b,c))==f(f(a,b),c) for a,b,c in product(S,repeat=3))
    count=Counter()
    Q,live=inspect(T,0,v,count)
    assert live=={0,1,2,3} and all(f(a,4)==4 for a in live)
    assert all(v[f(x,x)]==0 for x in S)
    assert [f'{r:06b}'[::-1] for r in Q]==['010110','100110','000110','111010','111100','000000']
    assert Q[0]^Q[4] not in Q
    assert all(f(f(x,3),3)==x and Q[f(x,3)]==(Q[x]^Q[4] if x<4 else Q[x]) for x in range(2,6))
    assert v[f(f(1,1),1)]==avoid
    assert (0 in infinite(T,lambda x,z:Q[x]^Q[z]!=Q[4]))==avoid
    print('six rows, t*t =',('1' if avoid else 'e'),'indefinite avoidance',avoid)

def sweep():
    tables=set()
    for c,e,lam in laws(4):
        def mul(x,y):
            z=0
            for i,j in product(range(4),repeat=2):
                if x>>i&y>>j&1: z ^= c[i][j]
            return z
        S=set(range(16))
        t={(x,y):mul(x,y) for x,y in product(S,repeat=2)}
        for sub in submonoids(S,e,t):
            tables.add(quotient(sub,e,t,lambda x:(x&lam).bit_count()%2))
    S={(h,1) for h in (0,3,7,2,6,32,8,24,40,56)}|{(0,2),(0,0)}
    t={(a,b):(cycle(a[0],b[0]),(a[1]*b[1])%4) for a in S for b in S}
    v=lambda x:((x[0]>>4)^(x[0]>>5)^(x[1]>>1))&1
    tables.update(quotient(T,(3,1),t,v) for T in submonoids(S,(3,1),t))
    totals=Counter()
    for T,e,v in tables:inspect(T,e,v,totals)
    print('local and infinite-run checks',len(tables),'tables',sorted(totals.items()))

if __name__=='__main__':
    named(False)
    named(True)
    sweep()
