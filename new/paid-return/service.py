"""Exact service compiler. Numbers evolving online are squared radii."""
from repair import *
import rail as K
from fractions import Fraction as F
from math import log,sqrt
lo,hi=F(199,200),F(201,200)
def setup():
 bank,st,odd=K.stock()
 assert (len(st),list(map(len,odd)))==(39,[4]*3)
 held={i:(bank[i][0],K.K(bank[i+1][1],bank[i-1][2])) for i in (0,2,4)}
 for i in (1,3,5):
  h,l=held[(i+1)%6];z=held[i-1][1]
  held[i]=K.K(h,z),K.K(l,z)
 vals=[]
 for i in range(6):
  p=i%2
  v=[]
  for a in held[i]:
   assert a==K.scale(sum(a)/sum(K.S[i]),K.S[i])
   assert F(1,64)<K.r(a)*lo**(2*p)<=K.r(a)*hi**(2*p)<1
   v.extend([K.r(a)*K.ratio[p]*e**(2+2*p) for e in (lo,hi)])
  a,b,c,d=v
  assert 1<a<b and c<d<1 and c*64>b
  if i>1:assert v==vals[p]
  vals.append(v)
 return vals[:2],held
gains,held=setup()
def price(p,d,high):
 return 9+10*d+(1+p)*(2-high)+8
def bounds():
 H=[g[0] for g in gains];L=[g[2]for g in gains]
 assert H[0]/L[0]==H[1]/L[1]
 results=[]
 for period in [0,2,4,6,8,10]:
  # squared-radius gain product, mean work on the worst aligned repetition
  n=period or 2
  g=(H[0]*H[1])**(n//2)*(L[1]/H[1] if period else 1)
  cost=n//2*97+2*bool(period)
  # interval on the per-work radius retention factor, exact rational comparison
  a,b=0,2000000
  while a+1<b:
   m=(a+b)//2
   if g*F(m,1000000)**(2*cost)>=1:b=m
   else:a=m
  assert g*F(a,1000000)**(2*cost)<1<=g*F(b,1000000)**(2*cost)
  results.append(dict(period=period,cost=cost,gain2=str(g),ppm=[a,b],limit=log(g)/(2*cost)))
 return results
P=next(p for p in U if B(p,T[0])!=B(p,T[1]))
paths=json.load(open(out/'arms.json'))['paths']
def step(x,k,phase,r2,blocked,ret,err,trace=False):
 p=phase%2
 events=[]
 def pay(label):
  nonlocal r2
  r2*=ret**2
  if trace:events.append([label,float(sqrt(r2))])
 first=True;start=x
 path=[]
 while True:
  path.append(x)
  for i in range(8):pay('tap '+str(i))
  pay('decode '+str(x))
  if first:i0=q(x);first=False
  if x==t:break
  a=policy[x]
  assert B(a,x)
  pay('turn '+str(a))
  x^=a
 assert path==paths[start]
 for j in (1,0):
  if p:pay('remake '+str(j))
  pay('request '+str(j))
  mul=K.r(held[(phase-2)%6][1-j])*K.ratio[p]*err**(2+2*p)
  if (j and blocked) or r2*mul>1:continue
  r2*=mul
  if trace:events[-1]+=[float(sqrt(r2))]
  break
 else:raise AssertionError
 pay('address A');pay('address R')
 v=[A[i0],R[j],T[k]]
 for h in [0,2,0]:
  i,l=edges[h];hit=B(v[i],v[l]);pay('gate '+str(hit));v[l]^=hit*v[i]
 pay('read T')
 bit=B(P,v[2])^B(P,T[0])
 assert v==[A[i0],R[j],T[bit]] and bit==k^(i0*j)
 pay('append');pay('release')
 if trace:assert len(events)==price(p,len(path)-1,j)
 return bit,(phase-1)%6,r2,j,events
policy={x:a['actor'] for a in json.load(open(out/'arms.json'))['arms'] for x in a['states']}
def run():
 costs=bounds()
 print('retention',[(z['period'],z['ppm'])for z in costs])
 # All cap decisions, even when odd high is forbidden, cost actual work.
 total=0
 for x,k,i,block,e,r in it.product(range(1,256),range(2),range(2),range(2),(lo,hi),(F(1,4),F(1))):
  b,p,v,j,ev=step(x,k,i,r*r,block,F(999,1000),e,True)
  assert 0<v<=1 and (not block or not j)
  total+=1
 print(total,'transactions, all grades and both initial bits')
 xs=[next(x for x in range(1,256) if len(paths[x])==d+1) for d in range(4)]
 example=[]
 k,i,r=0,1,F(1,4)
 for n in range(12):
  x=xs[(3-n)%4]
  k,i,r,j,ev=step(x,k,i,r,n%4==0,F(999,1000),lo,True)
  example.append(dict(x=x,k=k,high=j,events=ev))
 save('service.json',dict(gains=[[str(x)for x in row]for row in gains],held=[[[str(z)for z in v] for v in held[i]]for i in range(6)],costs=costs,tap=P,example=example))
 # history fibres, exact charge, missing journal and branch flag
 X1=list(it.product(range(1,256),(0,1)))
 cols=dict(start=[x for x,j in X1],charge=[q(x) for x,j in X1],branchhit=[j for x,j in X1],
           receipt=[j*q(x) for x,j in X1],done=[t]*len(X1))
 native('Trace',cols,[(False,'covers([done,branchhit,receipt],start)'),(False,'covers([done,receipt],branchhit)'),
  (False,'covers([done,branchhit],receipt)'),(True,'derive([charge,branchhit],receipt)')])
 assert Counter(cols['receipt'])=={0:390,1:120}
 # Removing the current before/after seal allows both executed and pending.
 call('Compute',head+['case old = '+vec(expr(T[k]) for i,j,k in rows),
 'case new = '+vec(formulas([0,2,0],u)[2]for u in rows),
 'read delta = other(compare('+expr(P)+',new),compare('+expr(P)+',old))',
 'read charged = '+vec(i for i,j,k in rows),'read yes = '+vec(j for i,j,k in rows),
 'read gap = other(delta,change(charged,yes))','read z = '+vec([0]*8),'prove force(z,0,gap,0)',
 'refute covers([delta],yes)','refute covers([yes],delta)'])
if __name__=='__main__':run()
