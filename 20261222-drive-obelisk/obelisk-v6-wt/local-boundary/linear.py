"""Binary linear algebra shared with the earlier beta-relations proof."""
import json
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path

def bits(v):
    while v:
        b=v&-v
        yield b.bit_length()-1
        v-=b
def ids(v):return [i+1 for i in bits(v)]
def count(x):return bin(x).count('1')
def parity(x):return count(x)&1
def fold(items):
    s=0
    for x in items:s^=x
    return s
def reduce_rows(rows):
    piv={};dep=[]
    for n,x in enumerate(rows):
        s=1<<n
        while x:
            i=x.bit_length()-1
            if i not in piv:
                piv[i]=(x,s);break
            y,m=piv[i];x^=y;s^=m
        if not x:dep.append(s)
    return piv,dep
def rank(rows):return len(reduce_rows(rows)[0])
def kernel(rows,n):
    piv,_=reduce_rows(rows)
    for i in range(n):
        if i in piv:continue
        x=1<<i
        for j,(a,_) in sorted(piv.items()):
            if parity(x&a):x|=1<<j
        yield x
def span(base):
    base=list(base)
    for i in range(1<<len(base)):yield fold(base[j] for j in bits(i))
def solve(rows,b):
    piv,_=reduce_rows([a*2+c for a,c in zip(rows,b)])
    assert 0 not in piv
    x=1
    for j,(a,_) in sorted(piv.items()):
        if parity(a&x):x|=1<<j
    return x>>1
def B(a,b):
    return parity(fold(1<<(j^1) for j in bits(a))&b)
def phase(x,y):
    t=0
    while x and y:
        a,b=x%4,y%4
        if a*b and a!=b:t+=1 if (a,b) in ((1,3),(3,2),(2,1)) else -1
        x>>=2;y>>=2
    return t%4
def incidence(M):
    labels=sorted(set(x for l in M for x in l))
    rows=[sum(1<<labels.index(x) for x in l) for l in M]
    deps=reduce_rows(rows)[1]
    return labels,rows,deps
def wedge(a,b):
    return sum((((a if b>>j&1 else 0)^(b if a>>j&1 else 0))&((1<<j)-1))<<(j*(j-1)//2) for j in range(1,max(a,b).bit_length()))
@lru_cache(None)
def positions(w):return [(i,j) for j in range(w) for i in range(j)]
def matrix(form,w):
    K=[0]*w
    for i in bits(form):
        a,b=positions(w)[i]
        K[a]|=1<<b;K[b]|=1<<a
    return K
def constraints(M,v,deps):
    rows=[wedge(v[a],v[b]) for a,b,c in M]
    assert all(v[a]^v[b]==v[c] for a,b,c in M)
    for d in deps:
        word=[x for j in bits(d) for x in M[j]]
        rows.append(fold(wedge(v[x],v[y]) for j,x in enumerate(word) for y in word[j+1:] if x>y))
    return rows
def direct(M,r):
    _,_,deps=incidence(M)
    if not deps:return True # The native B always works on compatible pairs without cycles.
    eq=constraints(M,range(1<<r),deps)
    return any(rank(matrix(k,r))==r for k in span(kernel(eq,r*(r-1)//2)))
def coordinates(K):
    w=len(K)
    def pair(x,y):return parity(fold(K[b] for b in bits(x))&y)
    Q=[1<<i for i in range(w)]
    planes=[]
    while True:
        ab=next(((a,b) for a,b in combinations(Q,2) if pair(a,b)),None)
        if ab is None:break
        a,b=ab;planes.append(ab)
        Q=[x^(a*pair(x,b))^(b*pair(x,a)) for x in Q if x not in ab]
    def send(x):
        return sum((pair(x,b)+2*pair(x,a))<<(2*j) for j,(a,b) in enumerate(planes))
    return send
