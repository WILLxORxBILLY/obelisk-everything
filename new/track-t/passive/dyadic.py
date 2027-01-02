"""Check reciprocal valuation, common path equations and path rank increments."""
from transfer import path,inverse,solve
from math import comb
for l in range(161):
    r=0
    for i in range(l+1):
        if comb(2*l+1,l-i)%2:r^=inverse(path(i),1<<(l+1))
    assert r==1<<l

# Independent streamed bit rows. Each column is a deleted-site path input.
for n in [4,8,16,32,64]:
    K=n-1
    unit=[[1<<(K*i+j-(j>i)) if i!=j else 0 for j in range(n)] for i in range(n)]
    rows=[]
    for k in range(K+3):
        for j in range(K):
            v=0
            for a in range(n):v^=unit[j][a]^unit[a][j]
            rows.append(v)
        if k>=K-1:
            d=n*K-len(rows)+len(solve(rows))
            assert d==[K,n//2,1,0][k-K+1]
        unit=[[0 if j==i else v[max(j-1,0)]^v[min(j+1,K)] for j in range(n)]
            for i,v in enumerate(unit)]
    print(n,'last fast nullities',K,n//2,1,0,flush=True)
