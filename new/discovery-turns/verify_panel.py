from bank import *
from roots import *
from discover import dump,native
from collections import Counter
from pathlib import Path
d=json.loads(Path('../discovery-37/routes.json').read_bytes())
rows=[r.split() for r in Path('orbit.log').read_text().splitlines() if r.startswith('min 0')]
cost,*p=map(int,rows[-1][2:])
assert len(set(p))==len(p)==38
assert sum(len(d[str(x)][1]) for x in p)==cost==55
assert all(len(d[str(x)][1])<=3 for x in p)
assert all(len(span(g&set(p)))==16 for g in L)
assert len({bytes(A[x][i] for x in p) for i in range(4320)})==4320
for t in turns:
    assert {frozenset(t[v] for v in g) for g in L}==set(L)
for x in p:
    start,route,s=d[str(x)]
    acc=0
    for a in route:
        acc^=B(a,start)&coc(a,start)
        start=T(a,start)
    assert (start,acc)==(x,s)
dump('panel.json',[[x,*d[str(x)]] for x in p])
txt='model TurnCost { case 4320 }\nread goal = '+str(list(range(4320)))+'\n'
for v in p:txt+=f'read s{v} = {list(A[v])}\n'
for drop in [None]+p:
    txt+=('prove' if drop is None else 'refute')+' covers(['+','.join('s'+str(x) for x in p if x!=drop)+'],goal)\n'
native('TurnCost',txt)
print('By depth',sorted(Counter(len(d[str(x)][1]) for x in p).items()))
