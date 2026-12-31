"""Check optional menus against the unpaid least fixed point and compare two repair solvers."""
from itertools import combinations,product
from collections import Counter,deque
import json
from pathlib import Path

def powers(s):
    for i in range(1,1<<len(s)):
        yield tuple(v for k,v in enumerate(s) if i>>k&1)

def fixed(adj,paid):
    # Payment on arrival at any designated dart. No stopping.
    won=set()
    steps=0
    while len(won)<len(adj):
        steps+=1
        gain={x for x,q in enumerate(adj) if q and all(y in paid or y in won for y in q)}
        if gain==won:return None
        won=gain
    return steps

def orbits(p):
    seen=set()
    cs=[]
    for x in range(len(p)):
        if x in seen:continue
        w=[]
        while x not in seen:
            w.append(x);seen.add(x);x=p[x]
        assert x==w[0]
        cs.append(w)
    return cs

def graph(edges):
    D=sorted(e for a,b in edges for e in ((a,b),(b,a)))
    A=[tuple(j for j,(c,_) in enumerate(D) if c==b) for a,b in D]
    P=[p for p in product(*A) if len(set(p))==len(p)]
    return D,A,P

def triangular(p,t=0):
    q=[t]
    while p[q[-1]]!=t:q.append(p[q[-1]])
    assert len(q)==len(p)
    return {x:i for i,x in enumerate(q)}
def checkmenus():
    D,A,P=graph([(0,1),(1,2),(2,3),(1,3)])
    assert D[0]==(0,1)
    tally=Counter()
    for R in product(*(tuple(powers(q)) for q in A)):
        match=[p for p in P if all(y in R[x] for x,y in enumerate(p))]
        win=fixed(R,{0})
        assert bool(win)==bool(fixed(R,{0,D.index((1,0))}))
        tally[bool(match),bool(win)]+=1
        if match:
            assert not win or (len(match)==1 and win==len(D))
            p=match[0]
            ok=False
            if len(orbits(p))==1:
                r=triangular(p)
                ok=all(r[x]<=r[z] for x,q in enumerate(R) for z,y in enumerate(p) if y in q)
            assert ok==bool(win)
    assert tally[True,True]==sum(len(orbits(p))==1 for p in P)*2**5
    print('Triangle plus leaf |',sum(tally.values()),'menus | (matching, compulsory)',sorted(tally.items()))

def local(n):
    board=json.loads(Path('../topology/boards.json').read_text())[n-1]
    atlas={(a,v):b for v,a,b in board['local']}
    atlas[2,4],atlas[5,4]=atlas[5,4],atlas[2,4]
    D=sorted(atlas)
    p=tuple(D.index((v,atlas[a,v])) for a,v in D)
    r=triangular(p)
    A=[tuple(y for z,y in enumerate(p) if D[z][1]==D[x][1] and r[x]<=r[z]) for x in range(len(D))]
    assert fixed(A,{0})==len(D)
    costs=[]
    for v in range(1<<n):
        U=sorted([x for x,(_,w) in enumerate(D) if w==v],key=r.get)
        costs.append(len(U)*(len(U)-1)//2)
        for i,x in enumerate(U):
            assert len(A[x])==len(U)-i
            for z in U[:i]:
                adj=A[:];adj[x]=A[x]+(p[z],)
                assert fixed(adj,{0}) is None
    print('G',n,'| mandatory',len(D),'optional',sum(costs),'individually fatal',sum(costs))
    assert sum(map(len,A))==len(D)+sum(costs)
    return [[*D[x],D[p[x]][1],[D[y][1] for y in A[x]]] for x in sorted(r,key=r.get)]

def partitions(n):
    if n==0:
        yield []
        return
    for p in partitions(n-1):
        yield p+[[n-1]]
        for i in range(len(p)):
            yield p[:i]+[p[i]+[n-1]]+p[i+1:]
def prediction(D,p,fam):
    rings=orbits(p)
    touch=[{D[x][1] for x in c} for c in rings]
    def valid(group):
        paid=set().union(*(set(rings[i]) for i in group))
        if any(not paid.intersection(L) for L in fam):return False
        reached={group[0]}
        for _ in group:
            reached.update(i for i in group if any(touch[i]&touch[j] for j in tuple(reached)))
        return len(reached)==len(group)
    return len(rings)-max(len(g) for g in partitions(len(rings)) if all(valid(block) for block in g))

def bfs(D,p):
    swaps=[(i,j) for i,j in combinations(range(len(D)),2) if D[i][1]==D[j][1]]
    dist={p:0}
    q=deque([p])
    while q:
        x=q.popleft()
        for i,j in swaps:
            r=list(x);r[i],r[j]=r[j],r[i];r=tuple(r)
            if r not in dist:dist[r]=dist[x]+1;q.append(r)
    return dist
def repair():
    D,_,P=graph([(0,1),(1,2),(2,3),(1,3)])
    # All one- and two-demand families using undirected edge supports.
    E=sorted({tuple(sorted(e)) for e in D})
    sets=[{j for j,d in enumerate(D) if tuple(sorted(d)) in S} for S in powers(E)]
    fams=[(a,) for a in sets]+list(combinations(sets,2))
    good={t:[{*c} for c in orbits(t)] for t in P}
    stats=Counter()
    for p in P:
        dist=bfs(D,p)
        assert len(dist)==len(P)
        for fam in fams:
            measured=min(dist[t] for t in P if all(L & c for L in fam for c in good[t]))
            assert measured==prediction(D,p,fam)
            stats[measured]+=1
    print(len(P),'tables,',len(fams),'families | swap BFS',sorted(stats.items()))
    return D,P

if __name__=='__main__':
    checkmenus()
    repair()
    for n in range(3,7):local(n)
