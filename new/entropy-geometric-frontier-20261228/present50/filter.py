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
Z=[sum((-1)**p(x,k^51)*n for x,n in X.items())for k in range(64)]
W=set(range(0,32,2))
assert set(i for i,z in enumerate(Z)if z)==W-{0}|{51}
print('4,382 raw words, 294 names, 512 phases, 4096 leaves. Active count by four taps',dict(sorted(A.items())))
print('Charged Walsh support',[(i,n) for i,n in enumerate(Z) if n])
def vals(B):
 return sorted(x for x in range(64) if x not in B)
def cells(B):
 R=defaultdict(list)
 for x in X:R[tuple(p(x,k)for k in B)].append(x)
 return R
def stat(L):
 n=sum(X[x] for x in L);t=sum((-1)**p(x)*X[x] for x in L)
 return [n,t]
def loss(T):return sum(F(t*t,n*512)for n,t in T)
def flags2(a,c):
 L=[x for x in X if p(x,a)==c];n,t=stat(L);assert t==0
 for b in range(1,64):
  if b==a:continue
  pair=[[x for x in L if p(x,b)==r] for r in (0,1)]
  safe=all(stat(S)[1]==0 for S in pair)
  assert safe==(not any(Z[k] for k in (a,b,a^b)))
  if safe:yield b,pair
# The optimal two-step prefix can be adaptive, the third reading may depend on the leaf.
from functools import cache
@cache
def third(L):
 best=[]
 for c in range(1,64):
  sons=[[x for x in L if p(x,c)==r] for r in (0,1)]
  if not all(sons):continue
  T=list(map(stat,sons));assert all(t for _,t in T)
  best.append((loss(T),c,T))
 return min(best)
singles=sorted(i for i in range(1,64)if Z[i]==0)
planes={};answers=[]
for a in singles:
 prior=[]
 for q in (0,1):
  temp=[]
  for b,pair in flags2(a,q):
   rank=tuple(sorted([a,b,a^b]))
   if rank not in planes:
    k=rank[:2]
    L=list(cells(k).values());R=[stat(t)for t in L]
    assert not any(t for n,t in R)
    zz=[third(tuple(sorted(t)))for t in L]
    planes[rank]=dict(rows=rank,fibres=R,best3=zz,loss=sum(z[0]for z in zz))
   h=[third(tuple(sorted(S)))for S in pair]
   temp.append((sum(z[0]for z in h),b,h))
  prior.append(min(temp))
 answers.append((sum(t[0]for t in prior),a,prior))
best=min(answers)
def trial(ks):return [stat(x)for x in cells(ks).values()]
rigid=min((loss(T),k,c,T)for k in planes for c in range(1,64)if c not in k for T in [trial((*k[:2],c))])
assert len(planes)==240 and len(singles)==47
print('Laws after one and two independent replies',len(singles),len(planes),'adaptive third optimal',best,'fixed',rigid)
print('Third loss spectrum after fixed prefixes',Counter(x['loss']for x in planes.values()))
tap=[]
for a,b in combinations([1,2,16,32],2):
 T=trial([a,b]);tap.append([a,b,T,loss(T)])
assert [v[:2]for v in tap if not v[-1]]==[[1,32]]
print('Actual pair receipts in lag-bit masks and loss',tap)
def out(z):return str(z) if isinstance(z,F)else z
Path('filter.json').write_text(json.dumps(dict(means=M,profiles=X,counts=A,phase=old,Z=Z,planes=list(planes.values()),best=best,rigid=rigid,tap=tap),default=out,separators=(',',':'))+'\n')
# Drop even the safe-prefix restriction on third-read pricing.
@cache
def cost(L,k):
 if not k:return loss([stat(L)]),0
 best=(F(2),0);seen=set()
 for c in range(1,64):
  I=tuple(x for x in L if p(x,c)==p(L[0],c))
  if I==L or I in seen:continue
  seen.add(I);J=tuple(x for x in L if p(x,c)!=p(L[0],c))
  best=min(best,(cost(I,k-1)[0]+cost(J,k-1)[0],c))
 return best
free=cost(tuple(sorted(X)),3);print('Unrestricted adaptive rank three',free,cost.cache_info())
assert free[0]==F(1,4095) and best[0]==rigid[0]==F(1361,5556915)
def trace(L,k):
 v,c=cost(L,k)
 if not k:return stat(L)
 return [c]+[trace(tuple(x for x in L if p(x,c)==i),k-1) for i in range(2)]
tree=trace(tuple(sorted(X)),3)
print('Unrestricted optimal tree',tree)
# Exact maximal balanced nonlinear read
pools=defaultdict(list)
for x,n in X.items():pools[n*(-1)**p(x)].append(x)
groups=[]
def extract(t):groups.append([pools[u].pop()for u in t])
for n in range(1,16):
 while pools[n] and pools[-n]:extract([n,-n])
assert len(groups)==16
for t,k in [([14,-2,-12],4),([14,1,-15],2),([10,3,-13],2),([4,4,-6,-2],2)]:
 for _ in range(k):extract(t)
assert sorted(sum(groups,[]))==list(range(64)) and all(stat(L)[1]==0 for L in groups)
print('Nonlinear optimum',len(groups))
Q=json.loads(Path('filter.json').read_text());Q.update(groups=groups,free=free,tree=tree)
Path('filter.json').write_text(json.dumps(Q,default=out,separators=(',',':'))+'\n')
