from receipt import *
from collections import Counter
def parity(x):return x.bit_count()%2
def dot(x,y):return parity(x&y)
def sig(z):return sum(B(z,100^a)<<i for i,a in enumerate(list(V.values())[:4]))
def q(z):return (sig(z).bit_count()*(sig(z).bit_count()+1)//2)%2
def transition(s,a):return tuple(T(x,a) for x in s)
start=(128,64)
def at(h):return transition(start,h)
def policy(x,w,negative):
 # No history, count, phase, order tag, supplied E flag or program counter.
 v=sig(x^128)
 returning=q(w)
 if v==15 and not returning:return 'E'
 menu=''.join(c for i,c in enumerate('ABCD') if B(x,V[c]) and (v>>i&1)==returning)
 if returning and menu=='AC':
  return 'AC'[B(w,100)^1^negative]
 return menu
def ker(diff):
 # All linear maps on the 8 coordinates. A kernel must avoid every nonzero difference.
 level={(0,)}
 counts=[]
 while level:
  counts.append(len(level));w=min(level);nxt=set()
  for a in level:
   for v in range(1,256):
    if v in a or any(v^u in diff for u in a):continue
    # Generate each extension at its least coset representative.
    if any((v^u)<v for u in a):continue
    nxt.add(tuple(sorted(a+tuple(v^u for u in a))))
  level=nxt
 return counts,w
def solve():
 # Any adjacent duplicate gives an adversarial loop in any fixed diagonal-turn bank.
 allwords=src['cases']
 strict=[h for h in allwords if all(a!=b for a,b in zip(h,h[1:]))]
 assert len(strict)==16 and all(len(set(h[:4]))==4 for h in strict)
 assert all(any(h[i]==h[i+1] for i in range(8)) for h in set(allwords)-set(strict))
 result={}
 for b in (0,1):
  L=[h for h in strict if inv(h)==b];assert len(L)==8
  H=sorted({h[:j] for h in L for j in range(10)},key=lambda h:(len(h),h))
  targets=[''.join(c for c in V if h+c in H) for h in H]
  pairs=[at(h) for h in H];X,W=zip(*pairs)
  assert all(policy(x,w,b)==t for (x,w),t in zip(pairs,targets))
  assert len(set(zip(pairs,targets)))==len(set(pairs))
  # Equal-menu decoder on current readings, i.e. a set of grants, not one actor.
  probes=[[B(p,x) for x in v] for v in (X,W) for p in list(V.values())[:4]]
  rep=core('gate'+str(b),[0]*len(H),targets,probes=probes)['repair']
  closure=[sig(x^128)|(sig(w)<<4) for x,w in pairs]
  diff={a^b1 for a,x in zip(closure,targets) for b1,y in zip(closure,targets) if x!=y}
  counts,kern=ker(diff)
  tag='Minus' if b else 'Plus'
  print(tag,len(H),len(set(pairs)),len(set(targets)),rep['minimum'],rep['probes'],counts,kern,flush=True)
  # Reconstruct linear decoder from a maximal kernel, compile with Core.
  basis=[];span={0}
  for a in sorted(range(1,256),key=int.bit_count):
   if a not in span and all(not dot(a,v) for v in kern):
    basis.append(a);span|={a^s for s in span}
  cols=[[dot(a,z) for z in closure] for a in basis]
  assert len(basis)==9-len(counts)
  thin=core('linear'+str(b),[0]*len(H),targets,probes=cols)['repair']
  assert thin['minimum']==len(basis)
  # Check every runtime continuation of the derived gates. No history fed into policy.
  from functools import lru_cache
  seen=set();running=set()
  def walk(s):
   assert s not in running;running.add(s);seen.add(s)
   M=policy(*s,b);out=[]
   if not M:out=['']
   for a in M:
    u=transition(s,a)
    assert u!=s
    out.extend(a+r for r in walk(u))
   running.remove(s)
   return out
  assert sorted(walk(start))==sorted(L) and seen==set(pairs)
  cols2=dict(x=X,w=W,one=[1]*len(H),menu=ids(targets),slope=list(map(q,W)),stop=[int(not t) for t in targets])
  native(tag,cols2,[(0,'covers(x,menu)'),(1,'covers([x,w],menu)'),(1,'covers([x,slope],stop)'),(0,'covers([x,slope],menu)'),(0,'covers(x,stop)')])
  result[tag]=dict(words=L,prefixes=H,states=pairs,menus=targets,kernels=counts,kernel=kern,basis=basis)
 # Shortest observation to read actual sign on all terminal rows of the two policies.
 final=[at(h) for h in strict];measured=[w for x,w in final];sign=[inv(h) for h in strict]
 r=core('SignOut',[0]*len(strict),sign,probes=[[B(p,w) for w in measured] for p in src['roots']['E']])['repair']
 print('SignOut',r['minimum'],r['probes'])
 print(sorted(set(zip(measured,sign))))
 result['terminal']=dict(words=strict,W=measured,sign=sign,indices=r['probes'])
 save('policy.json',result)
if __name__=='__main__':solve()
