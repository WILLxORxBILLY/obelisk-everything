"""Two independent constructions of the rank-six bank. Integers are little-endian."""
from source.model import axes,ones,sum2,gram,polar,rank,charge,close,cube,rows,table,turn
from itertools import combinations,permutations,product
from pathlib import Path
from collections import Counter
from functools import cache
import sys,json,hashlib
assert __debug__
small=(36,20,11,4,2,1)
big=rows(cube)
def dot(x,y):return (x&y).bit_count()&1
def H(x):return x^(15*dot(x,15))
def put(k,obj):Path('data/'+k+'.json').write_text(json.dumps(obj,separators=(',',':'))+'\n')
def orthos(n):
    def rec(f,L):
        if len(f)==n:yield f
        for j,x in enumerate(L):
            yield from rec(f+[x],[y for y in L[j+1:] if not dot(x,y)])
    return rec([],[x for x in range(1<<n) if dot(x,x)])
def unpack(n,d):
    C=[[int(i==j)<<i for j in range(n)] for i in range(n)]
    T=list(combinations(range(n-1),3))
    for t in ones(d):
        for a,b,c in permutations(T[t]+(n-1,),3):C[a][b]^=1<<c
    return C
def apply(M,x):return sum2(M[i] for i in ones(x))
def op(C,x):return [apply(row,x) for row in C]
def residual(C,x):
    P=op(C,x)
    return [apply(P,v)^v for v in P]
def panel(n,d):
    C=unpack(n,d)
    if any(any(residual(C,x)) for x in axes(n)):return None
    return sum(1<<i for i,(x,y) in enumerate(combinations(axes(n),2)) if any(residual(C,x+y)))
def MA(F,x,y):return sum2(f for f in F if dot(f,x) and dot(f,y))
def encode(F):
    return sum(dot(MA(F,x,y),z)<<j for j,(x,y,z) in enumerate(combinations(axes(len(F)-1),3)))
def six():
    A=table(small);Q=charge(small)
    inv=[A.index(x) for x in range(64)]
    E=axes(6);U=list(map(H,E))
    actual={}
    bank=close(A,E)
    for F in orthos(6):
        d=encode(F)
        assert d not in actual and all(op(unpack(6,d),x)==[MA(F,x,y) for y in E] for x in E)
        actual[d]=F
    allD={d:m for d in range(1024) if (m:=panel(6,d))!=None}
    assert {d for d,m in allD.items() if m==0}==set(actual) and len(actual)==32
    odd=[d for d,F in actual.items() if all(Q[x] for x in F)]
    lawful=sorted(d for d in odd if close(A,actual[d])==bank)
    print('Rank six positive bank',len(bank),'odd frames',len(odd),'same closure',lawful,'defect-span rank',rank(lawful))
    assert encode(E) in lawful and encode(U) in lawful
    tests=[3,5,9]
    trials=[]
    for d,m in sorted(allD.items()):
        C=unpack(6,d)
        rs=[residual(C,x) for x in range(64)]
        bad=[x for x,t in enumerate(rs) if any(t)]
        if m:
            assert len(bad)==36 and {rank(rs[x]) for x in bad}=={2}
            assert sum(32*(64-2**(6-rank(a))) for a in rs)==27*2048
            assert set(bad)&set(tests)
        trials.append(dict(code=d,fail=m,frame=actual.get(d),positive=d in lawful,bad=bad,ops=C))
    # Anchors must all be positive *launches*, in the declared stationary bank.
    # Find the smallest set of full direction tests for the 20 survivors.
    def choose(menu):
        for i in range(1,6):
            for P in combinations(menu,i):
                if all(not t['fail'] or set(P).intersection(t['bad']) for t in trials):return P
    sharp=choose(sorted(A[x] for x in bank))
    print('Additional whole tests, any positive launch',sharp,'physical inputs',tuple(inv[x] for x in sharp))
    # Actual positive x, second input and fixed scalar reader. Every reuse is computed live.
    best={}
    false=[t for t in trials if t['fail']]
    for x in sorted(bank):
        rr=[residual(t['ops'],A[x]) for t in false]
        for y,z in combinations(sorted(bank),2):
            mask=sum(dot(A[z],apply(t,A[y]))<<i for i,t in enumerate(rr))
            best.setdefault(mask,(x,y,z))
    best.pop(0,None)
    universe=(1<<20)-1
    def cover(L):
        for size in range(1,5):
            @cache
            def solve(U,r):
                if not U:return []
                if not r:return None
                for b in L:
                    if b&U&-U:
                        a=solve(U&~b,r-1)
                        if a!=None:return [b]+a
            ans=solve(universe,size)
            if ans:return [L[b] for b in ans]
    scalars=cover(best)
    print('Positive scalar residual panels',scalars,'distinct nonzero masks',len(best),'max caught',max(m.bit_count() for m in best))
    assert scalars and len(sharp)>0
    return dict(rows=small,trials=trials,selectors=sharp,positive=scalars,reference=tests)
def allowed(n):
    E=list(combinations(range(n),2))
    sets={}
    for S in combinations(range(n),3):
        for T in combinations(sorted(set(range(n))-set(S)),3):
            if S<T:
                mask=sum(1<<E.index(tuple(sorted(e))) for e in product(S,T))
                sets[mask]=S+T
    return sets
def contains(n,E,m):
    nei=[0]*n
    for i in ones(m):
        a,b=E[i]
        nei[a]|=1<<b;nei[b]|=1<<a
    return any((a&b&c).bit_count()>=3 for a,b,c in combinations(nei,3))
def census(directory):
    root=Path(directory)
    opt={}
    for line in (root/'panels.txt').read_text().splitlines():
        n,maximum,minimum,count,mask=map(int,line.split())
        assert maximum+minimum==n*(n-1)//2 and minimum==mask.bit_count()
        opt[n]=(minimum,count,mask)
    report=[]
    for n in range(3,10):
        path=root/('r'+str(n))
        tab={int(d):int(w) for d,w in (s.split() for s in path.read_text().splitlines())}
        assert len(tab)==sum(1 for _ in path.open())
        if n<=6:assert tab=={d:v for d in range(1<<len(list(combinations(range(n-1),3)))) if (v:=panel(n,d))!=None}
        # Check all small rows and deterministic samples of larger output independently.
        for d in sorted(tab)[::max(1,len(tab)//600)]:
            assert panel(n,d)==tab[d]
        hist=Counter(tab.values())
        E=list(combinations(range(n),2));required=allowed(n)
        assert all(m in hist for m in required)
        assert all(contains(n,E,m) for m in hist if m)
        m,c,x=opt.get(n,(0,1,0))
        assert all(x&z for z in hist if z)
        # Orthogonal group order via the number of possible first columns.
        order=1
        for j in range(1,n+1):order*=2**(j-1)-int(j%2==1 and j>1)
        import math
        assert hist[0]==order//math.factorial(n)
        if n<=7:
            assert sum(all(set(ones(z)).intersection(L) for z in required) for L in combinations(range(len(E)),m))==c
        data=dict(n=n,forms=len(tab),frames=hist[0],supports=len(hist)-1,bicliques=len(required),
                  minimum=m,count=c,panel=[E[i] for i in ones(x)],sha256=hashlib.sha256(path.read_bytes()).hexdigest())
        report.append(data)
        print(n,len(tab),hist[0],len(hist)-1,len(required),m,c,'example',data['panel'])
    return report
if __name__=='__main__':
    put('six',six())
    put('panels',census(sys.argv[1]))
