from kit import *
from functools import lru_cache
def step(a,x,inv=False):
    u,r=a;v,s=x
    h=pair(u,v)
    assert q(u)
    return (v^u if h else v),s^(h&(eta(u,v)^r^int(inv)))
@lru_cache(None)
def signed_gate(bank,op):
    roots=live.chart_roots(bank)
    cases=list(itertools.product(range(2),repeat=2))
    actions=list(live.unfold(bank,live.gate(op,2,0,1)))
    hits=[];target=[(roots[y if op=='CNOT' else 0],0) for x,y in cases]
    for actor,t in actions:
        assert t==2
        row=[]
        for j,(x,y) in enumerate(cases):
            a=roots[-1-actor] if actor<0 else roots[cases[j][actor]]
            row.append(pair(a,target[j][0]))
            target[j]=step((a,0),target[j])
        hits.append(pack(row))
    assert [g for g,s in target]==[roots[x^y if op!='change' else x&y] for x,y in cases]
    bad=pack(s for g,s in target)
    ans={0:()}
    for j,h in enumerate(hits):
        for x,v in list(ans.items()):
            candidate=v+(j,)
            if x^h not in ans or len(candidate)<len(ans[x^h]):ans[x^h]=candidate
    fix=ans.get(bad)
    if fix is None:raise ValueError((bank,op,hits,bad))
    return [(actor,j in fix) for j,(actor,t) in enumerate(actions)]
if __name__=='__main__':
    for b in 'EU':
        for o in ('other','change','CNOT'):print(b,o,signed_gate(b,o))
