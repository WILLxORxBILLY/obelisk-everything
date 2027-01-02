# Reuse definitions from joint.py without printing result, then replay randomized exact construction.
from pathlib import Path
exec(Path(__file__).with_name('core35-joint.py').read_text().split("data=json.load")[0])
from random import Random
def dec_rand(M,rng):
 out=[]
 while M:
  rows=formrows(M)
  while True:
   u=rng.getrandbits(D);a=mp(rows,u)
   if a:break
  while True:
   v=rng.getrandbits(D)
   if p(a&v):break
  b=mp(rows,v);M^=wedge(a,b);out.append((a,b))
 return out
def variant(ax,rows,rng):
 s=ax['s'];L=ax['L'];S=[i for i in range(D) if s>>i&1];inter=[i for i in S if L>>i&1];i0=rng.choice(inter)
 q=sum(1<<k for k,(i,j) in enumerate(PS) if L>>i&1 and L>>j&1)^wedge(1<<i0,L)
 terms=dec_rand(q,rng);vv=[wedge(x,y) for x,y in terms];rng.shuffle(S)
 for i in S:
  w=wedge((1<<i)^(1<<i0),L)
  if rank(vv+[w])>len(vv):terms.append(((1<<i)^(1<<i0),L));vv.append(w)
 assert len(terms)==ax['cost']
 return [(linear(rows,x),linear(rows,y)) for x,y in terms]
data=json.load(open(Path(__file__).with_name('core34-carry-receipt.json')));rs=json.load(open(Path(__file__).with_name('core35-joint-base.json')))
rng=Random(20270102);winners=[]
for (e,u),r in zip(zip(data['E']['axes'],data['U']['axes']),rs):
 best=r['upper'];chosen=None
 # Initial exact program as fallback.
 chosen=[(linear(E,a),linear(E,b)) for a,b in e['gates']]+[(linear(U,a),linear(U,b)) for a,b in u['gates']]
 for k in range(512):
  g=variant(e,E,rng)+variant(u,U,rng)
  x=rank([wedge(a,b) for a,b in g])
  if x<best:best=x;chosen=g
  if best==r['lower']:break
 # remove dependent wedges, retain exact raw input product masks
 kept=[];v=[]
 for a,b in chosen:
  m=wedge(a,b)
  if rank(v+[m])>len(v):kept.append((a,b));v.append(m)
 assert len(kept)==best
 ge,Qe,Le=pols(e,E);gu,Qu,Lu=pols(u,U);assert rank(v+Qe+Qu)==best
 r['optimized_upper']=best;r['witness']=kept;winners.append(r)
 print(r['axis'],r['lower'],r['upper'],best)
json.dump(winners,open('core35-joint-optimized.json','w'),indent=2)
print('totals',sum(x['lower'] for x in winners),sum(x['optimized_upper'] for x in winners))
