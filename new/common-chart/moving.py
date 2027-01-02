"""Optimal moving-source negative controls. Count unobserved legal chart turns."""
from test import *
def evolve(t,a):
 return tuple(x^(beta[a]if par(x&a)else 0) for x in t)
def trace(start,moves):
    path=[start]
    for a in moves:
        assert wt(a)%4==2
        path.append(evolve(path[-1],a))
    assert all(sorted(t)!=list(S) and any(move(t,a)!=tuple(sorted(t)) for a in P)for t in path)
    # Existence of an alignment. Whole slot trajectories follow the same labelled slot.
    def match(i,p):
        if i==10:return p
        for j in range(10):
            if j in p:continue
            if any(t[j]==S[i]for t in path):
                r=match(i+1,p+[j])
                if r:return r
    perm=match(0,[]);assert perm
    path=[[t[k] for k in perm]for t in path]
    readAt=[next(i for i,t in enumerate(path)if t[k]==x)for k,x in enumerate(S)]
    assert [path[i][k]for k,i in enumerate(readAt)]==list(S)
    # Exact retreat and same-row lift. No claim of invisible transport against a running monitor.
    assert all(evolve(t,a)==tuple(u)for t,u,a in zip(path[1:],path,moves))
    return dict(rows=path,letters=moves,ask=readAt,
      weights=[[wt(a,t)for a in P]for t in path])
def run():
 C=charts()
 masks={t:sum(1<<i for i,x in enumerate(S)if x in t)for t in C[1:]}
 assert max(x.bit_count()for x in masks.values())==4
 e=trace(evolve(S,8),[128,8,128,8])
 h=trace((24,72,88,96,154,165,179,236,240,248),[42,128])
 for a in [e,h]:assert all(tuple(sorted(t))in masks for t in a['rows'])
 # One transition can see at most 4+4 distinct rows. For the restricted menu
 # test all length-three walks by their middle edge. Every cut has a legal neighbor.
 counts=hist(v.bit_count()for v in masks.values())
 near={t:[u for a in E if (u:=move(t,a)) in masks] for t in masks}
 assert all(near.values())
 h8=Counter()
 for t,v in near.items():
    cover=[masks[t]|masks[s]for s in v]
    for u in v:
        h8[max(((p|masks[u]|masks[z]).bit_count()for p in cover for z in near[u]),default=0)]+=1
 assert max(h8)<10
 print('Single cut, max distinct target rows',max(counts),'three E moves',max(h8))
 print('Exact once-per-slot constructions E',e['letters'],e['ask'],'all charged',h['letters'],h['ask'])
 dump('moving',dict(E=e,all=h,one=dict(counts),three=dict(h8)))
if __name__=='__main__':run()
