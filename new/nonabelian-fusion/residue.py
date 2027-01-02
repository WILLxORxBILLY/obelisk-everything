"""Reconstruct partition algebras directly from symmetric exchange matrices at 5."""
from itertools import combinations, combinations_with_replacement, product
from math import prod
import numpy as np

def partitions(n):
    if n==0:
        yield ()
        return
    for p in partitions(n-1):
        for i,b in enumerate(p): yield p[:i]+(b+(n-1,),)+p[i+1:]
        yield p+((n-1,),)

def meet(p,q):
    return tuple(sorted(tuple(sorted(set(a)&set(b))) for a,b in product(p,q) if set(a)&set(b)))

def insert(basis,x):
    x=x.copy()
    while x.any():
        i=int(x.nonzero()[0][0])
        if i not in basis:
            basis[i]=x*pow(int(x[i]),-1,5)%5
            return True
        x=(x-basis[i]*x[i])%5
    return False

def closure(gens,E,coords):
    todo=[E]
    base={}
    while todo:
        x=todo.pop()
        if insert(base,x[coords]): todo.extend(x@g%5 for g in gens)
    return base

fib=[0,1]
for _ in range(14): fib.append(fib[-1]+fib[-2])
def predicted(p,q):
    # An edge with m atomic taus supplies F_(m-1) vacuum copies and F_m tau copies.
    cells={(i,j):len(set(a)&set(b)) for i,a in enumerate(p) for j,b in enumerate(q)
           if set(a)&set(b)}
    dim=prod(fib[2*m-1] for m in cells.values())-prod(fib[m-1]**2 for m in cells.values())
    extra=0
    for i,j in combinations(range(len(p)),2):
        for c,d in combinations(range(len(q)),2):
            rect={(i,c),(j,d),(i,d),(j,c)}
            if rect<=cells.keys():
                extra+=2*prod(fib[m]*fib[m-1] if e in rect else fib[m-1]**2 for e,m in cells.items())
    return dim, extra

def check(n,fixed,examples=None):
    paths=[(0,*p) for p in product(range(2),repeat=n)
           if all(a or b for a,b in zip((0,*p),p))]
    d=len(paths)
    E=np.eye(d,dtype=np.int64)
    coords=tuple(zip(*[(i,j) for i,x in enumerate(paths)
                       for j,y in enumerate(paths) if x[-1]==y[-1] and (not fixed or x[-1]==1)]))
    assert len(coords[0])==(fib[n]**2 if fixed else fib[2*n-1])
    def swap(j):
        # Nonorthogonal gauge. P_vac has two repeated rows (4,2) in a mixed block.
        P=np.zeros_like(E)
        for i,x in enumerate(paths):
            if x[j-1]!=x[j+1]: continue
            if not x[j-1]: P[i,i]=1
            else:
                for h,y in enumerate(paths):
                    if x[:j]+x[j+1:]==y[:j]+y[j+1:]: P[h,i]=(4,2)[x[j]]
        assert np.array_equal(P@P%5,P)
        return (2*P-E)%5
    S=[swap(i) for i in range(1,n)]
    for i,g in enumerate(S):
        assert np.array_equal(g@g%5,E)
        for j,h in enumerate(S):
            if abs(i-j)==1: assert np.array_equal(g@h@g%5,h@g@h%5)
            else: assert np.array_equal(g@h%5,h@g%5)
    trans={}
    for i,j in combinations(range(n),2):
        trans[i,j]=S[i] if j==i+1 else S[j-1]@trans[i,j-1]@S[j-1]%5
    B={}
    for p in (partitions(n) if examples is None else dict.fromkeys(t for pair in examples for t in pair)):
        g=[trans[i,j] for b in p for i,j in combinations(b,2)]
        B[p]=closure(g,E,coords)
        assert len(B[p])==prod(fib[2*len(b)-1] for b in p)-(prod(fib[len(b)-1]**2 for b in p) if fixed else 0)
    ct=0
    for p,q in (combinations_with_replacement(B,2) if examples is None else examples):
        union=B[p].copy()
        for v in B[q].values(): insert(union,v)
        dim=len(B[p])+len(B[q])-len(union)
        if fixed:
            normal,excess=predicted(p,q)
            assert dim==normal+excess,(p,q,n,dim,normal,excess)
            if examples: print('   measured intersection, cells, extra:',dim,normal,excess)
        else: assert dim==len(B[meet(p,q)]),(n,p,q,dim)
        ct+=1
    print('F5 residue', 'tau' if fixed else 'free', 'strands, ambient, partitions, pairs checked:',n,len(coords[0]),len(B),ct)

for fixed in (False,True):
    for n in range(2,7): check(n,fixed)
# All four cells are composite. Vary the first multiplicity, add a compulsory
# spectator, or add two spectator cells constrained only by total charge.
def grid(a=2,tail=()):
    x,y,z,t=tuple(range(a)),(a,a+1),(a+2,a+3),(a+4,a+5)
    return ((x+y,z+t)+tail,(x+z,y+t)+tail)
for n,example in ((8,grid()),(9,grid(3)),(9,grid(tail=((8,),))),(10,grid(tail=((8,),(9,))))):
    check(n,True,[example])
# Independent positive flow control by counting pairs of edge characters.
def totals(x):
    a,b,c,d=x
    return tuple(v%3 for v in (a+b,c+d,a+c,b+d))
edges=list(product(range(3),repeat=4))
assert sum(totals(a)==totals(b) for a,b in product(edges,repeat=2))==243
print('Four-cycle Rep(Z/3), direct dimension 243 vs 81')
