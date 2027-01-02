"""Independent full ternary recursion, no quotient by sign, span or neighbor model."""
import sys,json,re
from pathlib import Path
from collections import Counter
from functools import cache
pin='1f86809486d83a35fc0c2828353fcb285ba6edd9:new/joint-acquisition-frontier/core-concordance-v1/'
import subprocess
source=json.loads(subprocess.check_output(['git','show',pin+'receipt.json']))
src=Path(sys.argv[1]).read_text()
A={int(x):bytes(json.loads(y)) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',src)}
panels=[tuple(map(int,re.findall(r'ax(\d+)',s))) for s in src.splitlines() if 'covers([ax' in s]
root=tuple(sorted(panels[0]))
assert len(root)==10
cases=source['case_witness']
perm=[[v^(a if sum(bool(r&a)*((v&r).bit_count()%2) for r in cases)%2 else 0) for v in range(256)] for a in [2**k for k in range(8)]]
@cache
def moves(f):
    return [tuple(sorted(p[x] for x in f)) for p in perm]
cols={}
for x,col in A.items():
    cols[x]=[sum(1<<i for i,k in enumerate(col) if k==j) for j in range(3)]
@cache
def win(f,s,t):
    if not s&(s-1):return True
    for x in f:
        parts=[s&m for m in cols[x] if s&m]
        if len(parts)>1:
            return all(win(f,p,t) for p in sorted(parts,key=int.bit_count,reverse=True))
    return bool(t) and any(win(g,s,t-1) for g in moves(f))
for t in (5,6):
    result=win(root,(1<<4320)-1,t)
    print(t,result,win.cache_info())
    assert result==(t==6)
