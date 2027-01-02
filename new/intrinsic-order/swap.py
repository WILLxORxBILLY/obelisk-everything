"""Acquire the movement relation from the original .obl evaluator. Search for shortest pair reversals."""
from source import contacts,vec,data,run,checks
from functools import reduce
from itertools import combinations
from collections import Counter
import json
E=[1<<i for i in range(8)]
X=range(1,256)
def save(name,v):(data/(name+'.json')).write_text(json.dumps(v,indent=1)+'\n')
def term(x):
 return reduce(lambda a,b:f'other({a},{b})',[f'p{i}'for i in range(8)if x>>i&1]) if x else 'other(p0,p0)'
def head(g):
 return ['model Inner { port '+vec('p'+str(i) for i in range(8))+' compare = '+vec(g)+' }',
  'case basis = '+vec('p'+str(i) for i in range(8)),'read zero = '+vec([0]*8),'read nil = [0]']+[f'a{i} = {term(i)}'for i in range(256)]
def eq(a,b):return f'force(zero,0,other(compare({a},basis),compare({b},basis)),0)'
def acquire():
 g=contacts();h=head(g)
 qs=[eq(f'turn(a{a},p{i})',f'p{i}')for a in range(256)for i in range(8)]
 js=run('AskTurns',h+['prove '+q for q in qs],2)
 b=[int(not j['satisfied']) for j in js];assert len(b)==2048
 checks('Move',h,list(zip([not x for x in b],qs)))
 r=[sum(b[x*8+i]<<i for i in range(8)) for x in range(256)]
 assert [r[i]for i in E]==g and len(set(r))==256
 # Check each linear extension with all targets, once per actor.
 h+=['case bank = '+vec(f'a{x}' for x in X),'read z = '+vec([0]*255)]
 tests=[]
 for a in X:
  h+=[f'read v{a} = '+vec((r[a]&x).bit_count()%2 for x in X)]
  tests.append((True,f'force(z,0,other(compare(a{a},bank),v{a}),0)'))
 checks('AllRows',h,tests)
 return g,r
def closure(seed,B):
 seen=set(seed)
 while True:
  ext=seen|{x^y for x,y in combinations(seen,2) if B(x,y)}
  if seen==ext:return sorted(seen)
  seen=ext
def search(A,B):
 T=lambda a,x:x^a if B(a,x) else x
 pairset=set(combinations(A,2))
 found={}
 # Enumerate involutions consisting of one turn or a pair of commuting turns.
 for k in (1,2):
  for w in combinations(A,k):
   if k==2 and B(*w):continue
   for x in A:
    y=T(w[0],x)
    if k==2:y=T(w[1],y)
    if y>x and (x,y)not in found:found[x,y]=w
 assert set(found)==pairset
 for (x,y),w in found.items():
  assert len(w)==2-B(x,y)
  # Extract an actual intermediate witness via the first turn.
  z=T(w[0],x)
  if len(w)==2:assert B(z,y) and B(z,x) and w==(x^z,y^z)
  assert reduce(lambda t,a:T(a,t),w,y)==x
 return found
def certify(g,A,words,name):
 # Direct replay for every pair at the first act and one cold and one hot pair at every other act.
 examples={}
 for (x,y),w in words.items():
  if x==A[0] or (x,len(w)) not in examples:examples[x,y if x==A[0] else len(w)]=(x,y,w)
 h=head(g);ts=[]
 for x,y,w in examples.values():
  actors=[f'produce(a{x},a{y})']
  if len(w)==2:
   z=x^w[0]
   actors=[f'produce(a{x},a{z})',f'produce(a{y},a{z})']
  for a,b in [(x,y),(y,x)]:
   app=lambda seq:reduce(lambda s,u:f'turn({u},{s})',seq,f'a{a}')
   ts.append((True,eq(app(actors),f'a{b}')))
   if len(w)==2:
    ts.extend([(True,eq(app(actors[::-1]),f'a{b}')),(False,eq(app(actors[:1]),f'a{b}'))])
 checks('ReversePairs'+name,h,ts)
 return len(examples)
def main():
 g,r=acquire();B=lambda x,y:(r[x]&y).bit_count()%2
 assert all(B(a,b)==B(b,a)for a in X for b in X)
 results={}
 for name,A in [('Ports',closure(E,B)),('Full',list(X))]:
  words=search(A,B)
  n=certify(g,A,words,name)
  results[name]=dict(size=len(A),counts=dict(Counter(map(len,words.values()))),replay=n,
   acts=A,samples=[[x,y,list(w)]for (x,y),w in words.items()if x==1])
  print(name,len(A),results[name]['counts'],'direct pairs',n)
  assert all((x^y in A) for x,y in combinations(A,2) if B(x,y))
 assert len(results['Ports']['acts'])==120
 save('swaps',dict(rows=r,**results))
if __name__=='__main__':main()
