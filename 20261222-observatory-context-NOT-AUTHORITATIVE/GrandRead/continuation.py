from joint import *
from itertools import product
from functools import lru_cache
reach=lru_cache(None)(reach)
def pareto(options):
 keys=sorted(options)
 return [options[k] for k in keys if not any(t!=k and all(x<=y for x,y in zip(t,k))for t in keys)]
def branches(X,Y,needed):
 d={}
 for state,to in reach(X).items():
  if not all(all(probe(state,j))for j in needed):continue
  back=reach(state)[Y]
  key=len(to),len(to)+len(back)
  d.setdefault(key,(to,back))
 return pareto(d)
def solve(t,mask):
 need=[a for a in range(4)if mask>>a&1]
 W=tuple(t['menu']);T=t['target'];opt={}
 for X,p in reach(W).items():
  for a in range(4):
   r=probe(X,a)
   if len(set(r))<2 or len(set(zip(r,T)))!=2:continue
   Z=step(X,a);tails=[]
   for b in [0,1]:
    sub=lambda V:tuple(x for x,v in zip(V,r)if v==b)
    tails.append(branches(sub(Z),sub(W),need))
   for pair in product(*tails):
    n=len(p)+1
    times=n,n+max(len(t)for t,b in pair),n+max(len(t)+len(b)for t,b in pair)
    opt.setdefault(times,dict(i=t['i'],mask=mask,cost=times,prefix=p+(a,),flip=T[0]^r[0],tails=pair))
 return pareto(opt)
if __name__=='__main__':
 A=[p for t in tasks for mask in range(16) for p in solve(t,mask)]
 Path('fronts.json').write_text(json.dumps(A,indent=1))
 print('entries',len(A),'feasible',len(set((a['i'],a['mask'])for a in A)))
 print('fronts',Counter(Counter((a['i'],a['mask'])for a in A).values()))
 print('mask sizes',Counter(m for i,m in set((a['i'],a['mask'])for a in A)))
 for a in A:
  if a['i']==85 or a['mask']==6:print(a['i'],a['mask'],a['cost'],a['prefix'],a['tails'])
