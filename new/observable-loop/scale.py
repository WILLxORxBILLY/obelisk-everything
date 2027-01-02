"""Direct rational vector enumeration and independent finite adversaries."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from pathlib import Path
import json
B=F(8,21);G=F(200,21)
def K(x,y):
 p=[sum(x)-t for t in x];q=[sum(y)-t for t in y]
 return tuple(2*(p[i]*q[j]-q[i]*p[j]) for i,j in [(1,2),(2,0),(0,1)])
def r2(x):return sum(x)**2-3*sum(x[i]*x[i-1] for i in range(3))
def menu():
 Q=(20,5,-4)
 T=[(1,0,0),(0,1,0),(0,0,1)]+[tuple(F(u,21) for u in Q[-i:]+Q[:-i]) for i in range(3)]
 assert all(r2(t)==1 and sum(t)==1 for t in T)
 x=K(T[0],T[3]);assert r2(x)==F(16,21)
 trials=[]
 for i,j,p,q in product(range(6),range(6),range(2),range(2)):
  z=K(*[x,T[i]][::1-2*p]);y=K(*[z,T[j]][::1-2*q])
  g=sum(y)/sum(x)
  if g>0 and sum(z)>0 and y==tuple(g*t for t in x):
   v=r2(z)/r2(x)
   assert r2(z)>=sum(z)**2 and min(1,g*g)<=v<=max(1,g*g)
   trials.append([i,j,p,q,str(g),str(v)])
 assert Counter(t[4] for t in trials)=={'8/21':2,'128/21':2,'8':4,'200/21':2}
 return trials
def test():
 # For each stage allow full attenuation at d=1 or none. Denials separated by q=3.
 # This site acts exactly once per gap after the first root, so per-gap factor H.
 H=F(2);q=3
 assert H**q<=G**(q-1)*B
 # generic bound M=log H and max deficit log(H/B)
 floor2=(B/G/H*B/H)**2
 # Enumerate all ten-visit attenuations and losses (no adjacent denials in windows of three).
 count=0;worst=F(1)
 def dfs(t,r,last):
  nonlocal count,worst
  assert floor2<=r<=1
  if t==10:
   count+=1;worst=min(worst,r);return
  for a in ([1] if t-last<q else [0,1]):
   g=G if a and r*G*G<=1 else B
   after=r*g*g
   assert floor2<=after<=1
   for l in (H,1):dfs(t+1,after/l**2,last if a else t)
 dfs(0,F(16,21),-q)
 # Adversarial ordering with loss at distance 2: C_2(k)-L_2(k)=1.
 # A forced contraction, one denial and two losses approach the analytic floor.
 r=F(16,21);records=[]
 for k in range(1,1601):
  g=G if r*G*G<=1 else B
  r*=g*g
  if k>=2 and (not records or r<records[-1][1]):
   records.append((k,r))
 assert min(r for _,r in records)>=(B/G)**2 and records[-1][1] < F(101,100)*(B/G)**2
 # Persistent overload under density 1/2 with H=2 > geometric mean.
 assert G*B<H**2
 # A fixed zero-loss schedule of expansion at every safe opportunity collapses under ignored losses.
 assert F(1,2**80)<floor2
 return dict(leaves=count,worstSquared=str(worst),floorSquared=str(floor2),tight=[[k,float(v/floor2*(B/H**2)**2)] for k,v in records])
if __name__=='__main__':
 d=dict(menu=menu(),checks=test());print(d['checks'])
 Path('scale.json').write_text(json.dumps(d,indent=1)+'\n')
