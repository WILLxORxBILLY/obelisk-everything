"""Independent integer optimization by group count."""
from fractions import Fraction as Q
import csv
assert __debug__
best={0:Q(0)}
for groups in range(1,17):
 best={N:min(v+Q(1,N-j) for j,v in best.items() if j<N) for N in range(groups,97)}
with open('budget.csv') as f:
 r=csv.reader(f);next(r)
 for N in range(26,97):
    u=best[N]
    v=1/(Q(256)/u-16)
    def factor(M):
        z=(u*M-16)/(M-1)
        return 1/(256/z-16)
    assert list(map(Q,next(r)))==[N,Q(1,N-4),Q(11,80) if N==26 else Q(5,5*N-94),v,*map(factor,[64,256,1024])]
    assert (v<=Q(1,10))==(N>=29)
 assert next(r,None)==None
print('Full allocation DP, 16 groups through 96 slots, all 71 rows agree')
assert best[26]==11 and best[28]==10
# All rounded 26-site allocations on the symmetric sixteen-group fixture.
import itertools
count=[0]*16
for big in itertools.combinations(range(16),10):
 for j in big:count[j]+=1
assert count==[5005]*16
z=Q(5005,8008)/2+Q(3003,8008)
assert z==Q(11,16) and z/16==Q(11,80)*(1-z)
print('8008 dependent roundings, every group tight')
for j in range(18,41):
 e=Q(1,2**j)
 assert Q(1,16)-e>Q(1,17) and (Q(1,16)+15*e)**2*255<1
print('Original false control rejected on its declared support')
