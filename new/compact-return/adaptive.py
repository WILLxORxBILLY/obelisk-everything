from transfer import *
def balanced(a,Q):
 W=[v for v in X[1:] if not B(v,a) and not B(v,t)]
 def hot(u,j):return a^u^(t*(Q[u]^j))
 def match(color,excluded):
  M={}
  def add(x,seen):
   for w in W:
    if w not in seen and w not in excluded[x] and B(x,w)==color:
     seen.add(w)
     if w not in M or add(M[w],seen):
      M[w]=x;return True
   return False
  assert all(add(x,set()) for x in W)
  return {x:w for w,x in M.items()}
 p={t:[(t,t)]}
 for v in W+[0]:
  s=hot(v,0);x=s^t
  p[s]=[(s,t),(s,s),(t,s)]
  p[x]=[(x,t),(x,s),(x,x),(s,x),(t,x)]
 prev={}
 for color in [0,1]:
  w=match(color,{v:set() for v in W})
  u=match(color,{v:{w[v],prev.get(w[v])} for v in W})
  prev={w[v]:u[v] for v in W}
  for v in W:
   x=v^(t*(1-color));g=hot(u[v],Q[x]);s=hot(w[v],Q[x])
   p[x]=[(x,t)]+([(x,s^t)] if Q[x] else [])+[(x,s),(g,s),(g,x)]+([(g^t,x)] if Q[x] else [])+[(t,x)]
 return p
def ask(mask,p):return B(mask>>8,p[0])^B(mask&255,p[1])
def tree(cuts,raw):
 # Read heat first, then use the surviving conflict classes.
 points=[r for _,r,_,_ in cuts]
 basis0=basis([t]+[x for x in X[1:] if not B(t,x)])
 panel=basis(basis0+bits)
 def side(i):return 256 if i==0 else 1
 def build(I,work):
  if len(I)==1:return I[0]
  def part(mask):
   c=[[],[]]
   for i in I:c[ask(mask,points[i])].append(i)
   return c
  if work:
   m=work[0];sub=part(m);todo=[work[1:]]*2
   if any(not h for h in sub):return build(I,work[1:])
  elif len(I)>4:
   heat=tuple(B(t,x)for x in points[I[0]])
   if any(heat):
    j=1 if heat[1] else 0
    return build(I,[side(j)*p for p in panel[1:]])
   if raw:
    m=next(v for p in panel[1:-1] for v in (p,256*p) if all(part(v)))
    sub=part(m);todo=[[],[]]
   else:return build(I,[257*p for p in panel[1:]])
  else:
   m=next(p*j for j in (1,256) for p in X[1:] if max(map(len,part(p*j)))<=(len(I)+1)//2)
   sub=part(m);todo=[[],[]]
  return [m]+[build(c,w) for c,w in zip(sub,todo)]
 T=build(list(range(len(cuts))),[256*t,t])
 def replay(i):
  u=T;cost=0
  while type(u)==list:
   if raw:assert not (u[0]>>8 and u[0]&255)
   u=u[1+ask(u[0],points[i])];cost+=1
  assert u==i
  return cost
 counts=Counter(map(replay,range(len(points))))
 print('raw',raw,counts)
 assert max(counts)==(15 if raw else 11)
 return T
if __name__=='__main__':
 data=json.load(open(out/'paths.json'))
 p=balanced(data['a'],data['charge'])
 D,C=graph(U+[t])
 rest,cuts=audit(p,D)
 assert rest==[0] and len(cuts)==1255
 assert len({(x,action) for x,z,action,i in cuts})==1255
 save('adaptive.json',dict(paths=p,raw=tree(cuts,True),joint=tree(cuts,False)))
