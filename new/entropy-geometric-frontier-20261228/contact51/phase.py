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
# Full causal receipt, with an explicitly declared phase connection.
import sys
sys.path.insert(0,str(Path.cwd()))
import schedule as sc
orders=[list(range(36)),[1,2,3,4,0]+list(range(5,36))]
for i,o in enumerate(orders):
 y=0;trace=[]
 for g in o:
  assert sc.options(y)[0]>>g&1
  y|=1<<g
  assert not sc.doomed(y)
  if g%12 in (0,3):trace.append((g%12)==0)
 assert y==sc.ALL and trace[0]==(i==0)
results={}
for name in ('original','four_slide'):
 digits=[int(r[name])for r in rows if r['name']=='286']
 assert all(digits==[int(r[name])for r in rows if int(r['name'])==j]for j in range(287,294))
 stats=[]
 for k in range(10):
  q=1<<k;z=[sum(digits[j::q])for j in range(q)]
  lost=F(q*sum(x*x for x in z),512**2)
  U=(1-lost)*w;R=d*d+U
  assert (64*U==3*R**2)==(k<=5 if name=='original' else k==0)
  stats.append(dict(q=q,z=z,loss=str(lost),U=str(U),r2=str(R)))
 print(name,[x['loss']for x in stats])
 results[name]=stats
assert results['four_slide'][1]['loss']=='25/4096'
Path('phase.json').write_text(json.dumps(dict(orders=orders,stats=results),separators=(',',':'))+'\n')
