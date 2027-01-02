"""Reconstruct the unsigned game from eight permutation tables and reader shape."""
from collections import Counter,deque
from itertools import permutations
def recover(maps):
    n=len(maps)
    V=range(1<<n)
    code=[sum((a[x]!=x)<<i for i,a in enumerate(maps)) for x in V]
    assert sorted(code)==list(V)
    rows=[]
    for a in maps:
        diff={code[x]^code[y] for x,y in enumerate(a) if x!=y}
        assert len(diff)==1
        rows.append(diff.pop())
    signs=[0];columns=[0]
    for i,r in enumerate(rows):
        signs.extend([s^1^((r&x).bit_count()%2) for x,s in enumerate(signs)])
        columns.extend([x^r for x in columns])
    assert sorted(columns)==list(V)
    inverse=[None]*len(V)
    for x,c in enumerate(columns):inverse[c]=x
    return code,rows,[inverse[c] for c in code],signs

def geometry(rows,q):
    vectors=[x for x in range(1,len(q)) if not q[x]]
    # Keep only strictly increasing canonical extension generators.
    def extend(H,possible):
        if len(H)==16:
            yield tuple(sorted(H-{0}));return
        for j,x in enumerate(possible):
            if x in H or any(q[x^y] for y in H):continue
            if min(x^y for y in H)<x:continue
            # x must be the next least grade outside H.
            yield from extend(H|{x^y for y in H},[y for y in possible[j+1:] if not q[x^y]])
    supports=sorted(set(extend({0},vectors)))
    def five(A,P):
        if len(A)==5:
            if A[0]^A[1]^A[2]^A[3]^A[4]:return
            other=[x for x in vectors if all(not q[x^y] for y in A)]
            assert len(other)==5 and all(q[x^y] for x in other for y in other if y!=x)
            yield tuple(sorted(A+other));return
        for j,x in enumerate(P):
            yield from five(A+[x],[y for y in P[j+1:] if q[x^y]])
    frames=Counter(five([],vectors))
    assert set(frames.values())=={2}
    return supports,set(frames)

def census(rows,frames,start,live):
    def transform(f,i):return tuple(sorted(x^(((rows[i]&x).bit_count()%2)<<i) for x in f))
    order=[start];found={start}
    for f in order:
        for i in range(8):
            g=transform(f,i)
            if g not in found:found.add(g);order.append(g)
    assert frames==found
    warm={order[i] for i in live}
    def apply(x,p):return sum(1<<j for i,j in enumerate(p) if x>>i&1)
    group=[p for p in permutations(range(8)) if all(apply(r,p)==rows[p[i]] for i,r in enumerate(rows))]
    tables=[[apply(x,p) for x in range(256)] for p in group]
    def orbit(f):return {tuple(sorted(a[x] for x in f)) for a in tables}
    cnt=Counter();winning=Counter()
    while found:
        f=min(found);o=orbit(f)
        assert o<=found and (not o&warm or o<=warm)
        cnt[len(o)]+=1
        if f in warm:winning[len(o)]+=1
        if len(o)==24 and (f in warm or start in o):
            p,= [p for p,a in zip(group,tables) if tuple(sorted(a[x] for x in f))==f and list(p)!=list(range(8))]
            print("warm" if f in warm else "cold","stabilizer",f,p,[i for i,x in enumerate(p) if i==x],[x for x in f if apply(x,p)==x])
        found-=o
    print('symmetries',len(group),'all',sorted(cnt.items()),'warm',sorted(winning.items()),'cold orbit',len(orbit(start)))
