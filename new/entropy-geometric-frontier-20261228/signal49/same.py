"""Two retained same-phase expressions. Read ../floor48 or a specified path."""
import json,sys
from fractions import Fraction as F
from pathlib import Path
assert __debug__
folder=Path(sys.argv[1]) if len(sys.argv)>1 else Path('../floor48')
sys.path.insert(0,str(folder.resolve()))
from rail import stock,K,r,cap,ratio,scale
assert ratio[0]*ratio[1]==64
s,start,odd=stock()
H=s[0][0]
L=K(s[1][0],s[5][2])
q=F(200,199)
t=sum(L)/sum(H)
assert L==scale(t,H) and cap(L) and 64*r(L)>1
G2=ratio[0]*r(H)
C2=64/G2
assert 0<t<1 and t*q**6<1 and G2>q*q
assert C2*t**4>q**54 and C2*t**6*q**38<1
assert 64*t**4>G2*q**32 and 8*t**3>q**17
assert ratio[0]*q**6<G2**2 and 64*ratio[0]*t**4>G2**2*q**50
assert 64>G2*ratio[1]*q**38
def probe(z,A,i):
 a=K(z,A) if i==2 else K(A,z)
 assert cap(a) and 64*r(a)>1
 return a
base=[]
for i in (2,4):
 x=s[i][1];z=K(s[i+1][1],s[i-1][2])
 assert z==scale(t,x) and cap(z) and 64*r(z)>1
 assert t*t/q**24<G2*r(x)<1/q**2
 pp=[[probe(b,a,i) for a in (H,L)]for b in (x,z)]
 base.append([x,z,pp])
print('Initial retained phases 0,0 and mobile packets 2,4. Exact finite setup and 8 first probes.')
print('t, G squared, C squared',t,G2,C2)
print('Worst lower bound on V later squared',1/(G2*ratio[1]*q**38))
print('Worst lower bound on packet low squared',t**4/(G2*q**32))
print('Worst lower bound on probe squared',t**6/q**34)
# Independent nominal execution on rational squared radius intervals.
# A finite trace displays reachable controls. Inequalities above prove safety for all gain choices.
M=1<<720
def en(a):return (int(a*M),-int((-a*M)//1))
def op(x,y,par):
 n=ratio[par].numerator;d=M*ratio[par].denominator
 a=x[0]*y[0]*n//d;b=-((-x[1]*y[1]*n)//d)
 assert a>M or M//64<a<=b<=M
 return None if a>M else (a,b)
def inv(B):
 u,v=B[:2]
 assert u[0]*G2*q**24>=M*t*t and u[1]*G2<=M*q*q
 assert v[0]*q**8>=t*t*u[1] and v[1]<=t*t*q**8*u[0]
def step(B,D):
 hits=attempts=0
 def use(*args):
  nonlocal hits,attempts
  z=op(*args);attempts+=1;hits+=int(z is not None)
  return z
 vv={}
 def refresh(packet):
  for k,(i,j,l) in enumerate([(0,0,0),(1,0,0),(1,1,0),(1,1,1)]):
   if (j,l) not in vv:vv[(j,l)]=use(D[l],B[j],0)
   v=vv[(j,l)]
   pair=packet[2][i]
   def prod(a):return use(v,a,1) if packet is B else use(a,v,1)
   x=prod(pair[0])
   if x is None:continue
   def test(x,a):return use(x,a,0) if packet is B else use(a,x,0)
   r0=test(x,R[0])
   if r0 is None:continue
   z=prod(pair[1])
   return [x,z,[[r0,test(x,R[1])],[test(z,R[0]),test(z,R[1])]]],k
  raise AssertionError
 b,k=refresh(B);d,l=refresh(D)
 assert attempts<=27 and hits<=21
 inv(b);inv(d)
 return b,d,(k,l,attempts,hits)
R=[en(r(a))for a in (H,L)]
def rec(v):return [en(r(v[0])),en(r(v[1])),[[en(r(a))for a in p]for p in v[2]]]
B,D=map(rec,base)
trace=[]
for i in range(200):
 B,D,row=step(B,D);trace.append(row)
print('200 nominal rounds, observed (branch B, branch C, total attempts, hits)',sorted(set(trace)))
