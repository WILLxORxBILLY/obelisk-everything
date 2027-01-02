# rich world: all vectors of F2^(2n) with the usual form. x against x turned by a word of transvections T_a1 ... T_ak (fixed things): which quadratic forms, and the least k for each; register cost = half the rank of the polar form.
import itertools, sys
n=int(sys.argv[1]); N=2*n; V=range(1,1<<N)
def B(u,v): return sum(((u>>2*i)&1)&((v>>2*i+1)&1) ^ ((u>>2*i+1)&1)&((v>>2*i)&1) for i in range(n))&1
T=lambda a,x: x^a if B(a,x) else x
# a map is stored as the images of the basis e_0..e_{N-1}
def apply(M,x):
    r=0
    for j in range(N):
        if x>>j&1: r^=M[j]
    return r
I=tuple(1<<j for j in range(N))
def polar(M):  # Q(x) = B(x, Mx); polar matrix bits P[i][j] = Q(ei+ej)+Q(ei)+Q(ej)
    Q=lambda x: B(x,apply(M,x))
    return tuple(Q((1<<i)|(1<<j))^Q(1<<i)^Q(1<<j) for i in range(N) for j in range(i+1,N))
def rank(P):
    # alternating matrix from upper triangle bits; rank over F2
    A=[[0]*N for _ in range(N)]; k=0
    for i in range(N):
        for j in range(i+1,N): A[i][j]=A[j][i]=P[k]; k+=1
    rows=[sum(A[i][j]<<j for j in range(N)) for i in range(N)]; r=0
    for c in range(N):
        piv=next((i for i in range(r,N) if rows[i]>>c&1),None)
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        for i in range(N):
            if i!=r and rows[i]>>c&1: rows[i]^=rows[r]
        r+=1
    return r
seen={I:0}; front=[I]; best={polar(I):0}; k=0
while front:
    k+=1; new=[]
    for M in front:
        for a in V:
            M2=tuple(T(a,M[j]) for j in range(N))
            if M2 not in seen: seen[M2]=k; new.append(M2); p=polar(M2); best.setdefault(p,k)
    front=new
    if k>=4*n+2: break
allforms=2**(N*(N-1)//2)
print(f"dim {N}: maps reached {len(seen)}; polar forms reached {len(best)} of {allforms}")
tab={}
for p,kk in best.items(): tab.setdefault(rank(p)//2,[]).append(kk)
for r in sorted(tab): print(f"   register cost {r}: least number of fixed turns {min(tab[r])} to {max(tab[r])}  ({len(tab[r])} forms)")
