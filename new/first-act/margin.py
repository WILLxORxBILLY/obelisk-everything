"""Bound the distance of every five interior flat-support masses from a partition."""
from itertools import combinations_with_replacement
from math import isqrt
N=10**6
bounds=[(N,N)]
for k in range(2,6):
 a=isqrt(N*N//k)
 assert a*a*k<=N*N<(a+1)**2*k
 bounds.extend([(N-a-1,N-a),(N+a,N+a+1)])
count=0
margin=2*N
for row in combinations_with_replacement(bounds,5):
 lo=sum(x for x,y in row);hi=sum(y for x,y in row)
 gap=max(2*N-hi,lo-2*N)
 assert gap*250>2*N
 margin=min(margin,gap);count+=1
assert count==1287
print('Root sums:',count,'distance at least',margin,'/',2*N)
