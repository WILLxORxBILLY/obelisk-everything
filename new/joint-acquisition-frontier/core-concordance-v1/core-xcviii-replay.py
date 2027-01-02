# Independent exact integer propagation of twice H_t times 4^t;
# and exact rational Bernoulli information coefficient.
from math import comb
from fractions import Fraction as Q
import csv
from pathlib import Path
rows=[]
for n in range(4,41):
    m=n-1; T=m-1
    H=[[0]*m for _ in range(m)]
    H[0][T]=H[T][0]=1
    for t in range(T+1):
        got=[H[i][i] for i in range(m)]
        expected=([0]*m if t<T else [2*comb(T,i) for i in range(m)])
        assert got==expected,(n,t,got,expected)
        if t<T:
            H=[[sum(H[a][b] for a,b in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)) if 0<=a<m and 0<=b<m) for j in range(m)] for i in range(m)]
    # Independently propagate actual sorted probability tables via walks
    V=[[Q(0)]*n for _ in range(n)]
    V[0][T]=V[1][T+1]=Q(1,2)
    V[0][T+1]=V[1][T]=-Q(1,2)
    for i in range(n):
        for j in range(i):
            V[i][j]=V[j][i]
    for t in range(T+1):
        cdf=[sum(V[a][b] for a in range(i+1) for b in range(i+1)) for i in range(m)]
        assert cdf==([Q(0)]*m if t<T else [Q(comb(T,i),4**T) for i in range(m)])
        if t<T:
            W=[[Q(0)]*n for _ in range(n)]
            for i in range(n):
                for j in range(n):
                    for a,b in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)):
                        W[a if 0<=a<n else i][b if 0<=b<n else j]+=V[i][j]/4
            V=W
    vals=[] 
    for i in range(m):
        p=Q((i+1)**2,n*n); delta=Q(comb(T,i),4**T)
        vals.append(delta*delta/(p*(1-p)))
    maximum=max(vals); i=vals.index(maximum)
    central=(T//2)
    assert central < (m+1)//2
    normalized=maximum*T*4**T
    rows.append([n,T,i,float(normalized),float(vals[central]*T*4**T)])
    print(n,i,float(normalized))
with open(Path(__file__).with_name('replay.csv'),'w') as f:
    w=csv.writer(f);w.writerow(['bins','deadline','optimal_KL_bound_cut','scaled_max','scaled_installed_central']);w.writerows(rows)
