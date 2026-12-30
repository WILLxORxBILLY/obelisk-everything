"""Compare two constructions. Directly close binary trees with exact sets
and parities of leaves. Independently build projected walks and their cycles."""
from itertools import combinations
from collections import Counter, defaultdict
from pathlib import Path
import json
def bits(n):
    while n:
        b=n&-n
        yield b
        n-=b
def table(n,edges):
    m=[0]*n
    for i,j in edges:
        m[i]|=1<<j
        m[j]|=1<<i
    rows=[0]
    for r in m: rows.extend([x^r for x in rows])
    return rows
def direct(n,r):
    # Exact closure. A word is (set of leaf labels, parity mask).
    q=[(b,b) for b in bits((1<<n)-1)]
    seen=set(q)
    for k,(s,x) in enumerate(q):
        for t,y in q[:k]:
            if (r[x]&y).bit_count()%2:
                a=(s|t,x^y)
                if a not in seen:
                    seen.add(a)
                    q.append(a)
    return seen
def projected(S,r):
    b=S&-S
    seen={r[b]:b}
    queue=[r[b]]
    H={0}
    for z in queue:
        for i in bits(z&S):
            w=z^r[i]
            mask=seen[z]^i
            if w not in seen:
                queue.append(w)
                seen[w]=mask
            else:
                delta=mask^seen[w]
                if delta not in H:
                    H|={h^delta for h in H}
    return seen,H
def connected(S,r):
    q=[S&-S]
    rest=S^q[0]
    for b in q:
        q.extend(bits(r[b]&rest))
        rest&=~r[b]
    return not rest
def prediction(n,r,stat):
    ans=set()
    for S in range(1,1<<n):
        if not connected(S,r):continue
        lifts,H=projected(S,r)
        stat['connected sets']+=1
        stat['fibre size '+str(len(H))]+=len(lifts)
        assert all(not r[h] for h in H)
        for z,x in lifts.items():
            assert r[x]==z
            for h in H: ans.add((S,x^h))
        # Direct parent or two levels suffice using the same restricted inputs.
        if S.bit_count()>1:
            V=set(lifts)
            for z in V:
                hit={z^r[i] for i in bits(z&S)}
                assert hit
                # A positive partner w gives z+w, and the two hit one another.
                nbr={w for w,y in lifts.items() if (z&y).bit_count()%2}
                assert all(z^w in V for w in nbr)
                assert V==nbr|set().union(*({w for w,y in lifts.items() if (u&y).bit_count()%2} for u in nbr))
    return ans
def example(name,n,edges):
    r=table(n,edges)
    D=direct(n,r)
    assert D==prediction(n,r,Counter())
    by=defaultdict(list)
    for S,w in sorted(D):by[r[w]].append([S,w])
    return dict(name=name,n=n,edges=edges,rows=[r[b] for b in bits((1<<n)-1)],cases=dict(by))
def audit():
    results={}
    for n in range(1,6):
        ct=Counter()
        edges=list(combinations(range(n),2))
        for m in range(1<<len(edges)):
            r=table(n,(e for j,e in enumerate(edges) if m>>j&1))
            X=direct(n,r)
            assert X==prediction(n,r,ct)
            # Nonzero outputs only. Is some leaf mandatory yet always even?
            by=defaultdict(list)
            for S,w in X:
                if r[w]:by[r[w]].append((S,w))
            for terms in by.values():
                mandatory=(1<<n)-1
                everOdd=0
                for S,w in terms:
                    mandatory&=S
                    everOdd|=w
                assert not mandatory&~everOdd
                ct['nonzero rows examined']+=1
            ct['tables']+=1
            ct['support and parity pairs']+=len(X)
        print(n,dict(ct),flush=True)
        results[n]=dict(ct)
    items=[example('Three spokes',3,[(0,1),(1,2),(0,2)]),
           example('Necessary twice',6,[(0,1),(0,2),(0,3),(1,4),(2,5)]),
           example('Seven in a path',7,[(i,i+1) for i in range(6)])]
    assert items[1]['cases'][49]==[[15,14],[31,14],[47,14],[63,14]]
    for i in range(1,8):
        path=example('Path',i,[(k,k+1) for k in range(i-1)])
        assert len(path['cases'])==(1 if i==1 else 3 if i==3 else i*(i+1)//2)
        if i==7:assert all(len({v for s,v in pairs})==1 for pairs in path['cases'].values())
    print('Examples: three spokes, six generators with even indispensable centre, paths through seven')
    Path('evidence/positive.json').write_text(json.dumps(dict(tables=results,examples=items),separators=(',',':'),sort_keys=True)+'\n')
if __name__=='__main__':audit()
