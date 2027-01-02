"""One full renewal for each left phase, all 6 role matches, independent exact controls.
Square the radius, preserving the exact cartesian K radial law and directed phase table.
"""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(__file__).resolve().parent))
from antipode import alpha,beta,l,h,b,F,r
from rail import phase,ratio
assert __debug__
def cycle(payload,profile):
 hits=[];act=[]
 def prod(X,Y):
  a,u=X;c,v=Y
  if phase(a,c)<0:a,c,u,v=c,a,v,u
  z=phase(a,c)
  assert z>=0
  xi=profile[len(act)%len(profile)]
  a2=ratio[a%2]*u*v*xi**2
  act.append( (a,c,a2<=1) )
  if a2>1:return None
  assert a2>F(1,64)
  hits.append(z)
  return (z,a2)
 A=0,r(alpha)
 B=3,r(beta)
 P=1,r(b[1][0])
 Q=5,r(b[5][0])
 def down(p):return prod(prod(p,B),A)
 def shrink(p,q):
  arr=[p]
  while not (z:=prod(arr[-1],q)):arr.append(down(arr[-1]))
  assert len(arr)<=25
  return arr,z
 R,a0=shrink(P,Q)
 S,_=shrink(Q,P)
 i,j=len(R)-1,len(S)-1
 p,q=R[i],S[j]
 def Z(L,r):
  while len(L)<=r:L.append(down(L[-1]))
  return L[r]
 U=prod(B,Z(R,6));V=prod(B,Z(S,6));W=prod(U,V)
 G=prod(W,P);H=prod(W,Q)
 newP=newQ=None
 for k in range(26):
  a=prod(p,Z(S,k)) if k else a0
  newP=newP or prod(a,G);newQ=newQ or prod(a,H)
  if newP and newQ:break
 assert newP and newQ and newP[0]==1 and newQ[0]==5 and min(newP[1],newQ[1])>F('.916')**2
 cost=len(act)
 assert cost<=230
 U=prod(B,p);V=prod(B,q);M=prod(p,q)
 u0=prod(B,P);v0=prod(B,Q)
 h3=prod(prod(prod(v0,u0),P),v0)
 def probe(c):
  if phase(payload[0],c[0])<0:
   act.append((payload[0],c[0],False))
   return None
  return prod(payload,c)
 def scan():
  for hi,lo in ((P,prod(U,M)),(G,U),(h3,B),(H,V),(Q,prod(V,M))):
   z=probe(hi) or probe(lo)
   if z:return z
  if z:=probe(A):return z
  assert payload[0]==2
  for c in range(1,j+2):
   if c<=j:a=prod(p,S[c]);u,v=U,V
   else:
    v1,v2=down(p),down(q)
    u,v,a=prod(B,v1),prod(B,v2),prod(v1,v2)
   low=prod(prod(u,a),prod(v,a))
   if z:=probe(low):return z
  raise RuntimeError('no match')
 out=scan()
 assert out[0]==(payload[0]-1)%6 and len(act)<=400
 return [cost,len(act),len(hits),i,j,k]
m=[]
for errors in ((l,), (h,), (h,l), (l,l,h,h,h,l), (F(1),)):
 N=[]
 for i in range(6):
  for j in [F(1,8),F(1,3),F(2,3),F(1)]:
   N.append(cycle((i,j*j),errors))
 print('Gains',','.join(map(str,errors)),len(N),'controls. Observed renewal, total attempts and writes min/max',[(min(a),max(a))for a in list(zip(*N))[:3]])
 m+=N
print(len(m),'exact traces. Tested floor endpoint directly, including the live 0 low search.')
