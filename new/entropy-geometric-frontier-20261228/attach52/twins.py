"""Same complete anonymous transcript. Variable true updates at two cuts."""
from itertools import product,permutations
from collections import defaultdict,Counter
from pathlib import Path
import json
assert __debug__
D=json.load(open('seal.json'));A=D['fixed'];W=D['fixedValues']
S=[g['grade']for g in json.load(open('../contact51/monitor.json'))['states']]
def sig(i):return [(W[x]if type(x)==int else x)for x in A[i]]+[W[i]]
groups=defaultdict(list)
for i in range(36):groups[tuple(sig(i))].append(i)
def delta(i):return int(i%12==0)-int(i%12==3)
pairs=[v for v in groups.values() if len({delta(i)for i in v})>1]
assert pairs==[[3,17],[5,27],[15,29]]
def run(order):
 live=set();obs=[];m=[];b=0
 for i in order:
  uses={k for k in A[i]if type(k)==int}
  assert uses<=live
  live-=uses
  live.add(i)
  # Six separate working pools, i//6. No publicly announced pool or root flag.
  assert len({(k//6,W[k])for k in live})==len(live)
  obs.append([sig(i),sorted(W[k] for k in live)])
  assert not (i%12==0 and b==2)
  b+=delta(i)
  assert -3<=b<=2
  m.append(S[b%6])
 assert sorted(order)==list(range(36))and b==0
 return dict(order=order,grades=m,steps=[delta(i)for i in order]),obs
rows=[]
for p,q in product(permutations([15,29]),permutations([3,17])):
 order=[25,26,27,28,24,12,13,14,0,1,2,*p,16,*q,4,5]+[k for k in range(36)if k%12>=6]
 v,z=run(order)
 if rows:assert obs==z
 else:obs=z
 rows.append(v)
diff=[j+1 for j in range(36)if len({r['grades'][j]for r in rows})>1]
assert diff==[12,15] and len({tuple(y['steps'])for y in rows})==4
print('Stationary. Mixed signatures',pairs,'same 36 records, distinct histories',len(rows),'differing cuts',diff)
# Shortest relevant co-enabled pair, measured in prerequisites
def anc(i):
 return {k for k in A[i]if type(k)==int}.union(*(anc(k)for k in A[i]if type(k)==int))
assert all(len(anc(x)|anc(y))==7 for x,y in pairs)
print('Predecessors',sorted(anc(3)|anc(17)))
# At the first nominal cut a two-gate torn reading can look exactly like one valid X.
nom=json.load(open('../contact51/wires.json'))['gates']
assert nom[0]['args']==['C','a'] and nom[6]['args']==['B','C']
one=[(0,0),(0,1),(0,2)];two=[(6,1),(0,1),(0,2)]
def show(t):return [nom[g]['args'][j]if j<2 else nom[g]['value']for g,j in t]
assert show(one)==show(two)
print('Nominal mixed prefix',one,two,'same three readings')
Path('twins.json').write_text(json.dumps(dict(rows=rows,obs=obs,diff=diff,pairs=pairs,one=one,two=two),separators=(',',':'))+'\n')
