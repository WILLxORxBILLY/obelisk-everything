from continuation import *
def acts(m):return [-1]+[a for a in range(4)if m>>a&1]
def intervened(z,a):return z if a<0 else step(z,a)
def serve(X,Y,m,hidden):
 opts={}
 for z,p in reach(X).items():
  if not all(all(probe(z,a))for a in acts(m)[1:]):continue
  C=[intervened(z,a)for a in acts(m)]
  if hidden and any(c!=z for c in C):continue
  paths=[reach(c)[Y]for c in C]
  key=(len(p),len(p)+max(map(len,paths)))
  opts.setdefault(key,(p,paths))
 return pareto(opts)
def policies(t,m,hidden=False):
 W=tuple(t['menu']);T=t['target'];opt={}
 for X,p in reach(W).items():
  for a in range(4):
   r=probe(X,a)
   if len(set(r))<2 or len(set(zip(r,T)))!=2:continue
   Z=step(X,a);tails=[]
   for b in [0,1]:
    sub=lambda V:tuple(x for x,v in zip(V,r)if v==b)
    tails.append(serve(sub(Z),sub(W),m,hidden))
   for pair in product(*tails):
    n=len(p)+1
    times=n,n+max(len(t)for t,b in pair),n+max(len(t)+max(map(len,b))for t,b in pair)
    opt.setdefault(times,dict(i=t['i'],mask=m,cost=times,prefix=p+(a,),flip=T[0]^r[0],tails=pair))
 return pareto(opt)
if __name__=='__main__':
 for h in (False,True):
  vals=[z for t in tasks for m in range(16)for z in policies(t,m,h)]
  P=Path('silent.json'if h else 'visible.json');P.write_text(json.dumps(vals,indent=1))
  print(h,len(vals),len(set((v['i'],v['mask'])for v in vals)),Counter(v['mask']for v in vals))
  for v in vals:
   if v['i']==85 and v['mask']in (6,8,14):print(v)
