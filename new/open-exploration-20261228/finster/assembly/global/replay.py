"""Independent recurrence on projected prices. No subtraction of floating point near .94."""
import csv
from fractions import Fraction as R
from itertools import product
if not __debug__:raise RuntimeError('enable assertions')
def rows(f):
 with open(f+'.csv')as h:return list(csv.reader(h))[1:]
def check(x,t):assert R(t)<=x<R(t)+R(1,10**10)
n=10**514
eta=R(1,n)
ell=7/(2-7*eta)
s=ell-1
assert R(5,2)<s<3 and ((ell-3)*(2*ell-7)/ell**2)**2>eta**2
# All 256 pairs from the actual sign incidence.
words=[h for h in product((-1,1),repeat=5)if sum(h)%4==1]
assert len(words)==16
M={}
for z,w in product(words,repeat=2):
 c=R(sum(i*j for i,j in zip(z,w)),5)
 if c not in M:
    m=1+s*c
    if abs(m)<=s-1:
        # Both conjugate pairs have modulus s-1.
        Q=P=(s-1)**2
    else:
        # One real pair repeated, half sum of squares and squared mean.
        P=m*m;Q=2*m*m-(s-1)**2
    M[c]=(86*Q-72*P-94)/(100*ell*ell)
assert M[R(1,5)]==M[R(-3,5)]
b=M[R(1,5)];diag=M[1];a=diag-b
assert a>0 and a+16*b>0>b
t=b/(b-diag)
data=rows('barrier')
assert len(data)==15
for j,(l,m,x,h,z,k) in enumerate(data,1):
 assert int(l)==j and int(m)==16-j
 b,diag=b-b*b/diag,diag-b*b/diag
 rest=1-t*j
 cost=(diag+(15-j)*b)*rest*rest/(16-j)
 cap=diag*rest*rest
 assert 0<cost<=cap
 check(cost*n,x);check(cap,h)
 if j<15:
    check(cost*n/cap,z)
    assert cap>10**511*cost
 else:assert cost==cap
 assert 10**int(k)*cost<=cap<10**(int(k)+1)*cost
 if j==1:assert 4*n*cost<R(68,25)
print('Compact prices reconstructed. 256 pairs, 15 successive exact Schur pivots.')
data=rows('budget')
assert {(int(v[0]),int(v[1])) for v in data}=={(2**h,d)for h in range(4,17)for d in [3,6,12,24,48] if 2**h>d}
for n,d,s,k,el,b in data:
 n,d,s,k=map(int,[n,d,s,k]); r=R(el)*25/68
 assert k+s+d==n and k>0 and s>=0 and r*k==1+R(d,s+1) and R(b)*(n//(d-1))==R(68,25)
 # Cross-multiplying each candidate gives an upward quadratic. Neighbors suffice.
 for j in [s,s+1,s+2]:
    if 0<j<=n-d:assert r*j*(n-d+1-j)<=j+d
print('Budget rows checked by convexity',len(data))
