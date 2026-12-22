# Independent recomputation: binary exchange matrices compatible with the
# 22-variable system (within-row commutation, scalar row products, odd
# sorting parity of the pentagram circuit rows 1-5).
from itertools import combinations
rows=[[1,2,3,4,5,6,7,8,9],[1,10,11,12,13,14,15,16,17],[2,3,4,10,11,18,19,20,21],
[5,6,12,13,14,18,19,20,22],[7,8,9,15,16,17,21,22],[3,8,13,16,18,20,21,22],[4,6,9,11,14,17,19,20]]
rows=[[v-1 for v in r] for r in rows]; n=22
pairs=list(combinations(range(n),2)); P={p:i for i,p in enumerate(pairs)}
def e(a,b): return 1<<P[(min(a,b),max(a,b))]
eqs=[]  # (mask, rhs)
for r in rows:
    for a,b in combinations(r,2): eqs.append((e(a,b),0))
    for a in range(n):
        m=0
        for j in r:
            if j!=a: m^=e(a,j)
        eqs.append((m,0))
l=sum(rows[:5],[]); m=0
for i in range(len(l)):
    for j in range(i+1,len(l)):
        if l[i]>l[j]: m^=e(l[i],l[j])
eqs.append((m,1))
# Gaussian elimination over GF(2) with rhs
piv={}
for mask,rhs in eqs:
    while mask:
        h=mask.bit_length()-1
        if h in piv: mask^=piv[h][0]; rhs^=piv[h][1]
        else: piv[h]=(mask,rhs); break
    else:
        assert rhs==0, "inconsistent"
free=len(pairs)-len(piv)
print("unknowns",len(pairs),"rank",len(piv),"free",free)
assert free==0
# back-substitute
val={}
for h in sorted(piv):
    mask,rhs=piv[h]; s=rhs
    for k in range(h):
        if mask>>k&1: s^=val[k]
    val[h]=s
A=[[0]*n for _ in range(n)]
for (a,b),i in P.items(): A[a][b]=A[b][a]=val[i]
def rank(M):
    vs=[int(''.join(map(str,r)),2) for r in M]; B={}
    for v in vs:
        while v:
            h=v.bit_length()-1
            if h in B: v^=B[h]
            else: B[h]=v; break
    return len(B)
print("unique exchange matrix, rank",rank(A))
# compare with the release's matrix
import json,sys
d=json.load(open(sys.argv[1]))
assert [sum(A[i][j]<<j for j in range(n)) for i in range(n)]==d["A"]
print("matches sharp.json A")
