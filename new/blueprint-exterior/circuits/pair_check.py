"""Independent complete effects and comparison of all 64 pairs."""
import json
from pathlib import Path
rows=json.loads((Path(__file__).resolve().parent.parent/'evidence/Pair.json').read_text())['payload']['result']
assert rows['all_satisfied'] and len(rows['judgments'])==28
v=rows['values']
def effect(k):
    x=3
    actions=[]
    for i in [2,1,0]:
        y=(x-1+(-1 if k>>i&1 else 1))%3+1
        actions.append(x^y)
        x=y
    def act(x):
        for a in actions:
            x=(x^a) if x and x!=a else 0
        return x
    return tuple(map(act,(1,2,3)))
same=set()
aligned=set()
losses=set()
for i in range(64):
    l,r=divmod(i,8)
    eq=effect(l)==effect(r)
    assert v['agree'][i]==eq and v['identical'][i]==(l==r)
    if eq:
        code=tuple(v[p+'Cut'][i] for p in 'stxy')
        same.add(code)
        if l==r:
            aligned.add(code[:3])
        else:
            losses.add((l,r))
        for k,p in [(l,'P'),(r,'Q')]:
            assert sum(v[p+'back'+name][i]<<b for b,name in enumerate('WVU'))==k
assert len(same)==14 and len(aligned)==8 and len(losses)==6
print('64 pairs, 14 equal-effect pairs restored, 8 diagonal, 6 extra ordered pairs require the second tag')
