from pre import *
from collections import defaultdict
def options(i,S=orig):
 h=H[i]
 return [s for s in g.all if all(B(s,my(x))==p[x]*B(x,h) for x,j in S if i==j) and not B(s,z) and B(s,h^z) and not q(s)]
def actors(piv):
 return [mul({P:1},{0:1,h^z:(-1)**f(h,z)}) for P,h in zip(piv,H[:4])]
def group(Z):
 a={():{0:1}}
 for w in words:
  for i,h in enumerate(w):
   if not w[:i+1] in a:a[w[:i+1]]=a[w[:i]] if h==4 else mul(Z[h],a[w[:i]])
 return a
def census():
 O=[options(i) for i in range(4)]
 L=sorted(words)
 masks=Counter();price=Counter();equiv=defaultdict(set)
 for ps in itertools.product(*O):
  d=group(actors(ps))
  pos=tuple(norm(d[w]) for w in L);P=tuple(proj(d[w]) for w in L)
  labs=tuple(1 if pos[i]==pos[j] else -1 if P[i]==P[j]else 0 for i,j in itertools.combinations(range(len(L)),2))
  masks[labs]+=1
  key=''.join(str(B(s,H[4]))for s in ps)
  equiv[key].add(labs)
  price[len(set(pos)),len(set(P)),labs.count(-1)]+=1
 print(price,len(masks),list(masks.values())[:16],{k:len(v)for k,v in equiv.items()})
 L0=next(iter(equiv["0000"]))
 print(Counter((a,tuple(sorted(set(b[i] for b in masks)))) for i,a in enumerate(L0)))
if __name__=='__main__':census()
