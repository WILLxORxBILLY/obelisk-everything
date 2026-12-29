"""Generate the response group using only original seed turns."""
from collections import Counter,deque
from itertools import combinations, permutations
from functools import reduce
from operator import xor
import sys
if not __debug__:
    raise RuntimeError("Enable assertions.")
print("Python",sys.version.split()[0])
def apply(M,x):
    return reduce(xor,(y for i,y in enumerate(M) if x>>i&1),0)
def dot(x,y):
    return (x&y).bit_count()%2
def quad(D,x):
    return (x.bit_count()+sum(dot(x&((1<<i)-1),D[i])
                              for i in range(len(D)) if x>>i&1))%2
def graph(n,edges):
    D=[0]*n
    for i,j in edges:
        D[i]|=1<<j
        D[j]|=1<<i
    return tuple(D)
def closure(D):
    S={1<<i for i in range(len(D))}
    active=list(S)
    while active:
        x=active.pop()
        for i,row in enumerate(D):
            y=x^1<<i
            if dot(x,row) and y not in S:
                S.add(y)
                active.append(y)
    return S
def log2(x):
    assert x>0 and x&(x-1)==0
    return x.bit_length()-1

def bfs(D):
    # Append the i-th actor at right. Only column i changes.
    root=(0,)*len(D)
    length={root:0}
    queue=deque([root])
    while queue:
        Z=queue.popleft()
        for i,row in enumerate(D):
            W=Z[:i]+(Z[i]^apply(Z,row)^1<<i,)+Z[i+1:]
            if W not in length:
                queue.append(W)
                length[W]=length[Z]+1
    return length

def check(D):
    n=len(D)
    R={x for x in range(1<<n) if not apply(D,x)}
    R0={x for x in R if not quad(D,x)}
    r=log2(len(R))
    t=log2(len(R0))
    d=n-r
    S=closure(D)
    H={x for x in R if x^1 in S}
    a=log2(len(H))
    assert H<=R0 and r-a<=1
    allprofiles=len(S)==(2**d-1)*len(H)
    odd=int(t<r and d>=6 and allprofiles)
    def kernel(Z):
        return all(apply(D,apply(Z,x))==0 for x in D)
    group=bfs(D)
    K0=[Z for Z in group if kernel(Z)]
    K1=[Z for Z in K0 if all(x in R0 for x in Z) and
        all(not apply(Z,u) for u in D) and all(not (x>>i&1) for i,x in enumerate(Z))]
    one=[Z for Z in K0 if all(not apply(Z,u) for u in D) and
         all(not apply(D,x) for x in Z) and
         all(not dot(x,apply(Z,x)) for x in range(1<<n))]
    assert set(one)==set(K1)
    assert log2(len(K1))==t*(t-1)//2
    assert log2(len(K0))==a*d+(t if r>t else 0)+odd+t*(t-1)//2
    if n==4 and sorted(x.bit_count() for x in D)==[1,1,1,3]:
        print("Star seed lengths",sorted(group[z] for z in K1))
    return d,r,t,a,len(group),len(K0),len(K1)

def graphs(n):
    pairs=list(combinations(range(n),2))
    taken=set()
    for mask in range(1<<len(pairs)):
        if mask in taken:continue
        edges=[p for i,p in enumerate(pairs) if mask>>i&1]
        D=graph(n,edges)
        reached=1
        for _ in D:
            for i,row in enumerate(D):
                if reached>>i&1:reached|=row
        if reached!=2**n-1:continue
        lookup={ij:i for i,ij in enumerate(pairs)}
        for perm in permutations(range(n)):
            taken.add(sum(1<<lookup[tuple(sorted((perm[i],perm[j])))] for i,j in edges))
        yield D

for n in range(2,6):
    data=Counter(check(D) for D in graphs(n))
    assert sum(data.values())==[1,2,6,21][n-2]
    print('positions',n,'connected shapes',sum(data.values()))
    for row,count in sorted(data.items()):
        print('  (rank, radical, zero charge, translations, responses, old kernel, single kernel)',
               row,'graphs',count)
print('six-position star',check(graph(6,[(0,i) for i in range(1,6)])))
