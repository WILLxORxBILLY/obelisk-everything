"""Test recovery for one and two observed entries on all ordered pairs.
This version fixes the starting representative to the least word of each triple."""
import json,os
from pathlib import Path
from itertools import combinations,permutations
from tower import B,J
if not __debug__:raise RuntimeError("assertions required")
os.chdir(Path(__file__).resolve().parent)
g=json.load(open('groups.json'))
T=[(x,J(x),J(J(x))) for band in g for x,_,_ in band]
data=[(i,j,tuple(B(x,y) for x in T[i] for y in T[j])) for i,j in permutations(range(85),2)]
def tag(i):return (i//3+i%3)%3
assert len(data)==7140 and len(set(t for _,_,t in data))==4
assert all(t==tuple((t[0],t[1],t[0]^t[1])[tag(k)] for k in range(9)) for _,_,t in data)
def check(indices):
    fiber={}
    for i,j,t in data:
        h=tuple(t[k] for k in indices)
        if h in fiber and any(fiber[h][2])!=any(t):
            return [fiber[h],(i,j,t)]
        if h not in fiber or not any(t):fiber[h]=(i,j,t)
    assert len(fiber)==4 and all(fiber[tuple(t[k] for k in indices)][2]==t for _,_,t in data)
    return []
bad={};ok=[]
for n in (1,2):
    for ids in combinations(range(9),n):
        hit=check(ids)
        assert bool(hit)==(len(set(map(tag,ids)))==1)
        if hit:bad[','.join(map(str,ids))]=hit
        else:ok.append(ids)
assert len(ok)==27 and len(bad)==18
Path('collisions.json').write_text(json.dumps(dict(good=ok,failed=bad),indent=1)+'\n')
print('PASS 7140 ordered pairs with fixed starting representatives and 4 tables')
print('PASS all 9 singles and 9 of 36 pairs have mixed zero/nonzero fibers')
print('PASS 27 other pairs recover the complete table on all realized records')
