"""Literal sequence of K requests. Fixed precision encloses squared radii, never supplies an operand."""
import sys,json
from pathlib import Path
sys.path.insert(0,'.')
from antipode import alpha,beta,l,h,b,F,r
from rail import phase,ratio
from charge import B
assert __debug__
tour=json.load(open('../floor48/tour8.json'))
bits=1536;D=1<<bits
def pack(i,x):return (i,int(r(x)*D),-int(-r(x)*D//1))
def save(x):return [x[0],str(x[1]//(D>>80)),str(-(-x[2]//(D>>80)))]
def run(pattern):
 A=pack(0,alpha);R=pack(3,beta);P=pack(1,b[1][0]);Q=pack(5,b[5][0])
 payload=pack(3*B(255,tour[0]),b[3*B(255,tour[0])][0])
 steps=[];calls=[];loops=[];count=0
 def prod(x,y,scan=False):
  nonlocal count
  if not scan and phase(x[0],y[0])<0:x,y=y,x
  p=phase(x[0],y[0]);f=pattern[count%len(pattern)];count+=1
  if p<0:
   assert scan
   calls.append([x[0],y[0],-2]);return
  m=ratio[x[0]%2]*f*f
  d=m.denominator*D
  lo=x[1]*y[1]*m.numerator//d
  hi=-(-x[2]*y[2]*m.numerator//d)
  if lo>D:
   calls.append([x[0],y[0],-1]);return
  assert D//64<lo<=hi<=D and (hi-lo)*2**80<D
  v=p,lo,hi
  calls.append([x[0],y[0],*save(v)])
  return v
 def ladder(x,y):
  u=[x]
  while not (z:=prod(u[-1],y)):extend(u,len(u))
  assert 1<=len(u)-1<=24
  return u,z
 def down(x):return prod(prod(x,R),A)
 def extend(seq,k):
  while len(seq)<=k:seq.append(down(seq[-1]))
  return seq[k]
 for idx,x in enumerate(tour):
  y=tour[(idx+1)%120];a=x^y;bit=B(255,x);moves=6-3*B(255,a)
  assert payload[0]==3*bit
  begin=count
  for sub in range(moves):
   calls=[];ps,qs=save(P),save(Q)
   U,first=ladder(P,Q);V,_=ladder(Q,P)
   i,j=len(U)-1,len(V)-1;p,q=U[i],V[j]
   W=prod(prod(R,extend(U,6)),prod(R,extend(V,6)))
   g,h4=prod(W,P),prod(W,Q)
   nP=nQ=None
   for k in range(26):
    Z=first if k==0 else prod(p,extend(V,k))
    nP=nP or prod(g,Z);nQ=nQ or prod(h4,Z)
    if nP and nQ:break
   assert nP[0]==1 and nQ[0]==5 and min(nP[1],nQ[1])*1000000>D*916**2
   prep=len(calls);assert prep<=230
   u,v,m=prod(R,p),prod(R,q),prod(p,q)
   uh,vh=prod(R,P),prod(R,Q)
   hi=prod(prod(prod(vh,uh),P),vh)
   def probe(z):return prod(payload,z,True)
   def scan():
    for strong,weak in [(P,prod(u,m)),(g,u),(hi,R),(h4,v),(Q,prod(v,m))]:
     if z:=probe(strong) or probe(weak):return z
    if z:=probe(A):return z
    assert payload[0]==2
    for t in range(1,j+2):
     if t<=j:a0=prod(p,V[t]);s1,s2=u,v
     else:
      pp,qq=down(p),down(q);s1,s2,a0=prod(R,pp),prod(R,qq),prod(pp,qq)
     if z:=probe(prod(prod(s1,a0),prod(s2,a0))):return z
    raise AssertionError
   out=scan()
   assert out[0]==(payload[0]-1)%6 and len(calls)<=400
   steps.append([idx,sub,ps,qs,save(payload),save(out),i,j,k,prep,calls])
   P,Q,payload=nP,nQ,out
  assert payload[0]==3*B(y,255)
  loops.append([x,a,y,1-2*bit,moves,count-begin])
 assert len(steps)==384 and sum(v[3] for v in loops)==-8
 print('384 scans, 120 readings, calls',count,'writes',sum(z[2]>=0 for s in steps for z in s[-1]),'largest scan',max(len(s[-1])for s in steps))
 return dict(pattern=list(map(str,pattern)),steps=steps,lap=loops)
z=run([l,h,h,l,l,h,l])
Path('live.json').write_text(json.dumps(z,separators=(',',':'))+'\n')
for seq in [[l],[h],[F(1)]]:run(seq)
