"""Exact binary checks. Each integer is one packed binary vector. No dependencies."""
from itertools import combinations, product
from functools import lru_cache, reduce
from operator import xor
from collections import Counter
if not __debug__:raise RuntimeError("Assertions required")

def reduce_row(x,p):
    for v in p:
        if x & (1<<(v.bit_length()-1)): x ^= v
    return x
def basis(rows):
    p=[]
    for x in rows:
        y=reduce_row(x,p)
        if y:p.append(y)
    return p
def rank(rows):return len(basis(rows))
def graphs(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        a=[0]*n
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:
                a[i]|=1<<j; a[j]|=1<<i
        yield tuple(a)
def isolate(a,i=0):
    ones=(1<<len(a))-1
    return tuple(x^a[i]^(((x>>i)&1)*ones) for x in a)
def switch_check():
    total=0; special=0
    for n in range(1,7):
        for a in graphs(n):
            b=basis(a)
            e=int(not reduce_row((1<<n)-1,b))
            special+=e
            assert len(b)%2==0
            assert (len(set(a))==2**len(b))==all(x^y in a for x in a for y in a)
            for i in range(n):
                k=isolate(a,i)
                assert len(b)==rank(k)+2*e
                assert e==bool(reduce_row(a[i],basis(k)))
                total+=1
    print('Binary tables n=1..6, all',sum(2**(n*(n-1)//2) for n in range(1,7)),
          'exceptional',special,'rooted comparisons',total)
def spaces(vectors):
    sets={frozenset({0})}
    for v in vectors:
        sets |= {s|frozenset(x^v for x in s) for s in sets}
    return sets
@lru_cache(None)
def options(a):
    n=len(a)
    radical=[u for u in range(1<<n) if all(bin(u&x).count('1')%2==0 for x in a)]
    original=tuple(1<<i for i in range(n))
    return tuple(tuple(reduce_row(e,p) for e in original) for p in map(basis,spaces(radical)))
def labelwords(parts,masks):
    # Each enabled factor is free to choose any one of its local names.
    out=[]
    for c in masks:
        choices=[P if c>>i&1 else (0,) for i,P in enumerate(parts)]
        out.extend(reduce(xor,v,0) for v in product(*choices))
    return out
def test(A,masks):
    sizes=list(map(len,A))
    shifts=[sum(sizes[:i]) for i in range(len(A))]
    T=sum(sizes)
    E=sum((rank(a)-rank(isolate(a)))//2<<i for i,a in enumerate(A))
    h=rank(m&E for m in masks)
    R=sum(rank(isolate(a))//2 for a in A)+h
    low=bin(E).count('1')-h
    high=T-len(A)+rank(masks)-2*R
    # Direct Gram matrix of the requested words, before any quotients.
    words=labelwords([tuple(1<<(j+s) for j in range(n)) for s,n in zip(shifts,sizes)],masks)
    gram=[q<<s for a,s in zip(A,shifts) for q in a]
    def image(w):return reduce(xor,(g for i,g in enumerate(gram) if w>>i&1),0)
    gramrows=[sum((bin(image(w)&v).count('1')%2)<<k for k,v in enumerate(words)) for w in words]
    assert rank(gramrows)==2*R
    got=set(); count=0
    for choice in product(*map(options,A)):
        actual=labelwords([tuple(x<<s for x in part) for part,s in zip(choice,shifts)],masks)
        z=rank(actual)-2*R
        if all(rank(p)==rank(a) for p,a in zip(choice,A)):assert z==low
        got.add(z);count+=1
    assert got==set(range(low,high+1)),(A,masks,got,low,high)
    return count
def range_check():
    for n,t in [(3,2),(2,3)]:
        menus=[m for m in range(1,1<<(2**t-1))]
        menus=[tuple(i for i in range(1,2**t) if m>>(i-1)&1) for m in menus]
        menus=[m for m in menus if reduce(int.__or__,m)==2**t-1]
        pool=[a for l in range(1,n+1) for a in graphs(l)]
        cases=sum(test(A,m) for A in product(pool,repeat=t) for m in menus)
        print(t,'sites, 1..',n,'local names, all',len(menus),'covering nonzero-mask menus,',
              len(menus)*len(pool)**t,'table/menu combinations,',cases,'kernel choices')
def actual_qubits():
    # Real X/Z strings, one local letter per enabled site, arbitrary t<=9.
    for t in range(1,10):
        for h in range(1,t+1):
            masks=[2**t-1]+[1<<j for j in range(h-1)]
            words=labelwords([(1<<j,1<<(j+t)) for j in range(t)],masks)
            B=basis(words)
            def symp(u,v):return bin(((u>>t)&v)^((v>>t)&u)).count('1')%2
            rr=rank(sum(symp(u,v)<<j for j,v in enumerate(B)) for u in B)
            assert (rr,len(B)-rr)==(2*h,t-h)
            if t==3:print('3 sites X/Z, masks',masks,'labels',len(words),'coherent levels',1<<h,'flags at minimum',1<<(t-h))
    print('45 X/Z checks through nine sites passed')
def classical_rigidity():
    for q in [2,4,8]:
        m=q*q
        chars=[[(-1)**(bin(i&j).count('1')%2) for j in range(m)] for i in range(m)]
        for d in range(m):
            for x in range(m):
                for y in range(m):
                    assert sum(chars[x][p]*chars[y][p^d] for p in range(m))==(x==y)*m*chars[x][d]
        print('separable character strategy, q',q,'exact moments',m**3)
if __name__=='__main__':
    switch_check();range_check();actual_qubits();classical_rigidity()
