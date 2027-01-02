"""Outward bounds by rational powers. Execute a complete signed service on first measured packets."""
from fractions import Fraction as F
from itertools import product
import sys,json,runpy
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bridge import P,Q,K,r,orient,scale,hit,B,U,V,boot,walk,S
from closure import terms
assert __debug__
def D(a):return F(str(a))
def expupper(a,b): # 2^a < b
 f=D(a);assert D(b)**f.denominator > F(2)**f.numerator
def explower(a,b):
 f=D(a);assert D(b)**f.denominator < F(2)**f.numerator
# Minimal gain discrepancy for null leaves, all rays and tree shapes in this menu
for n in range(1,8):
 for dest in 'ABCabc':
  sets={}
  for word,g,t in terms(n,dest):sets.setdefault(word,set()).add(g)
  assert [w for w,g in sets.items() if len(g)>1]==([] if n<7 or dest.islower() else [''.join(sorted('AABBCC'+dest))])
print('First same-inventory discrepancy on null leaves at 7, in three rotations')
model=runpy.run_path('../floor48/rail.py')
starter,rows=model['init']();cost={}
for key,x,y,v,sq in rows:
 cost[key]=cost.get(x,0)+cost.get(y,0)+1
 assert 1<=cost[key]<100 and D(.016)<sq<D(.77)
assert F(101,100)**100>2 and min(t[-1] for t in rows)*100/101>F(1,64)
assert r(starter[0][0])>D(.46)
x=B[0];u=orient(x,P[1])[0];v=orient(x,P[2])[0];w=orient(u,v)[0]
assert w==scale(sum(w)/sum(x),x)
assert all(0<sum(z)**2<=r(z) for z in (x,u,v,w))
coef=[r(u)/r(x),r(v)/r(x),r(w)/(r(u)*r(v)),r(w)/r(x)**2]
for t,(a,b) in zip(coef,[(3.72,3.74),(4.16,4.17),(2.024,2.025),(31.42,31.43)]):assert D(a)**2<t<D(b)**2
print('Diamond squared gains',*[str(t) for t in coef],'max startup contacts',max(cost.values()))
L=D(.999);H=D(1.001);m=D(.499)
expupper(.0022,H*H)
explower(-.48,8*(D(.55)/D(3.72)/m)**2); expupper(1.98,8*(3/D(4.17))**2)
expupper(.006,4*D(7.91)/D(31.43))
assert D(2.024)*m*m*L>m and L/(2*H)>m and D(.55)*L/4>F(1,8) and D(7.91)*H<8
assert 64*D(.0000002)+D(.0000012)<D(.00005)
assert 34*(2-D(1.942))>=D(1.942) and 63*D(.009)>=D(.56)
assert 51*(F(6,500000)+D(.0000027))+D(.0000013)<D(.0008)
# Conditioning bounds over all possible step numbers with interval endpoints
for n in range(1,35):
 blo,bhi=F(2*(n-1),n),min(F(2*n,n+1),D(1.942))
 assert 2+blo+n*(blo-2)-D(.002)*(n+1)>-D(.08)
 if n>=2:assert (2-D(.002)*n)/2-D(.002)*n+blo-D(.002)-2>-D(.11)
assert -1+D(1.5)*D(.009)-D(.002)>-D(.989)
assert -1+D(1.5)*D(.379)-D(.002)>-D(.44)
A,O=F(108,7),F(112,27)
assert A*m**4*L**2>D(.97)**2 and A*H**2/16<1 and O*m**2*L**2>1
explower(.403,84*D(.1253)**2);expupper(2.437,84/(A*H**2))
explower(3.565,84**2*D(.14)**2/A);expupper(6.735,84**2/(A*O*H**2))
assert D(.1253)*L/H>F(1,8)
expupper(.39,F(84,64)) # wrong threshold 2.39, at zero error
print('All high/low inequalities passed. Lowering threshold 2.39 fails universal interval check')
# First generation has no conditioning changes. Perform all signed products.
def vec(z):return [str(a) for a in z]
def gate(a,b):
 z=orient(a,b)[0]
 return hit(z) if r(z)<=1 else None
pairs={};hi={};lo={};steps=[]
for i in range(3):
 j=4*i%6
 x,l,_=starter[j]
 side=[]
 assert 2*F(walk['est'][i],1000)<2
 for k in ((i+1)%3,(i+2)%3):
  y=scale(F(boot['top']),P[k]);assert r(y)==F(boot['top'])**2
  side.append([(x,y),(l,y),(l,scale(F(1,2),y))])
 idx=[0,0];cur=[None,None]
 def fill(t):
  while True:
   z=gate(*side[t][idx[t]]);steps.append([j,t,idx[t],int(z!=None)])
   if z:cur[t]=z;return
   idx[t]+=1
 for t in range(2):fill(t)
 while True:
  z=gate(*cur);steps.append([j,2,sum(idx),int(z!=None)])
  if z:break
  t=int(idx[0]==2);idx[t]+=1;fill(t)
 t=int(idx[0]==2);a,b=side[t][idx[t]]
 cur[t]=gate(a,scale(F(1,2),b))
 mate=gate(*cur)
 assert z==scale(2,mate)==scale(sum(z)/sum(x),x) and r(z)>m*m
 pairs[j]=(z,mate);hi[j]=z
 a,h,l=U[i];b,q,s=V[i];assert a+b>4
 lo[j]=hit(K(l,s if a+b-2>=D(2.42)else q))
for j in (1,3,5):
 a,b=(j+1)%6,j-1
 for i,k in ((0,0),(1,0),(1,1)):
  z=gate(pairs[a][i],pairs[b][k])
  if z:break
 hi[j]=z
 assert 2*(U[0][0]+V[0][0]-2)<D(6.70)
 lo[j]=S[j]
def actor(i,j,R,permute=False):
 x=scale(R,hi[i]);assert F(1,64)<r(x)<=1
 out=[]
 for y in (hi[j],lo[j]):
  w=K(y,x) if permute else K(x,y)
  ok=model['cap'](w)
  out.append([vec(w),str(r(w)),int(ok)])
  if ok:
   hit(w)
   if not permute:
    z=hi[(i-1)%6];assert w==scale(sum(w)/sum(z),z)
   break
 return out
trials=[];modes=set();fail=0
for i,j,R in product(range(6),range(6),[F(13,100),F(1,4),F(1,2),F(3,4),F(1)]):
 # use ~.13 as physical radius by conservative rational bisection
 d=10**8;q=int((float(R**2/r(hi[i])))**.5*d)
 while (q+1)**2*r(hi[i])<=d*d*R**2:q+=1
 while q*q*r(hi[i])>d*d*R**2:q-=1
 t=F(q,d);o=actor(i,j,t);reversed_hit=actor(i,j,t,True)[-1][-1]
 assert o[-1][-1]==int((i-j)%6==2)
 fail+=o[-1][-1]!=reversed_hit
 modes.add(tuple(a[-1] for a in o))
 trials.append(dict(left=i,right=j,input=vec(scale(t,hi[i])),sq=str(t*t*r(hi[i])),results=o,reverse=reversed_hit))
assert fail==60 and modes=={(1,),(0,1),(0,0)}
print('180 literal requests, 60 opposite-order disagreements, all three transcripts')
records=[dict(phase=i,high=vec(hi[i]),low=vec(lo[i]),high2=str(r(hi[i])),low2=str(r(lo[i])))for i in range(6)]
Path('diamond.json').write_text(json.dumps(dict(stock=records,requests=trials,steps=steps),separators=(',',':'))+'\n')
