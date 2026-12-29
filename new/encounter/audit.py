"""Run python -B audit.py | diff - evidence/audit.json. No libraries required.
Profile masks of generating ports are quotiented by their comparison rows.
S is a span of rows, P a reusable menu of actor masks. No schedule is fixed.
"""
from collections import Counter, deque
from itertools import combinations
from random import Random
import json

def span(vectors):
    S={0}
    for v in vectors:
        if v not in S:S.update([u^v for u in S])
    return frozenset(S)

def dim(S):
    assert len(S)&(len(S)-1)==0
    return len(S).bit_length()-1

def spaces(V):
    family={frozenset([0])}
    for v in sorted(V):
        for S in tuple(family):
            if v not in S:family.add(S.union(u^v for u in S))
    return sorted(family,key=lambda S:(len(S),sorted(S)))

def direct(B,r,S,P,x):
    # Target-state BFS. Every edge inside S is actually executed.
    adj={}
    todo=deque([x])
    dist={x:0}
    d=None
    while todo:
        y=todo.popleft()
        adj[y]=[]
        for a in P:
            if not B[y][a]:continue
            if r[a] not in S:
                if d is None:d=dist[y]+1
                continue
            z=y^a
            adj[y].append(z)
            if z not in dist:
                dist[z]=dist[y]+1
                todo.append(z)
    # Topological elimination tests for an arbitrary-length inside path.
    indeg=Counter(z for y in adj for z in adj[y])
    todo=deque(y for y in adj if not indeg[y])
    left=len(adj)
    while todo:
        y=todo.popleft()
        left-=1
        for z in adj[y]:
            indeg[z]-=1
            if not indeg[z]:todo.append(z)
    return d,left>0

def graph(B,r,S,P,x):
    # Static graph of actors. No target update.
    todo=deque([(x,())])
    seen=set()
    while todo:
        y,p=todo.popleft()
        for a in P:
            if a in seen or not B[y][a]:continue
            seen.add(a)
            if r[a] not in S:return p+(a,)
            todo.append((a,p+(a,)))
    return None

def audit(n,edges,counts,G,rng=None,example=None):
    D=[0]*n
    for i,j in edges:
        D[i]|=1<<j
        D[j]|=1<<i
    X=range(1<<n)
    r=[0]
    for row in D:r += [v^row for v in r]
    B=[[(v&x).bit_count()&1 for x in X] for v in r]
    V=frozenset(r)
    rep={v:a for a,v in enumerate(r)}
    m=dim(V)
    assert m%2==0
    counts['tables']+=1
    if example:
        k,keep=example
        assert m==n
        menus=[tuple(1<<i for i in range(1,k+1))]
        pool=[span(r[1<<i] for i in range(int(not keep),k))]
    elif rng:
        pool=[span(rng.choices(sorted(V),k=rng.randrange(n+1)))]
        menus=[tuple(sorted(rng.sample(list(X),k=rng.randrange(13))))]
    else:
        pool=spaces(V)
        menus=subsets(list(X)[1:] if n<=3 else [1<<i for i in range(n)])
    for S in pool:
        s=dim(S)
        # Fixed active target, variable partner over the entire quotient.
        if s<m:
            for v,x in rep.items():
                if not v:continue
                touches=any(B[x][rep[t]] for t in S)
                O={t for t in V-S if B[x][rep[t]]}
                assert len(O)==len(V)//2-(len(S)//2 if touches else 0)>0
                assert span(S|O)==V
                occupancy=Counter(min(u^w for u in S) for w in O)
                assert set(occupancy.values())=={len(S)//2 if touches else len(S)}
                if touches and s==m-1:
                    t,=[u for u in V if u and all(not B[rep[u]][rep[w]] for w in S)]
                    assert span(O)=={u for u in V if not B[rep[v^t]][rep[u]]}
                    G['exceptional_hyperplane']+=1
                else:
                    assert span(O)==V
                    G['outside_hits_span_V']+=1
                G['proper_space_active_target']+=1
        # Fixed named offers, variable unknown target compatible with S.
        fibres={}
        for x in rep.values():
            sig=tuple(B[rep[t]][x] for t in sorted(S))
            fibres.setdefault(sig,[]).append(x)
        for P in menus:
            counts['menus_with_space']+=1
            counts['rank_'+str(m)+'_menus']+=1
            counts['dependent_menus']+=int(dim(span(r[a] for a in P))<len(P))
            outside=[a for a in P if r[a] not in S]
            E=span(r[a] for a in outside)
            for sig,F in fibres.items():
                counts['record_fibres']+=1
                for a in outside:
                    assert {B[a][y] for y in F}=={0,1}
                    counts['free_individual_offers']+=1
                hits=[any(B[a][y] for a in outside) for y in F]
                guaranteed=any(B[rep[t]][F[0]] for t in E&S)
                assert all(hits)==guaranteed
                if guaranteed:
                    assert len(outside)>=2
                    counts['some_offer_forced_no_single_one_forced']+=1
                if not any(sig) and s<m:
                    active=[h for y,h in zip(F,hits) if r[y]]
                    assert active and all(active)==(span(S|E)==V)
                    counts['zero_record_active_only_checks']+=1
            for x in X:
                if example and x!=1:continue
                counts['target_instances']+=1
                d,cycle=direct(B,r,S,P,x)
                path=graph(B,r,S,P,x)
                assert d==(len(path) if path else None)
                pos=[a for a in P if B[a][x]]
                forced=bool(pos) and all(r[a] not in S for a in pos)
                assert cycle==any(r[a] in S for a in pos)
                assert forced==(d is not None and not cycle)
                assert (d==1)==any(B[x][a] for a in outside)
                counts['inactive']+=int(r[x]==0)
                counts['no_positive_call']+=int(not pos)
                counts['forced_if_positive']+=int(forced)
                counts['arbitrary_inside_length']+=int(cycle)
                counts['reachable_but_avoidable']+=int(cycle and d is not None)
                if path:
                    y=x
                    prior=[]
                    for i,a in enumerate(path):
                        assert B[y][a] and ((r[a] in S)==(i+1<d))
                        assert all(not B[z][a] for z in prior)
                        prior.append(x if i==0 else path[i-1])
                        y^=a
                    assert dim(span(r[t] for t in prior))==d
                    assert d<=s+int(r[x] not in S)
                    counts['minimum_'+str(d)]+=1
                else:
                    counts['impossible']+=1
                if example:
                    assert d==s+int(not keep)==k
                    return dict(rank=m,dim_S=s,target=x,target_inside=keep,
                                menu=P,shortest=path,minimum=d,inside_cycle=cycle)

def subsets(A):
    return [p for k in range(len(A)+1) for p in combinations(A,k)]

def main():
    if not __debug__:raise ValueError("Assertions must be enabled")
    small,four,sampled,G=[Counter() for _ in range(4)]
    for n in range(1,5):
        for edges in subsets(list(combinations(range(n),2))):
            audit(n,edges,small if n<=3 else four,G)
    seed=93811
    rng=Random(seed)
    for _ in range(500):
        n=rng.randint(4,7)
        edges=[e for e in combinations(range(n),2) if rng.random()<.4]
        audit(n,edges,sampled,G,rng)
    sharp=[]
    for k in range(1,8):
        n=k+1+((k+1)%2)
        for keep in [False,True]:
            sharp.append(audit(n,[(i,i+1) for i in range(n-1)],Counter(),Counter(),example=(k,keep)))
    totals=small+four+sampled
    assert totals['target_instances']==totals['impossible']+totals['forced_if_positive']+totals['reachable_but_avoidable']
    print(json.dumps(dict(status='PASS',encoding='port i is mask 2^i, XOR denotes profile sum',
        exhaustive_small='n=1..3, all symmetric self-silent tables, all row subspaces, all subsets of nonzero actor masks, every target mask',
        exhaustive_four='n=4, all symmetric self-silent tables, all row subspaces, all subsets of the four port actors, every target mask',
        samples='500 systems with n=4..7, mixed actor masks and arbitrary generated spans, every target mask',
        seed=seed,small=small,four=four,sampled=sampled,totals=totals,geometry=G,
        extra_sharp_examples='path tables of even size with B(i,j)=1 iff |i-j|=1, not counted in totals',
        sharp=sharp),indent=2))

if __name__=='__main__':
    main()
