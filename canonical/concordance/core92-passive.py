from fractions import Fraction as F
from math import comb, log, exp, sinh, lgamma
from itertools import combinations
import json
def interval(n,J):
 m=[F(2*k-n,n) for k in J]
 ends=[-a*b for a in m for b in m if a<=0<=b]
 return (min(ends),max(ends)) if ends else None
def optimum(n,t,maxsize=None):
 k=range(n+1);costs=[comb(n,i) for i in k]
 return min((sum(costs[i] for i in J),J) for j in range(1,(maxsize or n+1)+1) for J in combinations(k,j) if (it:=interval(n,J)) and it[0]<=t<=it[1])
def pair(n,t):
 costs=[comb(n,i) for i in range(n+1)];best=[]
 if n%2==0:best.append(costs[n//2])
 for i in range((n+1)//2):
  a=F(n-2*i,n)
  for j in range(n//2+1,n+1):
   b=F(2*j-n,n)
   if a*b<=t:best.append(costs[i]+costs[j])
 return min(best)
finite=0
for n in range(5,11):
 m=[F(2*k-n,n) for k in range(n+1)]
 ts=sorted({-a*b for a in m if a<=0 for b in m if b>=0})
 tests=sorted(set(ts)|{(a+b)/2 for a,b in zip(ts,ts[1:])})
 for t in tests:
  x,_=optimum(n,t);y,_=optimum(n,t,3);P=pair(n,t)
  assert x==y and P<=x<=P+2
  finite+=1
def limit(c):
 if c>=2:return 2*exp(-c/2),0
 lo=0.;hi=1.
 while 2*hi/sinh(hi)>c:hi*=2
 for _ in range(100):
  z=(lo+hi)/2
  if 2*z/sinh(z)>c:lo=z
  else:hi=z
 z=(lo+hi)/2
 x=2*z/(exp(2*z)-1);y=x+2*z
 return exp(-x)+exp(-y),z
def quick(n,c):
 # t=c/n, integer grid all possible absolute signed biases.
 k0=n//2
 B=comb(n,k0)
 def binom_ratio(k):return comb(n,k)/B
 candidates=[1.] if n%2==0 else []
 for i in range((n+1)//2):
  a=F(n-2*i,n)
  # largest b allowed, same parity as n, between 1 and n
  maxb=min(n,int(c/a)) # n*b <= c/a, since t=c/n
  if (maxb-n)%2:maxb-=1
  if maxb<=0:continue
  j=(n+maxb)//2
  candidates.append(binom_ratio(i)+binom_ratio(j))
 return min(candidates)
data=[]
for c in [F(1,2),F(1),F(3,2),F(2),F(3),F(5)]:
 val,z=limit(float(c))
 data.append({'c':str(c),'limit':val,'symmetry_z':z,'ratios':{str(n):quick(n,c) for n in [100,101,500,501,2000,2001]}})
print(json.dumps({'exact_envelope_tests':finite,'asymptotic_witnesses':data},indent=2))
