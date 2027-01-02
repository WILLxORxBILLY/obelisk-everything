"""Stream the fixed geometry and every exceptional orientation to rank.cpp."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from space import *
S0=json.load(open('../19/schedule.json'))[0]
assert len(F)==11950 and len(E)==2520
assert len(S0['tree'])==len(tree([E[i]for i in S0['tree']])[0])==134
assert len(S0['seeds'])==62
assert len(set(S0['seeds']+S0['tree']))==196
assert rank([1<<i for i in S0['tree']]+[sum(1<<i for i,s in f)for f in F])==2451
assert rank([sum(1<<i for i,e in enumerate(E)if t in e)for t in range(256)]+
            [sum(1<<i for i in range(len(E))if actor(i)==x)for x in act]+[1<<i for i in dead])==203
print(*[act.index(actor(i))if actor(i)in act else 62 for i in range(len(E))])
for f in F:print(*[(i+1)*s for i,s in f])
done=set(S0['tree']+S0['seeds'])
for h,i in sorted((k,i)for i,k in enumerate(S0['depth'])if k>0):
 j=S0['recipe'][i]
 assert {l for l,s0 in F[j]}-done=={i}
 print(j,i);done.add(i)
assert done==set(range(len(E)))-dead
print(*S0['seeds'])
cases=[];seen=set()
for path in ['left.log','right.log']:
 for line in open(path):
    kind,ns,record=line.split(maxsplit=2)
    if kind=='closed':cases.append(int(ns))
    if kind!='test':continue
    m=dict(zip(U,map(int,record.strip()),strict=True))
    z=sum((m[x]>>1)<<i for i,x in enumerate(act))
    assert all(m[x]==0 for x in star)
    assert z not in seen
    seen.add(z)
    print(z)
assert cases==list(range(21)) and len(seen)==4009
