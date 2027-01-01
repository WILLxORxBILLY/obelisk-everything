"""Passive transfer model and exact countercontrols. Normalized equal capacities."""
from synthesis import *
from math import log
from fractions import Fraction as F
def flight(S,n=9):
 # v'(time) = S-j-2v; y(0)=0. exp(2 tau) rational at each service.
 E=F(1);points=[]
 for j in range(n):
  if S-j<=2:break
  E*=F(S-j,S-j-2)
  points.append([j+1,E.numerator,E.denominator,log(E)/2])
 return points
def cut(S,cap,loss,k):
 # Worst reservoir after an initial allowable diversion. No arithmetic on timestamps.
 M=max(S-loss,0)
 j=0;v=0
 while j<k and M-j>2*cap:
  assert v<cap
  v=cap-1;j+=1
 if j<k:assert 2*v<=M-j<=2*cap
 return j
def run():
 controls=0
 for s in range(51):
  for c in range(2,11):
   for loss in range(min(s+1,9)):
    for k in range(1,13):
     got=cut(F(s,2),F(c,2),F(loss,2),k)
     assert (got==k)==(s>2*(k-1)+2*c+loss)
     controls+=1
 assert flight(11)[-1][1:3]==[55,1] and len(flight(10))==8
 p=json.load(open('data/policy.json'))
 rows=[]
 for name in ['Plus','Minus']:
  for h in p[name]['words']:
   step=[]
   for j in range(10):
    x,w=at(h[:j]);enabled=policy(x,w,int(name=='Minus'))
    assert B(x,w)==1
    progress=(8-sig(x^128).bit_count()+1 if q(w) else sig(x^128).bit_count())
    assert progress==j
    assert (j==9 and enabled=='') or (j<9 and h[j] in enabled)
    step.append(dict(x=x,w=w,p=sig(x^128),mark=q(w),hot=B(x,w),menu=enabled))
   rows.append(dict(word=h,sign=name,trace=step))
 # Unfinished models at an observation cut: scaled input on the connected path, R+spill measured separately.
 X=[(i,j,r,l) for i in range(13) for j in range(10) for r in range(2) for l in range(3) if i==j+r+l]
 I,J,R,L=map(list,zip(*X))
 done=[int(j==9) for j in J]
 core('balance',I,done,probes=[R,L])
 native('Balance',dict(inflow=I,buffer=R,loss=L,done=done,count=J),[
 (0,'covers(inflow,done)'),(0,'covers([inflow,buffer],done)'),(0,'covers([inflow,loss],done)'),
 (1,'covers([inflow,buffer,loss],done)'),(1,'force(inflow,11,done,"free")'),(1,'force(inflow,12,done,1)')])
 # Input here is delivered supply at a cut. This differs from initial tank inventory S.
 save('drive.json',dict(checks=controls,run=rows,over=flight(11),critical=flight(10)))
 print('All 16 routes, force/shortfall controls',controls,'t9',flight(11)[-1])
if __name__=='__main__':run()
