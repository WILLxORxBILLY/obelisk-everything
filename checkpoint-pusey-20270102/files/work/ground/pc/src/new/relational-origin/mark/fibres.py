"""Independent frame enumeration, endpoint fibres and constructive selector."""
from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations,product as cart
from math import factorial,prod,comb
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'resident'))
from resident import save
from slack import add,apply,rank,dot,product

def frames(n):
    def visit(F,L):
        if len(F)==n:
            yield F
        elif len(L)+len(F)>=n:
            for i,v in enumerate(L):
                yield from visit(F+(v,),[w for w in L[i+1:] if not dot(v,w)])
    return visit((),[x for x in range(1<<n) if x.bit_count()%2])

def sp(n):
    assert n>=0 and n%2==0
    return prod((1<<i)-1 for i in range(2,n+1,2)) << ((n//2)**2)

def sig(v,X):
    return add(dot(x,v)<<i for i,x in enumerate(X))
def parity(W):
    return add(1<<s for s in W)
def blocks(F,X):
    d=defaultdict(int)
    for v in F:d[sig(v,X)]^=v
    return dict(d)
def stabilizer(n,X):
    W=[(1<<n)-1,*X]
    w=rank(W)
    h=w-rank([sig(v,W)for v in W])
    d=n-w-h
    return sp(d)<<(h*d+h*(h+1)//2)
def perms(W):
    return prod(factorial(a) for a in Counter(W).values())

def check(n,A,X):
    # All attainable unsigned histograms by parity, compared with independent counts.
    k=len(X);a=(1<<n)-1
    assert all(dot(a,x) for x in X)
    W=[*X,a];w=rank(W)
    H=stabilizer(n,X)
    assert w==k+1 # this replay uses independent rows only
    count=Counter(tuple(sorted(sig(v,X)for v in F))for F in A)
    assert all(c*perms(t)==H for t,c in count.items())
    P=Counter(parity(t)for t in count.elements())
    # Enumerate all even additions to every observed parity. Full rank is required.
    from itertools import combinations_with_replacement
    for p,size in P.items():
        odd=[v for v in range(1<<k) if (p>>v)&1]
        total=0
        for D in combinations_with_replacement(range(1<<k),(n-len(odd))//2):
            t=tuple(sorted(odd+list(D)*2))
            if rank([(1<<k)|s for s in t])==w:
                assert count[t]>0
                total+=H//perms(t)
        assert total==size
    assert (min(P.values())==1)==(w==n or n==2)
    E=A[0]; assert E==tuple(1<<i for i in range(n))
    t=tuple(sorted(sig(v,X)for v in E));p=parity(t)
    if w==n-1 and n>=4:assert P[p]==1<<(n-3) or count[t]>1
    if n>=4 and k==n-3 and all(x.bit_count()==1 for x in X):
        assert P[p]==3*(1<<(n-3))-2*(n-2)
    d=blocks(E,X)
    for s in range(1<<k):
        b=a
        for i,x in enumerate(X):b=product(E,b,x if s>>i&1 else a^x)
        assert d.get(s,0)==b and dot(a,b)==(p>>s)&1
    K=[v for v in range(1,1<<n) if not sig(v,W)]
    assert (count[t]==1)==all(v.bit_count()==2 for v in K)
    return dict(X=X,rank=w,radical=w-rank([sig(v,W)for v in W]),H=H,scalar=P[p],whole=count[t],
                odd=p.bit_count(),blocks=len(d),classes=len(P),sizes=dict(sorted(Counter(P.values()).items())))

def rows(S,k):
    return tuple(sum(((s>>j)&1)<<i for i,s in enumerate(S))for j in range(k))
def shortest(n):
    for k in range(1,n):
        for S in combinations(range(1<<k),n):
            if add(S)==(1<<k)-1:
                return rows(S,k)
def generate(X,n):
    # Preselect monomials by the signatures in this example. No call discards a dimension.
    a=(1<<n)-1;vals=[a,*X];ids=[0,*[1<<i for i in range(len(X))]];calls=[]
    for m in sorted(range(1,1<<len(X)),key=lambda h:(h.bit_count(),h)):
        if m in ids:continue
        i=m.bit_length()-1
        if m^(1<<i) not in ids:continue
        j=ids.index(m^(1<<i))
        u=vals[j]&X[i]
        if rank(vals+[u])>len(vals):
            vals.append(u);ids.append(m);calls.append((j,i+1))
    assert len(vals)==n
    return calls
def run():
    out={}
    for n in (2,4,6,8):
        a=(1<<n)-1;A=list(frames(n))
        assert len(A)*a*factorial(n)==sp(n)
        X=shortest(n)
        assert len(X)==(1 if n==2 else n.bit_length())
        Y=tuple(1<<i for i in range(n-1))
        panels=[check(n,A,Y[:k])for k in range(n)]
        panels.append(check(n,A,X))
        calls=generate(X,n)
        assert len(calls)==n-1-len(X)
        print(n,len(A),'frames | (hits, whole, scalar, odd, classes)',[(len(p['X']),p['whole'],p['scalar'],p['odd'],p['classes'])for p in panels])
        print('Separated',X,'minimal new vector calls',calls)
        out[n]=dict(frames=A,panels=panels,calls=calls)
    save('frames.json',json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':run()
