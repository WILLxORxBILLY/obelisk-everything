# the share of each meaning among the things of size at most n (size: number of start items in the thing), exact; and the same by depth.
from fractions import Fraction as Fr
def frame(G):
    m=len(G)
    return lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
def by_size(G,start,N):
    m=len(G); M=1<<m; B=frame(G); A=[[0]*M for _ in range(N+1)]
    for s in start: A[1][s]+=1
    P=[(p,q) for p in range(M) for q in range(M) if B(p,q)]
    for n in range(2,N+1):
        for p,q in P: A[n][p^q]+=sum(A[i][p]*A[n-i][q] for i in range(1,n))
    return A
def by_depth(G,start,D):
    m=len(G); M=1<<m; B=frame(G); c=[0]*M
    for s in start: c[s]+=1
    st=c[:]; out=[c[:]]
    for _ in range(D):
        c=[st[r]+sum(c[p]*c[p^r] for p in range(M) if B(p,p^r)) for r in range(M)]; out.append(c[:])
    return out
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]
full=lambda m:[[1 if i!=j else 0 for j in range(m)] for i in range(m)]
C=[('one pair',[[0,1],[1,0]],[1,2]),('one pair, x+y in the start',[[0,1],[1,0]],[1,2,3]),('four in a row',path(4),[1,2,4,8]),('four, all linked',full(4),[1,2,4,8]),('five in a row',path(5),[1,2,4,8,16]),('four in a row, and 1+2+4 in the start',path(4),[1,2,4,8,7]),('four in a row, and 1+2 in the start',path(4),[1,2,4,8,3])]
for name,G,start in C:
    m=len(G); N=40 if m<5 else 24; A=by_size(G,start,N); M=1<<m; run=[0]*M; s=[]
    for n in range(1,N+1):
        run=[a+b for a,b in zip(run,A[n])]; even=sum(run[p] for p in range(M) if bin(p).count('1')%2==0); s.append(float(Fr(even,sum(run))))
    reach=[p for p in range(1,M) if run[p]]; base=sum(1 for p in reach if bin(p).count('1')%2==0)/len(reach)
    d=by_depth(G,start,10)[-1]; de=float(Fr(sum(d[p] for p in range(M) if bin(p).count('1')%2==0),sum(d)))
    print(f'{name:38s} meanings made {len(reach):2d} | even would be {base:.4f} | by size, last four: '+' '.join(f'{v:.4f}' for v in s[-4:])+f' | by depth 10: {de:.4f}')
