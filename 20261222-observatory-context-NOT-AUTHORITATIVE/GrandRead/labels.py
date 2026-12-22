from continuation import *
def acts(m):return [-1]+[a for a in range(4)if m>>a&1]
def intervened(z,a):return z if a<0 else step(z,a)
def serve(X,Y,m,hidden):
 opts={}
 for z,p in reach(X).items():
  if not all(all(probe(z,a))for a in acts(m)[1:]):continue
  C=[intervened(z,a)for a in acts(m)]
  if len(set(C))>hidden:continue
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
A={}
for i,m in sorted(set((v['i'],v['mask'])for v in json.load(open('visible.json')))):
 for n in range(1,len(acts(m))+1):
  p=policies(tasks[i],m,n)
  if p:A[f'{i}.{m}']=[n,p];break
print(Counter(x[0]for x in A.values()),Counter((len(acts(int(k.split('.')[1]))),x[0])for k,x in A.items()))
print(A['85.6'])
Path('labels.json').write_text(json.dumps(A,indent=1))
