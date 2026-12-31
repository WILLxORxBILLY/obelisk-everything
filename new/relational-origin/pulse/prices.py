"""Exact word-contact, history-window and randomized constructions on the two blind twins."""
from itertools import combinations,permutations
from math import comb,factorial
from fractions import Fraction
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'resident'))
from slack import dot,apply,add,rank,product
from resident import inv,save
from route import bank

def projection(n,d):
    if d==n:return [1<<i for i in range(n)]
    if d==1:return [1]*n
    if d==2:return ([1,1,2,2,3,3,1,2][:n])
    extra=[1<<i for i in range(3,d)]
    return [1,2,4,7]+extra+[3,5,6,1][:n-4-len(extra)]
def chart(n,d):
    J,E,U=bank(n);S=projection(n,d)
    assert len(S)==n and rank(S)==d
    V=sorted(set(E+U))
    sig={v:apply(S,v) for v in V}
    assert 0 not in sig.values()
    if d<n:assert list(map(sig.get,E))==list(map(sig.get,U))
    # A d-word c defines an ambient covector w. The actor is B^-1 w.
    W=[sum(dot(s,c)<<i for i,s in enumerate(S))for c in range(1<<d)]
    assert len(set(W))==1<<d
    assert all(dot(c,sig[v])==dot(w,v) for c,w in enumerate(W) for v in V)
    return S,sig,W

def match(slots,choices):
    owner={}
    def find(i,seen):
        for x in choices[i]:
            if x in seen:continue
            seen.add(x)
            if x not in owner or find(owner[x],seen):
                owner[x]=i
                return True
        return False
    for i in slots:
        if not find(i,set()):return None
    return {i:x for x,i in owner.items()}

def history(n,d):
    J,E,U=bank(n);S,sig,W=chart(n,d)
    prices=[]
    for k in range(1,n+1):
        for T in combinations(S,k):
            prices.append(((1<<d)-(1<<(d-rank(T))))//k)
    L=min(prices);assert L==((1<<d)-1)//n
    if not L:return []
    # Use the same words at shared high roots. Reassign only the low values.
    slots=[(i,k)for i in range(n) for k in range(L)]
    for a in range(1,1<<d,2):
        pool=[(a*x)%(1<<d)for x in range(1,1<<d)]
        M=match(slots,{p:[c for c in pool if dot(S[p[0]],c)]for p in slots})
        if M is None:continue
        A=[{v:W[M[i,k]] for i,v in enumerate(E)}for k in range(L)]
        reserved={M[i,k]for i,k in slots if i>=4}
        low=[p for p in slots if p[0]<4]
        D=match(low,{p:[c for c in pool if c not in reserved and dot(sig[U[p[0]]],c)]for p in low})
        if D is None:continue
        for (i,k),c in D.items():A[k][U[i]]=W[c]
        for F in E,U:
            assert len({r[v]for v in F for r in A})==n*L
            assert all(dot(r[v],v)for r in A for v in F)
        return A
    raise AssertionError((n,d,L))

def uniform(n,d):
    J,E,U=bank(n);S,sig,W=chart(n,d)
    assert len(set(S))==n
    # Factor the regular positive pairing graph on all d-bit nonzero words.
    V=range(1,1<<d)
    choices={i:[j for j in V if dot(i,j)]for i in V}
    out=[]
    for _ in range(1<<(d-1)):
        m=match(V,choices)
        assert len(set(m.values()))==len(V)
        for i,j in m.items():choices[i].remove(j)
        out.append({v:W[m[s]]for v,s in sig.items()})
    assert not any(choices.values())
    for F in E,U:
        assert all(len({r[v]for v in F})==n for r in out)
        for v in F:
            assert sorted(r[v]for r in out)==sorted(w for w in W if dot(v,w))
    return out

def cycles(n):
    # Canonical nontrivial directed cycles, rooted at their smallest index.
    for k in range(2,n+1):
        for T in combinations(range(n),k):
            for tail in permutations(T[1:]):yield (T[0],)+tail
def cyclecols(n,C):
    A={x:y for x,y in zip(C,C[1:]+C[:1])}
    return [(1<<i)^(1<<A.get(i,C[0])) for i in range(n)]
def cycleprice(n):
    m=0
    for C in cycles(n):
        H=cyclecols(n,C)
        assert rank(H)==n-1 and all(dot(h,1<<i)and h.bit_count()==2 for i,h in enumerate(H))
        z=0;path=[]
        while z not in path:
            path.append(z);z=(H[z]^(1<<z)).bit_length()-1
        assert path[path.index(z):]==list(C)
        assert all((H[i]^(1<<i))>>C[0]&1 for i in set(range(n))-set(C))
        if n<6:
            assert sum(all(H[i]>>j&1 for i,j in enumerate(p)) for p in permutations(range(n)))==2
        m+=1
    assert m==sum(comb(n,k)*factorial(k-1)for k in range(2,n+1))
    return m
def run(n):
    J,E,U=bank(n);q=cycleprice(n);out=[]
    print(n,'cycle choices',q,'optimal committed route miss at hit rank n-1',Fraction(1,q))
    for d in range(1,n+1):
        S,sig,W=chart(n,d);L=history(n,d);r=uniform(n,d) if L else []
        K=1<<(d-1)
        if not L:
            for F in (E,U):
                sets=[{w for w in W if dot(v,w)} for v in F]
                assert all(len(t)==K for t in sets)
                assert max(len(a&b)for a,b in combinations(sets,2))<=K
        print(n,d,'fixed covectors',S,'history batches',len(L),'stale minimax',Fraction(1,K),'common seed rows',len(r))
        out.append(dict(d=d,S=S,window=L,first=r[:2],K=K))
    return dict(rank=n,cycles=q,frames=[E,U],B=J,rows=out)
if __name__=='__main__':
    for n in range(2,6):cycleprice(n)
    save('prices.json',json.dumps([run(6),run(8)],separators=(',',':'))+'\n')
