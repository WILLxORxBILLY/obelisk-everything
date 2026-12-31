"""Exhaust context kernels via return queries. Split coordinates, matrix arithmetic over Z."""
from collections import Counter,defaultdict
from itertools import product
from control import B,K,paths,act,effect,inc

def count(d,w):
    c=Counter(w)
    return tuple(c[i]-c[-i] for i in range(1,1<<d))

def shifts(d,z,w):
    return sum((1 if a>0 else -1)*B(d,z,abs(a)) for a in w),sum((1 if a>0 else -1)*K(d,z,abs(a))**2 for a in w)

def reverse(w): return tuple(-a for a in reversed(w))

def route(d,z,x):
    if z==x:return ()
    if B(d,z,x): return (z^x,)
    v=next(i for i in range(1,1<<d) if B(d,z,i) and B(d,x,i))
    return z^v,v^x

def retest(d,z,x,u,v):
    p=route(d,z,x)
    a=p+u+reverse(p+u)
    b=p+v+reverse(p+u)
    for w in a,b:
        assert act(d,z,tuple(map(abs,w)))==z
    assert shifts(d,z,a)==(0,0)
    return shifts(d,z,b)

def columns(d):
    r=range(1,1<<d)
    q=1<<(d-1)
    A=[[B(d,i,j) for j in r] for i in r]
    for i,j in product(r,repeat=2):
        assert sum(x*y for x,y in zip(A[i-1],A[j-1]))==(q if i==j else q//2)
    assert all(sum(K(d,i,j)**2 for j in r)==13*q-8 for i in r)
    for i,j in product(r,repeat=2):
        assert act(d,i,route(d,i,j))==j
    print('rank',d,'incidence Gram checked, quadratic column sum',13*q-8)

def audit(d,n):
    r=range(1,1<<d)
    sets=[set() for _ in range(6)]
    representatives=defaultdict(dict)
    for m in range(n+1):
        for w in paths(d,1,m):
            y=act(d,1,w)
            c=count(d,w)
            for j,value in enumerate((w,(y,bool(w)),(y,m),(y,inc(d,1,w)),c,(effect(d,w),c))):
                sets[j].add(value)
            representatives[y].setdefault(c,w)
    print('rank',d,'through',n,'words, use+target, length+target, pointed quadratic, histogram, histogram+effect',list(map(len,sets)))
    for y,v in representatives.items():
        rows={c:list(zip(*(shifts(d,z,w) for z in r))) for c,w in v.items()}
        for c,(u,t) in rows.items():
            assert all(2*sum(B(d,i,j)*u[j-1] for j in r)-sum(u)==(1<<(d-1))*c[i-1] for i in r)
        for j in (0,1):
            assert len({u[j] for u in rows.values()})==len(v)
    # Exhaust all pairs of paths with common ends and actually run every test.
    if (d,n) in [(2,6),(4,3)]:
        groups=defaultdict(list)
        for m in range(n+1):
            for w in paths(d,1,m):groups[act(d,1,w)].append(w)
        cases=0
        for group in groups.values():
            for i,w in enumerate(group):
                for v in group[:i]:
                    tests=list(zip(*(retest(d,z,1,w,v) for z in r)))
                    eq=count(d,w)==count(d,v)
                    for row in tests: assert (not any(row))==eq
                    cases+=len(r)
        print('common-end pair/probe trials, both laws',cases)

if __name__=='__main__':
    for d in (2,4,6):columns(d)
    for d,n in [(2,6),(4,3),(4,5)]:audit(d,n)
    print('plane 2 vs 211, original target 1, complete return shifts by prep', [retest(2,z,1,(2,),(2,1,1)) for z in (1,2,3)])
