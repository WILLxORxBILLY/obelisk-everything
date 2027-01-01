"""Integer allocation and exact price / memory controls. Natural logs enclosed via positive tails."""
from math import comb
from fractions import Fraction as F
import csv
assert __debug__
def slots(L,j):
 return comb(L,j)*2**j
def pack(L,targets):
 a=targets[:]
 for j in reversed(range(L+1)):
    n=slots(L,j)
    for i,s in enumerate(a):
        d=min(n,s//(3**j));a[i]-=d*3**j;n-=d
    if n:return False
 return all(v==0 for v in a)
def floors(L,k):
 N=7**L
 b,r=divmod((N-1)//3,k)
 a=[3*(b+1)]*r+[3*b+1]+[3*b]*(k-1-r)
 assert sum(a)==N
 gap=sum((F(x,N)-F(1,k))**2 for x in a)
 assert gap==(9*r+1-F((3*r+1)**2,k))/N**2
 return a,gap
for L in range(2,101):
 N=7**L
 for j in range(3,L+1):assert slots(L,j-1)>=3*(L+1)
 bad=[6]*(L+1)+[3]
 bad[0]+=1+N-1-3*(2*L+3)
 assert sum(bad)==N and [x%3 for x in bad]==[1]+[0]*(L+1) and not pack(L,bad)
print('carry and failed arity checks L = 2..100')
with open('codes.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('depth words positions probabilityDenominator unresolvedCollision expectedRequests expectedChanges Wexcess Dexcess'.split())
 for L in range(15,33):
    a,g=floors(L,10);b,h=floors(L,16)
    assert pack(L,a) and pack(L,b) and min(g,h)>0
    w.writerow([L,3**L,L+1,7**L,F(19,49)**L,F(240*L,91),F(180*L,91),8*g,10*h])
print('W and D exact minimum excess L = 15..32')
def loss(t):
 # ln 2 - h(1/2+t) = sum (2t)^(2k)/(2k(2k-1))
 s=2*t
 l=sum(s**(2*j)/(2*j*(2*j-1)) for j in range(1,17))
 u=l+s**34/34/33/(1-s*s)
 return l,u
M=F(68,25)
with open('stability.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('power epsilon rateLossLower rateLossUpper rateCost storageLower storageUpper storageCost'.split())
 for k in range(2,17):
    t=F(1,2**k);l,u=loss(t)
    assert l>2*t*t and l<u<l*(1+F(1,10**9))
    p=2*M*F(2,3)*t*t
    q=2*M*t*(1-2*t)**2/(1+2*t)
    assert p<M*F(2,3)*l and q*q<M*M*2*l
    assert p*2>M*F(2,3)*u
    w.writerow([k,t,F(2,3)*l,F(2,3)*u,p,l,u,q])
print('two sharp families, rational series bounds at 15 scales')

for a,b in [(F(3,7),5685),(F(1,7),2733),(F(1,49),747),(F(1,15),1650)]:
 assert a*a<F(b,10000)**3
assert F(2*5685+2733,10000)+F(747,10000-1650)<F(3,2)
assert 2+F(1,3)+F(1,21)*F(15,14)<F(5,2)
for t in (0,1):
 assert F(16,100)*(28+172*t)/100-F(47,50)*F(4*t+1,10)**2>=F(177,5000)
print('single record excludes all physical trace assignments, power sum below 3/2')
