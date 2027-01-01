"""Exact grouped rounding budgets and finite centered simplices."""
from fractions import Fraction as Q
import csv
assert __debug__
def phi(u):
 m=1+int(u);v=2*m+1-m*(m+1)/(1+u)
 assert m<=v<m+1 and (m+1-v)/m+(v-m)/(m+1)==1/(1+u)
 return v
def simplex(M,n):
 # Squared mean from M-vertex simplex inner products at n equally weighted vertices
 return Q(n, n*n)+Q(n-n*n,(M-1)*n*n)
def uniform(N):
 a,b=divmod(N,16)
 return [a+1]*b+[a]*(16-b)
with open('budget.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('sites sparse grouped uniform finite64 finite256 finite1024'.split())
 for N in range(26,97):
    ns=uniform(N)
    u=sum(Q(1,n) for n in ns)
    ratio=u/(16*(16-u))
    assert 16*phi(1/(16*ratio))==N
    k=Q(80,11) if N==26 else N-Q(47*16,40)
    assert 16*phi(k/16)<=N
    row=[N,Q(1,N-4),1/k,ratio]
    for M in (64,256,1024):
        h=sum(simplex(M,n) for n in ns)
        row.append(h/(16*(16-h)))
    assert row[4]<row[5]<row[6]<ratio<=1/k
    w.writerow(row)
print('71 budgets with three simplex scales')
for m in range(1,201):
 assert (2*m+1-Q(7,40))**2<4*m*(m+1)
assert Q(80,11)*Q(2,17)<1
assert 16*phi(Q(5,11))==26 and 28<16*phi(Q(10,16))<=29
assert Q(1,2000)*Q(1,25)*Q(2,5)**3/4/Q(172,25)>Q(4,10**8)
print('26 costs 11/80. Factor 1/10 requires 29. Cloud constant checked.')
for j in range(1,601):
 p=Q(1,17)+Q(j,17*601)
 u=Q(80,11)*p
 assert phi(u)<=phi(Q(5,11))+2*(u-Q(5,11))/(1+Q(5,11))**2
print('600 exact Jensen controls')
