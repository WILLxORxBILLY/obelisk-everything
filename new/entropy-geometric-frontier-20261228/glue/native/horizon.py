"""Reconstruct the earliest fixed panel from the prescribed four-slide trace."""
from pathlib import Path
import runpy
if not __debug__: raise RuntimeError("assertions required")
_,phases,h=runpy.run_path(str(Path(__file__).resolve().with_name("physical.py")))['rows']()
offsets=[0,1,2,3,4,5,9,10,11,12,13,14,19,35,36,37,38]
pairs=[(0,40),(39,511),(38,510),(37,509),(36,508),(35,507),(85,125),(2,42),(1,41),
       (28,500),(27,499),(26,498),(25,497),(24,496),(23,495),(185,383),(198,396)]
assert len(offsets)==len(pairs)==17
def code(i,slots):return tuple(h[(i+t)%512] for t in slots)
disjoint=set()
for i,j in pairs:
    diff=[t for t in range(39) if h[(i+t)%512]!=h[(j+t)%512]]
    assert diff and not disjoint.intersection(diff) and len(set(offsets).intersection(diff))==1
    disjoint.update(diff)
    if i==1:assert diff==[38]
    print("Phases",i,j,"differ at",diff)
sizes=[len({code(i,slots)for i in range(512)})for slots in [range(9),range(38),range(39),offsets]]
assert sizes==[195,508,512,512]
print("Signature counts for 9, 38, 39 consecutive and selected 17",sizes)
decoder={code(i,offsets):phases[i]for i in range(512)}
assert sorted(decoder.values())==list(range(512))
rank=runpy.run_path(str(Path(__file__).resolve().with_name("physical.py")))["span"]
cols=[sum(h[(i+t)%512]<<i for i in range(512))for t in offsets]
assert len(rank(cols+[(1<<512)-1]))==18
print("Joint rank with 294 name flags",294+len(cols),"products for full bank",4382-294-len(cols))
print("Earliest last delay 38. Minimum fixed reads by then 17. PASS")
