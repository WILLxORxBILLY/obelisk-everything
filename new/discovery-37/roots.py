"""Regenerate from the ten case masks. The reference bank is used only for comparison."""
import json,sys,re,subprocess,os
from pathlib import Path
from collections import deque,Counter
pin='1f86809486d83a35fc0c2828353fcb285ba6edd9:new/joint-acquisition-frontier/core-concordance-v1/'
cases=json.loads(subprocess.check_output(['git','show',pin+'receipt.json']))['case_witness']
E=[1<<i for i in range(8)]
V=range(256)
M=[sum(((v&r).bit_count()%2)<<i for i,r in enumerate(cases)) for v in V]
assert all(m.bit_count()%2==0 for m in M)
q=[m.bit_count()//2%2 for m in M]
def B(u,v):return (M[u]&M[v]).bit_count()%2
def coc(u,v):return sum((M[v]&((1<<i)-1)).bit_count() for i in range(10) if M[u]>>i&1)%2
def T(a,v):return v^(a if B(a,v) else 0)
axes=[v for v in V if v and not q[v]]
assert len(axes)==135 and all(q[a] for a in E)
turns=[bytes(T(a,v) for v in V) for a in E]
def rebuild():
    # Grow an arbitrary commuting seed by closure under other.
    seed={0:0}
    for a in axes:
        if a not in seed and all(not B(a,v) for v in seed):
            seed.update({a^v:coc(a,v)^s for v,s in seed.items()})
    assert len(seed)==16
    first=tuple(sorted(seed.items()))
    states={first};todo=deque([first])
    move=[[(T(a,v),B(a,v)&coc(a,v)) for v in V] for a in E]
    while todo:
        h=todo.popleft()
        for row in move:
            u=tuple(sorted((row[v][0],s^row[v][1]) for v,s in h))
            if u not in states:states.add(u);todo.append(u)
    bank=[dict(s) for s in sorted(states)]
    assert len(bank)==4320
    src=Path(sys.argv[1]).read_text()
    ref={int(x):bytes(json.loads(y)) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',src)}
    assert ref=={x:bytes(1 if x not in r else 2-2*r[x] for r in bank) for x in axes}
    # Recover the two minimal dual constraints and their local readers.
    dual=[m for m in range(1,1024) if all((m&M[a]).bit_count()%2==0 for a in E)]
    local=[v for v in axes if any(M[v]&~m==0 for m in dual if m.bit_count()==5)]
    paths={v:[v,[],0] for v in local}
    todo=deque(local)
    while todo:
        v=todo.popleft()
        for a in E:
            u=T(a,v)
            if u not in paths:
                start,route,s=paths[v]
                paths[u]=[start,route+[a],s^(B(a,v)&coc(a,v))]
                todo.append(u)
    assert set(paths)==set(axes)
    print('cases',cases,'dual',dual,'first support',sorted(seed))
    print('states',len(bank),'equal coefficients',len(axes)*len(bank),'depths',sorted(Counter(len(v[1]) for v in paths.values()).items()))
    Path(os.environ['OUT'],'routes.json').write_text(json.dumps(paths,sort_keys=True)+'\n')
if __name__=='__main__':rebuild()
