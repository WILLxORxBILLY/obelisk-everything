"""Exhaustive low-width quotient test. Uses binary rows, with bit i denoting column i."""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
from functools import lru_cache
import json

def bit(i):return 1<<i
def parity(x):return bin(x).count('1')%2
def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x-=b

def elim(rows):
    piv={};deps=[]
    for i,x in enumerate(rows):
        src=bit(i)
        while x:
            j=x.bit_length()-1
            if j not in piv:
                piv[j]=x,src
                break
            row,c=piv[j]
            x^=row;src^=c
        if not x:deps.append(src)
    return piv,deps

def rank(rows):return len(elim(rows)[0])
def null(rows,n):
    piv,_=elim(rows)
    for i in range(n):
        if i in piv:continue
        x=bit(i)
        for j,(r,_) in sorted(piv.items()):
            if parity(r&x):x|=bit(j)
        yield x

def span(basis):
    out=[0]
    for x in basis:out += [y^x for y in out]
    return out
def read():
    d=json.loads(Path('witness.json').read_text())
    return [tuple(l) for l in d['triples']],d['permutation'],set(d['minus'])

def data(m):
    labels=sorted(set(x for l in m for x in l))
    assert rank(labels)==6
    rows=[sum(bit(labels.index(x)) for x in l) for l in m]
    native=[sum(bit(i) for i,x in enumerate(labels) if x&bit(j)) for j in range(6)]
    extra=[]
    for v in null(rows,len(labels)):
        if rank(native+extra+[v])>6+len(extra):extra.append(v)
    deps=elim(rows)[1]
    # Turn each parity constraint into pairs of crossing endpoints by cancelling
    # adjacent equal letters after moving the second occurrence left.
    swaps=[]
    for d in deps:
        w=[x for j in bits(d) for x in m[j]]
        pairs=[]
        while w:
            a=w.pop();i=w.index(a)
            pairs.extend((a,y) for y in w[i+1:]);w.pop(i)
        swaps.append(pairs)
    return labels,extra,swaps

def spaces(extra):
    U=sorted(span(extra))
    yield ()
    for a in U[1:]:yield (a,)
    for a,b in combinations(U[1:],2):
        if b < (a^b): yield (a,b)

@lru_cache(None)
def wedge(x,y):
    # Coordinates ordered by upper endpoint.
    if not x or not y:return 0
    z=0
    for j in range(1,max(x,y).bit_length()):
        v=(x if y>>j&1 else 0)^(y if x>>j&1 else 0)
        z|=(v&(bit(j)-1))<<(j*(j-1)//2)
    return z

def equations(m,labels,swaps,U):
    v=list(range(64))
    for j,z in enumerate(U):
        for i in bits(z):v[labels[i]]|=bit(6+j)
    eq=[]
    for a,b,c in m:
        assert v[a]^v[b]==v[c]
        eq.append(wedge(v[a],v[b]))
    for pairs in swaps:
        r=0
        for a,b in pairs:r^=wedge(v[a],v[b])
        eq.append(r)
    return eq,v

@lru_cache(None)
def positions(n):return [(i,j) for j in range(n) for i in range(j)]
def matrix(a,n):
    K=[0]*n
    for k in bits(a):
        i,j=positions(n)[k];K[i]|=bit(j);K[j]|=bit(i)
    return K

def solve(m,full=False):
    labels,extra,swaps=data(m)
    if full:print('Active labels',len(labels),'presentation dimension',6+len(extra),'line dependencies',len(swaps))
    hist=Counter();sizes=Counter()
    for U in spaces(extra):
        n=6+len(U);sizes[n]+=1
        eq,v=equations(m,labels,swaps,U)
        base=list(null(eq,n*(n-1)//2))
        for k in span(base):
            rk=rank(matrix(k,n))
            hist[n,rk]+=1
            if 2*n-rk<=8:return n,k,v
    if full:
        h=bit(len(extra))-1
        assert [sizes[i] for i in (6,7,8)]==[1,h,h*(h-1)//6]
        for n in (6,7,8):
            print('u =',n,'quotients',sizes[n],'rank needed',2*n-8,'rank histogram',sorted((r,t) for (i,r),t in hist.items() if i==n))
        print('Visited',sum(hist.values()),'quotient/form pairs. No four-qubit lift.')
    return None

if __name__=='__main__':
    assert __debug__
    m,f,neg=read()
    assert solve(m,True) is None
    drops=[]
    for i in range(len(m)):
        s=solve(m[:i]+m[i+1:])
        assert s is not None, i
        n,k,v=s
        drops.append(dict(line=i+1,u=n,form=k,labels=v))
    print('Single deletions with four-qubit witnesses',len(drops))
    if not Path('deletions.json').exists():Path('deletions.json').write_text(json.dumps(drops)+'\n')
    assert json.loads(Path('deletions.json').read_text())==drops
