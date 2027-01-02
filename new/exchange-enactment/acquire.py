"""Construct the possible actors, with no list of permitted histories."""
from source import data,contacts,vec,checks,run
from collections import Counter
from itertools import combinations,permutations,product
from functools import reduce
from pathlib import Path
import json
I=range(8)
E=[1<<i for i in I]
X=range(1,256)
def save(name,v):
 (data/(name+'.json')).write_text(json.dumps(v,indent=1)+'\n')
def term(x):
 return reduce(lambda a,b:f'other({a},{b})',[f'p{i}'for i in I if x>>i&1]) if x else 'other(p0,p0)'
def head(g):
 return ['model Actors { port '+vec(f'p{i}'for i in I)+' compare = '+vec(g)+' }',
         'case basis = '+vec(f'p{i}'for i in I),'read zero = '+vec([0]*8),'read nil = [0]']
def eq(u,v):return f'force(zero,0,other(compare({u},basis),compare({v},basis)),0)'
def cross(g,x,y):return sum((r&y).bit_count()for i,r in enumerate(g) if x>>i&1)%2
def fixed(g,S):return [x for x in X if not any(cross(g,x,s)for s in S)]
def names(g,pairs):
 return head(g)+[f'q{x} = {term(x)}' for x in sorted({x for pair in pairs for x in pair})]
def main():
 g=contacts()
 assert len({tuple(cross(g,x,y) for y in E)for x in range(256)})==256
 # Each new pair is evaluated once, without a charge or hot-actor list.
 known=set(E);seen=set();made={};layers=[];depth=0;cost=0
 while True:
  depth+=1
  pairs=sorted(set(combinations(sorted(known),2))-seen)
  if not pairs:break
  h=names(g,pairs)
  # True means the resulting grade is zero on all separating probes.
  questions=[f'prove force(zero,0,compare(produce(q{x},q{y}),basis),0)'for x,y in pairs]
  out=run(f'Ask{depth}',h+questions,2)
  assert len(out)==len(pairs)
  found=0
  for (x,y),r in zip(pairs,out):
   positive=not r['satisfied']
   assert positive==bool(cross(g,x,y))
   if positive:
    found+=1
    if x^y not in made:made[x^y]=[depth,x,y]
  cost+=len(pairs);seen.update(pairs)
  layers.append(dict(depth=depth,tested=len(pairs),positive=found,outputs=len(made),fixed=fixed(g,made)))
  if set(made)<=known:break
  known.update(made)
 assert cost==len(known)*(len(known)-1)//2 and set(made)==known
 print('Native production',layers)
 # Replay every chosen term as an actual expression made of positive products.
 h=head(g);tests=[];ns={x:f'p{i}'for i,x in enumerate(E)}
 for k,(z,(d,x,y)) in enumerate(made.items()):
  u,v=ns[x],ns[y]
  h.extend([f'a{z} = produce({u},{v})',f'case b{k} = [{v}]'])
  tests.extend([(True,f'force(nil,0,compare({u},b{k}),1)'),(True,eq(f'a{z}',term(z)))])
  ns.setdefault(z,f'a{z}')
 checks('Terms',h,tests)
 save('production',dict(rows=g,layers=layers,terms=made))
if __name__=='__main__':main()
