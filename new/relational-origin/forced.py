"""Independently enumerate actor deletions, histories of parity, and symmetry orbits."""
from occurrence import B
from itertools import product,combinations
from collections import Counter,deque
import json
from pathlib import Path

def reach(n,allowed,x):
    seen={x}
    todo=[x]
    while todo:
        z=todo.pop()
        for a in allowed:
            if B(z,a) and z^a not in seen:
                seen.add(z^a)
                todo.append(z^a)
    return seen

def Q(v):return ((v & (v>>1))&0x55).bit_count()%2

def zeros(n,p):
    return frozenset(v for v in range(1,1<<n) if Q(v)==B(p,v))

def masks(n):
    V=range(1<<n)
    d=2**(n-1)-2**(n//2-1)-1
    return {s for i in V if len(s:=zeros(n,i))==d}

def span(rows):
    basis={}
    for v in rows:
        while v:
            i=v.bit_length()-1
            if i in basis:v^=basis[i]
            else:
                basis[i]=v
                break
    return basis

def parity(n):
    P=range(1,1<<n)
    triangles={sum(1<<(u-1) for u in (a,b,a^b)) for a,b in combinations(P,2) if B(a,b)}
    r=len(span(triangles))
    assert r==len(P)-n-int(n>2)
    print('rank',n,'triangle count',len(triangles),'independent',r,'quotient dimension',len(P)-r)
    if n>4:return
    # From each start, explore (current point, actor count vector mod 2)
    # until no new pairs appear, including arbitrarily long histories.
    for x in P:
        todo=deque([(x,0)])
        seen={(x,0)}
        while todo:
            z,s=todo.popleft()
            for a in P:
                if not B(a,z): continue
                nxt=z^a,s^(1<<(a-1))
                if nxt not in seen:
                    seen.add(nxt);todo.append(nxt)
        assert len(seen)==len(P)*(1<<r)
        for y,s in seen:
            p=[a for a in P if s>>(a-1)&1]
            d=0
            for a in p:d^=a
            assert d==x^y
            assert (len(p)+sum(B(a,b) for a,b in combinations(p,2)))%2==B(x,y)
    print('all starts, reachable parity pairs per start',len(seen))

def scan(n):
    P=frozenset(range(1,1<<n))
    cuts=masks(n)
    d=2 if n==2 else min(map(len,cuts))
    if n==2:cuts={P-{v} for v in P}
    # Enumerate every deletion; classify disconnection of the actor graph on targets.
    counts=Counter();best=set()
    for b in range(1<<len(P)):
        D=frozenset(x for x in P if (b>>(x-1))&1)
        if len(reach(n,P-D,1))!=len(P):
            counts[len(D)]+=1
            if len(D)==d:
                best.add(D)
                if n==4:
                    for x in P:
                        assert reach(n,P-D,x)==(D if x in D else P-D)
    assert min(counts)==d and best==cuts
    print('rank',n,'all',1<<len(P),'deletions, disconnections by size',sorted(counts.items()))
    if n==4:
        data=[]
        for D in sorted(best,key=sorted):
            assert all(((a in D)^(b in D))==((a^b) in D) for a,b in combinations(P,2) if B(a,b))
            data.append(sorted(D))
        Path('evidence/minima.json').write_text(json.dumps(data,indent=1)+'\n')
        assert all(any((x in D)!=(y in D) for D in best) for x,y in combinations(P,2))
        print('minimum lists separating 1,2', [D for D in data if (1 in D)!=(2 in D)])
def symmetry(n,swap):
    P=frozenset(range(1,1<<n))
    W=frozenset(range(4,1<<n,4))
    orbits=[{1,2},{3}] if swap else [{1},{2},{3}]
    if W:
        orbits+=[set(W),{a^3 for a in W}]
        X={a^1 for a in W};Y={a^2 for a in W}
        orbits+=([X|Y] if swap else [X,Y])
    cuts=[]
    for b in range(1<<len(orbits)):
        D=set().union(*(o for i,o in enumerate(orbits) if b>>i&1))
        if 2 not in reach(n,P-D,1):cuts.append(D)
    minimal=[D for D in cuts if not any(T<D for T in cuts)]
    sizes=sorted(map(len,minimal))
    if swap:
        assert sizes==[{2:3,4:9}.get(n,3*(1<<(n-2)))]
    elif n>=6:assert sizes==[2**(n-1)]*2
    elif n==4:assert min(sizes)==5
    else:assert sizes==[2,2]
    print('rank',n,'unordered' if swap else 'ordered','inclusion-minimum sizes',sizes)

if __name__=='__main__':
    for n in (2,4,6,8):
        if n<=4:scan(n)
        parity(n)
        symmetry(n,False);symmetry(n,True)
        if n in (4,6,8):
            P=frozenset(range(1,1<<n))
            cuts=masks(n)
            assert len(cuts)==2**(n-1)-2**(n//2-1)
            for D in cuts:
                assert reach(n,P-D,min(D))==D
                assert reach(n,P-D,min(P-D))==P-D
            print('rank',n,'elliptic partitions checked',len(cuts))
