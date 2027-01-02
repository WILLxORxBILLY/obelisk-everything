"""The actual packet and all safe flags. Integers and fractions only."""
import csv,json
from itertools import combinations,product
from collections import Counter,defaultdict
from fractions import Fraction as F
from pathlib import Path
assert __debug__
s=Path('../cycle/winner.txt').read_text().strip();assert len(s)==512
assert len({(s+s)[i:i+9]for i in range(512)})==512
p=lambda x,k=51:(x&k).bit_count()%2
rows=list(csv.DictReader(open('../marked/packet.csv')))
assert len(rows)==4382 and len(set((x['name'],x['raw_rank'])for x in rows))==4382
X=Counter();A=Counter();M=[];old=[];leaves=set()
for i in range(294):
 r=[{k:int(v)if v else None for k,v in x.items()}for x in rows if int(x['name'])==i]
 assert sum(x['weight']for x in r)==512
 M.append(sum(x['weight']*x['four_slide']for x in r)//512)
 if i<286:
  assert len(r)==1 and r[0]['original']==r[0]['four_slide'] and r[0]['phase']==None
  continue
 assert len(r)==512 and [x['phase']for x in r]==list(range(512))
 for j,x in enumerate(r):
  a=x['leaves'];leaves.add(a)
  assert ((a^(a>>3)^(a>>6))&7)==i-286
  assert a.bit_count()%2+2*(a&63)+128*(a>>10)==x['raw_rank']
  b=[int(s[(j+l)%512])for l in(0,4,2,8,6,10,1,3)]
  v=sum(2**l*t for l,t in enumerate(b))
  assert v==x['X8'] and v%64==x['X6'] and x['weight']==1
  assert p(v)==(x['Dwire_c']^x['lift_c']) and (-1)**p(v)==x['four_slide'] and x['original']==1-2*b[0]
  if i==286:
   X[x['X6']]+=1;A[''.join(str(b[k])for k in (0,1,4,5))]+=1;old.append(v%64)
assert leaves==set(range(4096)) and Counter(M)=={1:269,-1:17,0:8} and len(X)==64
assert F(sum(M),294)==F(6,7)
w=F(4,147);d=F(6,7)
assert d*d+w==F(16,21) and 64*w==3*(d*d+w)**2
T=json.load(open('../attach52/twins.json'))
groups={tuple(int(y['steps'][j-1]<0)for j in T['diff']):i for i,y in enumerate(T['rows'])}
assert len(groups)==4
# All nonidentity lag rotations. An extra phase selector is an intervention.
digs=[int(r['four_slide'])for r in rows if r['name']=='286']
assert sum(digs)==sum(x*(-1)**int(a)for x,a in zip(digs,s))==0
profile=[]
for k in range(512):
 w0=[0]*4;b0=[0]*4;r0=r1=r2=0
 for i,x in enumerate(digs):
  a,b=int(s[i]),int(s[(i+k)%512]);j=groups[a,b]
  w0[j]+=1;b0[j]+=x
  r0+=(-1)**(a+b);r1+=x*(-1)**b;r2+=x*(-1)**(a+b)
 for (a,b),j in groups.items():
  assert 4*b0[j]==(-1)**b*r1+(-1)**(a+b)*r2 and 4*w0[j]==512+(-1)**(a+b)*r0
 assert (min(w0)>0)==(k!=0)
 loss=sum(F(t*t,512*n)for t,n in zip(b0,w0) if n)
 assert (loss==0)==(r1==r2==0)
 profile.append(dict(k=k,n=w0,z=b0,corr=[r0,r1,r2],loss=str(loss)))
zeros=[v['k']for v in profile[1:]if v['loss']=='0']
print('Lossless nonzero lags',len(zeros),zeros)
print('Largest loss',max((F(v['loss']),v['k'])for v in profile))
def ns(v):return F(v['loss'])
best=max(map(ns,profile));floor=min(ns(v)for v in profile if ns(v)>0)
print('Extremizers',[(v,[p0['k']for p0 in profile if ns(p0)==v][:16])for v in (floor,best)])
assert profile==json.load(open('../attach52/lags.json'))
assert zeros==[3,7,10,224,256,266,286]
assert [k for k in zeros if len(set(profile[k]['n']))==1]==[3,7,256,266,286]
assert floor==F(1,16383) and best==F(37,1015)
assert min(F(1 if a%2 else 2,a*(256-a))for a in range(1,256))==floor
assert sum(v['loss']==str(floor)for v in profile)==sum(v['loss']==str(best)for v in profile)==1
# Matched readers on the actual compiled resident states.
D=json.load(open('build.json'))
def bitreading(x,y):return sum((b&y).bit_count()for j,b in enumerate(D['B']) if x>>j&1)%2
def history(h,plan):
 codes=[dict(D['templates'][k]['code'])for k,_ in plan]
 inv=[{v:m for m,v in c.items()}for c in codes]
 state=[1]*len(plan);path=[state[:]];used=set()
 for g,grade in zip(h['order'],h['grades']):
  assert g not in used and set(D['parents'][g])<=used
  b,= [i for i,(k,ids)in enumerate(plan)if g in ids]
  k,ids=plan[b]
  actor,=[a for m,j,h1,a in D['templates'][k]['edges']if inv[b][state[b]]==m and ids[j]==g]
  assert bitreading(actor,state[b])
  state[b]^=actor;used.add(g)
  seen={i for l,(_,scope) in enumerate(plan)for j,i in enumerate(scope)if inv[l][state[l]]>>j&1}
  assert seen==used
  J=sum((i%12==0)-(i%12==3) for i in seen)
  assert grade==[46,138,11,140,173,8][J%6]
  path.append(state[:])
 return path
paths={k:[history(h,v)for h in T['rows']]for k,v in D['plans'].items()}
for name,hh in paths.items():
 for t in range(37):
  for i,j in product(range(4),repeat=2):
   assert (hh[i][t]==hh[j][t])==(i//2==j//2 if t==12 else i%2==j%2 if t==15 else True)
 assert len({tuple(tuple(t)for t in h) for h in hh})==4
 print(name,'separate only at 12 and 15',[(h[12],h[15])for h in hh])
hidden=[]
for v in profile:
 a,b,c=[F(x,512)for x in v['corr']]
 if v['k']:
  assert abs(a)<1
  assert F(v['loss'])==b*b+(c*c+a*a*b*b)/(1-a*a)
  if not b and c:hidden.append(v['k'])
 U=w*(1-F(v['loss']))
 assert (64*U==3*(d*d+U)**2)==(not b and not c)
 v.update(live=str(b*b),extra=str(F(v['loss'])-b*b),U=str(U),r2=str(d*d+U))
print('Separated only by two retained cuts',len(hidden),hidden)
print('Lag 26',profile[26])
assert len(hidden)==61 and profile[26]['loss']=='25/4096'and profile[26]['live']=='0'
assert groups=={(a,b):3-2*a-b for a,b in product(range(2),repeat=2)}
Path('phase.json').write_text(json.dumps(dict(paths=paths,lags=profile,hidden=hidden,selector=s,sign=digs),separators=(',',':'))+'\n')
