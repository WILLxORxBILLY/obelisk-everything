"""Compare the prediction for each hidden relation space to actual labelled tuples."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import prod
import json
assert __debug__

def rank(U):
    k = len(U).bit_length() - 1
    assert 2**k == len(U)
    return k

def all_subspaces(inside):
    done = {frozenset([0])}
    todo = list(done)
    for U in todo:
        for a in inside - U:
            W = U | {u^a for u in U}
            if W not in done:
                done.add(W)
                todo.append(W)
    return done

def pair(x, y):
    return (x & ((y & 85)<<1 | (y & 170)>>1)).bit_count()%2

def forms(m):
    for bits in product((0,1), repeat=m*(m-1)//2):
        D=[0]*m
        for (i,j),bit in zip(combinations(range(m),2),bits):
            D[i]|=bit<<j
            D[j]|=bit<<i
        yield tuple(D)

def sums(rows):
    out = [0]
    for t in rows:
        out += [u^t for u in out]
    return out

def predicted(n,k,r):
    if n < k+2*r: return 0
    return prod((2**d-1)*2**(d-1) for d in range(n,n-k,-2))*prod(
        2**(n-k-j)-2**j for j in range(r))

def check(n,m):
    V = range(1<<n)
    out=defaultdict(Counter)
    B = [[pair(x,y) for y in V] for x in V]
    for roles in product(V,repeat=m):
        gram = tuple(sum(B[x][y]<<i for i,y in enumerate(roles)) for x in roles)
        image=sums(roles)
        K=frozenset(i for i,v in enumerate(image) if v==0)
        out[gram][K]+=1
    tally=Counter()
    for D in forms(m):
        N=frozenset(i for i,v in enumerate(sums(D)) if v==0)
        k=m-rank(N)
        expected={}
        for K in all_subspaces(N):
            r=rank(N)-rank(K)
            cnt=predicted(n,k,r)
            if cnt: expected[K]=cnt
            tally['kernel_tests']+=1
        actual=dict(out.pop(D,{}))
        assert actual == expected,(n,m,D,actual,expected)
        tally['tables_tested']+=1
        tally['achievable_tables']+=bool(actual)
        tally['realisable_kernels']+=len(actual)
        tally['ambiguous_tables']+=len(actual)>1
        tally['labelled_tuples']+=sum(actual.values())
        if D==(6,5,3) and n==4:
            assert expected=={frozenset([0,7]):120,frozenset([0]):360}
            tally['triangle_zero']=expected[frozenset([0,7])]
            tally['triangle_active']=expected[frozenset([0])]
    assert not out and tally['labelled_tuples']==2**(n*m)
    return tally

rows=[]
total=Counter()
for n in (0,2,4,6):
    for m in range(1,4 if n==6 else 5):
        t=check(n,m)
        total.update(t)
        rows.append(dict(ambient_dimension=n,roles=m,**t))
print(json.dumps(dict(status="PASS",scope="Every ordered tuple of 1 to 4 roles for n=0,2,4 and 1 to 3 roles for n=6. Includes zero tables as controls.",totals=total,rows=rows),indent=2))
