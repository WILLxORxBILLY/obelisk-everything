"""Independent finite replay. Verify recovery, then test if the code is pure."""
import sys,json
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'access'))
from audit_access import trace,a,trial,p,qs,name
from verify import test as pairing
logs={z:trace(*z,'order') for z in a}
target=[i^j for i,j in a]
def recoverable(rows):return all(m==n or x!=y for x,m in zip(rows,target) for y,n in zip(rows,target))
def pure(rows):return recoverable(rows) and len(set(rows))==2
def right(t):return [logs[z][t][1] for z in a]
def actions(t):return [logs[z][t][3] for z in a]
records={}
for t in range(20):
    states=right(t)
    axes=actions(t)
    local=[(logs[z][t][1],logs[z][t][5]) for z in a]
    records[t]=[recoverable(local),recoverable(states),recoverable(axes),pure(axes)]
    assert not pure(states)
    print(t,' '.join(name(x) for x in states),''.join(axes),*map(int,records[t]))
assert [next(t for t in records if records[t][i]) for i in range(4)]==[8,15,16,18]
assert [pairing(x,1) for x in right(15)]==target
assert [pairing(x,32) for x in right(16)]==target
assert [int(x!='A') for x in actions(16)]==target
assert [int(x=='A') for x in actions(18)]==target
assert [x&1 for x in right(19)]==target
assert [pairing(qs[t],4) for t in actions(18)]==target
assert all(pairing(qs[t],z)==(pairing(4,z)^(m&pairing(1^4,z)))
           for t,m in zip(actions(18),target) for z in range(64))
print('All 64 probes agree with the open comparison profile of the selected axis at 18.')
data={}
for label,rows in [('state14',right(14)),('state15',right(15)),('action15',list(map(qs.get,actions(15)))),('action16',list(map(qs.get,actions(16)))),('action18',list(map(qs.get,actions(18))))]:
    data[label]=trial(label,[(format(x,'06b'),m) for x,m in zip(rows,target)],'recovers' if recoverable(rows) else 'collision')
(here/'recovery.json').write_text(json.dumps(data,indent=2)+'\n')
