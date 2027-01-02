"""Recover the middle layer on actual five actors and solve every feedback forest."""
import json,sys
from pathlib import Path
from itertools import product
sys.path.insert(0,str(Path.cwd()))
from repair import A,B,S,T,p
D=json.load(open('repair.json'))
V=D['space'];chain=[2,0,1,5,7]
def phi(x):
 diff=x^46;y=[0,1,1,1,0,0]
 for i,j in enumerate(chain):
  if diff>>j&1:y[i]^=1;y[i+1]^=1
 return ''.join(map(str,y))
def view(x):return tuple(p(1<<i,x)for i in chain)
def extra(x):return int(all(view(x)))*p(8,x)
assert len(set(map(phi,V)))==20
for x in V:
 z=phi(x)
 assert z.count('1')==3 and phi(x^134)==''.join(str(int(i)^1)for i in z)
 for i,j in enumerate(chain):
  assert view(x)[i]==int(z[i]!=z[i+1])
  assert phi(T(j,x))==z[:i]+z[i+1]+z[i]+z[i+2:]
assert [x for x in V if all(view(x))]==[10,140]
assert [x for x in V if extra(x)]==[10]
def ranks(f):
 t={x:f(x)for x in V};out=[]
 while True:
  out.append(len(set(t.values())))
  z={x:(t[x],*(t[T(i,x)]for i in chain))for x in V}
  if len(set(z.values()))==out[-1]:return out
  t={x:list(z.values()).index(v) for x,v in z.items()}
rank=dict(bank=ranks(view),extra=ranks(extra),both=ranks(lambda x:(view(x),extra(x))),
          pair=[ranks(lambda x:x in [S[h],S[h+3]])for h in range(3)],
          linear=[ranks(lambda x:p(S[h]^S[h+3],x)) for h in range(3)])
print('Closed future ranks',rank)
# Independent graph checks used in lean/Corner.lean.
hood=lambda x:{x}|{T(i,x)for i in A}
assert hood(8)=={8,10,12,136} and hood(46)=={46,14,42}
assert {x for x in V if hood(x)&{173,175}}=={141,172,173,175}
assert all(T(i,x^134)==(T(i,x)^134)for i in A for x in V)
def search(h,strict):
 # Attach one simple path per start. Shared vertices require the same suffix.
 starts={c['x']:c['y']for c in D['cases']if c['h']==h}
 def rec(act,dst,paths):
  if len(paths)==len(starts):
   test={x for x in act if (x^134) in act and act[x]!=act[x^134]}
   yield (max(len(test&set(l))for l in paths),len(test)//2,max(map(len,paths))-1,len(act),paths,sorted(test))
   return
  start=list(starts)[len(paths)];y=starts[start]
  def visit(r,move,goal):
   x=r[-1]
   if x==y:
    yield from rec({**move,x:0},goal,paths+[r]);return
   for j in chain:
    z=T(j,x)
    if z in r or move.get(x,x^z)!=x^z or goal.get(z,y)!=y or (strict and z!=y and z in S):continue
    yield from visit(r+[z],{**move,x:x^z},{**goal,z:y})
  yield from visit([start],act,dst)
 return rec({},dict(starts),[])
def choose(strict):
 best=[];meta=[]
 for h in range(3):
  d=list(search(h,strict))
  price=min(r[0] for r in d)
  assert price==1+int(strict and h==1)
  good=[r for r in d if r[0]==r[1]==price and r[2]<=4];best.append(good)
  meta.append((len(d),price,len(good)))
 assert [k[0]for k in meta]==([36,118,14]if strict else [208,574,267])
 ans=min((len(set(a[-1]+b[-1]+c[-1]))//2,len(set(sum(a[4]+b[4]+c[4],[]))),a,b,c)for a,b,c in product(*best))
 print('Strict'if strict else 'Barrier',meta,ans[:2])
 assert ans[:2]==((3,13)if strict else (1,12))
 return dict(counts=meta,policies=[dict(paths=k[4],reads=k[5])for k in ans[2:]])
soft=choose(False);hard=choose(True)
actions=[]
for h,d in enumerate(soft['policies']):
 assert d['reads']==[10,140]
 f={}
 for path in d['paths']:
  for x,z in zip(path,path[1:]+[path[-1]]):
   assert f.setdefault((view(x),extra(x)),x^z)==x^z
 # Choose hold for unseen views. No guarantee outside the reached support.
 acts=[f.get((view(x),extra(x)),0)for x in V];actions.append(acts)
 for c in D['cases']:
  if c['h']!=h:continue
  x=c['x'];r=[x]
  for _ in range(5):
   v=acts[V.index(x)]
   if not v:break
   assert (j:=v.bit_length()-1) in A and T(j,x)==x^v
   x^=v;r.append(x)
  assert r in d['paths']and x==c['y']and not acts[V.index(x)]and len(r)==c['steps']+1
assert sum(extra(x)for x in V)==1
Path('corner.json').write_text(json.dumps(dict(grades=V,chain=chain,triples=list(map(phi,V)),ranks=rank,soft=soft,strict=hard,actions=actions),separators=(',',':'))+'\n')
