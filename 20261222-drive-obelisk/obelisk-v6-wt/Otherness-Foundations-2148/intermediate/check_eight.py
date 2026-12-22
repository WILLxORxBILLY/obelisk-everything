"""Eight-endpoint exact strength at every horizon, standard Python 3.9+."""
from itertools import combinations,product
def parity(x):
    return bin(x).count("1")%2
Z=(0,1,3,6,7,4,5,2)
for u in range(1,8):
    assert parity(u&Z[u])==1
for u,v in combinations(range(1,8),2):
    assert parity(u&Z[v])!=parity(v&Z[u])
def row(t,x):
    return [(-1)**parity(y&Z[x^y]) if 0<x^y<=t else 0 for y in range(8)]
for k in range(13):
    t=min(k+1,7)
    M=[row(t,x) for x in range(8)]
    for x,y in product(range(8),repeat=2):
        assert M[x][y]==-M[y][x]
        assert sum(a*b for a,b in zip(M[x],M[y]))==t*(x==y)
    E=[(x,y) for x,y in combinations(range(8),2) if x+y<=k+1]
    assert all(abs(M[x][y])==1 for x,y in E)
    assert sum(x==0 for x,y in E)==t
    print('k',k,'edges',len(E),'optimal strength 1/sqrt('+str(t)+')')
