from fractions import Fraction as F
from math import gcd,lcm
import json
def v2(x):
 x=F(x);a=abs(x.numerator);b=x.denominator
 assert a
 return (a&-a).bit_length()-(b&-b).bit_length()
def odd(x):return x>>v2(x)
def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def add(a,b):
 return [(a[i] if i<len(a) else F(0))+(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b)))]
def ev(a,x):
 y=F(0)
 for z in a[::-1]:y=y*x+z
 return y
def node(m,s):return F(1,2**s)-F(2**s-1,2**(m+1))
def data(m):
 D=[1]
 for j in range(1,m+1):D.append(D[-1]*(2**j-1))
 S=sum(D[m]//D[k] for k in range(m+1))
 return D,S
count=0
for m in range(1,81):
 D,S=data(m)
 assert v2(S)==m%2
 for s in range(m+1):
  L=m-s;l=node(m,s);p=F(1);A=F(0)
  for i in range(L+1):
   A+=2**(i*(i+3)//2)*p
   p*=l-node(m,m-i)
  T=sum(2**(s*k)*(D[L]//D[k]) for k in range(L+1))
  Ap=F(2**L,2**(s*L))*T
  assert A==Ap
  mu=A/(2**m*S)
  if s:assert v2(mu)==-s*(m+1-s)-m%2 and T%2==1 and (T-D[L])%(2**s)==0
  count+=1
def polys(m):
 A=[F(0)];p=[F(1)]
 for i in range(m+1):
  A=add(A,[x*2**(i*(i+3)//2) for x in p]);p=mul(p,[-node(m,m-i),F(1)])
 return [x/ev(A,F(1)) for x in A],p
def solve(M,b):
 M=[list(map(F,r))+[F(v)] for r,v in zip(M,b)];n=len(b)
 for i in range(n):
  k=next(k for k in range(i,n) if M[k][i]);M[i],M[k]=M[k],M[i];a=M[i][i];M[i]=[v/a for v in M[i]]
  for j in range(n):
   if j==i:continue
   a=M[j][i]
   if a:M[j]=[x-a*y for x,y in zip(M[j],M[i])]
 return [r[-1] for r in M]
small={2:[0,2,3],3:[0,1,4,5],4:[0,1,2,6,7],5:[0,1,2,8,9,10],6:[0,1,2,3,10,11,12],7:[0,1,4,5,6,12,13,14],8:[0,1,3,6,7,8,14,15,16],9:[0,1,2,4,9,10,11,16,17,18]}
def cols(m):
 if m in small:return [{i:1} for i in small[m]]
 answer=[{2*m:1}]
 for i in range(1,m//2+1):
  t=2*m+2-4*i;answer.extend([{t:1},{t+1:1} if i==1 else {t-1:1,t+1:4**i}])
 if m%2:answer.append({0:1})
 return answer
results=[]
for m in range(2,17):
 D,S=data(m);A,N=polys(m);L=[node(m,s) for s in range(m+1)]
 C=cols(m)
 M=[[sum(w*l**t for t,w in c.items()) for c in C] for l in L]
 x=solve(M,[ev(A,l) for l in L]);assert min(x)>0
 y=solve(M,[sum(l**t for t in range(2*m+1)) for l in L])
 b=1
 while max(abs(z) for z in y)*F(1,2**b)>=min(x)/2:b+=1
 delta=F(1,2**b)
 x=[a-delta*z for a,z in zip(x,y)];assert min(x)>0
 W=[delta]*(2*m+1)
 for c,a in zip(C,x):
  for t,w in c.items():W[t]+=a*w
 assert sum(W)==1 and min(W)>=delta
 rem=add(W,[-a for a in A]);H=[F(0)]*m
 for i in range(m-1,-1,-1):
  H[i]=rem[m+1+i]
  for j,z in enumerate(N):rem[i+j]-=H[i]*z
 assert all(z==0 for z in rem)
 k=1
 while F(1,2**k)*sum(abs(z) for z in N)>=delta/2:k+=1
 Hq=[F(z.numerator*2**k//z.denominator,2**k) for z in H]
 Wq=add(A,mul(N,Hq));assert min(Wq)>0 and sum(Wq)==1
 assert all(ev(Wq,l)==ev(A,l) for l in L)
 den=lcm(*(z.denominator for z in Wq))
 assert odd(den)==odd(S)
 # independent literal integer law replay, exact rationals
 P=[F(0)]*m+[F(1)];mix=[F(0)]*(m+1)
 for wt in Wq:
  mix=[x+wt*y for x,y in zip(mix,P)]
  Q=[F(0)]*(m+1)
  for j,p in enumerate(P):
   dn=1-F(1,2**j);up=(F(1,2**j)-F(1,2**m))/2
   if j:Q[j-1]+=p*dn
   if j<m:Q[j+1]+=p*up
   Q[j]+=p*(1-dn-up)
  P=Q
 assert mix==[F(D[m]//D[j],S) for j in range(m+1)]
 results.append({'m':m,'odd_denominator':str(odd(den)),'dyadic_exponent':v2(den),'support':sum(z>0 for z in Wq)})
print(json.dumps({'all_size_formula_checks':count,'positive_odd_part_minimum_replays':results},indent=2))
