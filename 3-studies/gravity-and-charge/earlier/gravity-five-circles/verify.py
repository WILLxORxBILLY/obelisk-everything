"""Exact checks independent of the Lean argument. Units c=1."""
from itertools import product, combinations, permutations
from collections import Counter
from sympy import Matrix, diag, eye, simplify, sqrt, Rational, symbols, expand

eta=diag(-1,1,1,1)
U=[Matrix([2,x,y,z]) for x,y,z in product([1,-1],repeat=3) if x*y*z==1]
frame=Matrix.hstack(*U)
G=frame.T*eta*frame
assert abs(frame.det())==32
assert G==Matrix(4,4,lambda i,j: -1 if i==j else -5)
def dot(v,w):return (v.T*eta*w)[0]
def vec(i,j):return (U[j]-5*U[i])/sqrt(24)
dirs=list(permutations(range(4),2))
for i,j,k in permutations(range(4),3):
    w,z=vec(i,j),vec(i,k)
    b=(6*z-5*w)/sqrt(11)
    assert (dot(w,w),dot(z,z),dot(w,z))==(1,1,Rational(5,6))
    assert (dot(w,b),dot(b,b),dot(w,U[i]),dot(b,U[i]))==(0,1,0,0)
print('Timelike frame determinant',frame.det(), 'and all rest-plane bases verified.')
coords=list(combinations(range(4),2))
def row(i,j):
    a=[0]*10
    a[i]=-5
    a[4+coords.index(tuple(sorted((i,j))))]=1
    return Matrix([a])
def graph_rank(edges):
    seen=set()
    neighbors=[{i} for i in range(4)]
    for i,j in edges:
        seen.add(tuple(sorted((i,j))))
        if (j,i) in edges:
            join=neighbors[i]|neighbors[j]
            for w in join: neighbors[w]=join
    return len(seen)+4-len({frozenset(x) for x in neighbors})
def rank(rows):
    if not rows:return 0
    return Matrix.vstack(*rows).rank()
table=Counter()
for m in range(13):
    for edges in combinations(dirs,m):
        r=rank([row(*d) for d in edges])
        assert r==graph_rank(edges)
        table[m,r]+=1
assert sum(table.values())==4096
assert table[9,9]==128 and all(table[m,9]==0 for m in range(9))
print('All 4,096 directed subsets agree with the rank formula.')
print('Complete subsets by size:',{m:table[m,9] for m in range(9,13)})
labels=['ABC','ABD','BAC','CAD','DAB']
scans=[tuple('ABCD'.index(a) for a in w) for w in labels]
def angular(ids):
    return [r for i,j,k in ids for r in (row(i,j),6*row(i,k)-5*row(i,j))]
def rnk(ids):return rank(angular(ids))
assert rnk(scans)==9
print('Five circles rank:',rnk(scans),'  Any one omitted:')
for s in scans:
    sub=[t for t in scans if t!=s]
    hidden=Matrix.vstack(*angular(sub)).nullspace()
    v=next(v for v in hidden if any(Matrix.vstack(*angular([s]))*v))
    assert all(x==0 for x in Matrix.vstack(*angular(sub))*v)
    print(labels[scans.index(s)],rnk(sub),'hidden vector',list(v))
print('Rank for all 32 scan masks (ABC has weight 1):')
print([rnk([s for j,s in enumerate(scans) if mask&(1<<j)]) for mask in range(32)])
# Count the best possible number of accessible circles among all 12 choices.
catalog=[(i,j,k) for i in range(4) for j,k in combinations([j for j in range(4) if j!=i],2)]
def edgesOf(planes): return set((i,j) for i,a,b in planes for j in (a,b))
counts=Counter(graph_rank(edgesOf(z)) for z in combinations(catalog,5))
print('All 792 five-circle sets by rank:', sorted(counts.items()))
assert max(graph_rank(edgesOf(z)) for z in combinations(catalog,4))<=8
# Counterexample used in the interactive view, one local circle.
for strength in [0,Rational(1,8)]:
    results=[]
    for sign in [-1,1]:
        x,y=Rational(3,5),sign*Rational(4,5)
        assert x*x+y*y==1
        results.append((5*x/4,5*(x/4+strength*y)))
    print('Energy and geometry totals, N=5:',results)
    assert (results[0][1]<1<=results[1][1])==bool(strength)
