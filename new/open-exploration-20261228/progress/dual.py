"""Literal signed dynamics versus backward requirements, up to two wires."""
from itertools import product, combinations
from collections import deque
from Action import ask, B, beta

def key(s):
    return tuple(sorted(s.items()))

def sub(K,c):
    keep = {v for v in K if not B(v,c)}
    return frozenset(keep | {v^c for v in keep})

def scan(K,w):
    for c in w:
        K=sub(K,c)
    return K

def pull(t,c,r):
    kept = {(v,b) for v,b in t if not B(v,c)}
    return kept | {(v^c,b^r^beta(v,c)) for v,b in kept}

def backwards(w,rs):
    t = {(0,0)}
    for c,r in reversed(list(zip(w,rs,strict=True))):
        t = pull(t,c,r)
    return t

def states(n,menu):
    first = {v:0 for v in range(1<<n)}
    queue = deque([first])
    seen = {key(first):first}
    while queue:
        s = queue.popleft()
        for c,r in product(menu,range(2)):
            t = ask(s,c,r)
            if t and key(t) not in seen:
                seen[key(t)]=t
                queue.append(t)
    return list(seen.values())

def can(s,w,replies):
    for c,r in zip(w,replies,strict=True):
        s=ask(s,c,r)
        if not s:
            return False
    return True

def compare(n,h):
    menu = [x^(z<<5) for x,z in product(range(1<<n),repeat=2)
            if (x or z) and not (x&z).bit_count()%2]
    allstates = states(n,menu)
    assert len(allstates)=={1:4,2:24}[n]
    zero = frozenset({0})
    spaces = {zero}
    for _ in range(n):
        spaces |= {sub(K,c) for K in spaces for c in menu}
    tests = pairs = dimtests = 0
    for length in range(h+1):
        for w in product(menu,repeat=length):
            L = scan(zero,reversed(w))
            for K in spaces:
                part = {v for v in L if not any(B(v,k) for k in K)}
                assert len(scan(K,w))*len(K&L)==len(K)*len(part)
                dimtests+=1
            masks = [0]*len(allstates)
            for j,rs in enumerate(product(range(2),repeat=length)):
                t = backwards(w,rs)
                assert {v for v,b in t}==L
                for i,s in enumerate(allstates):
                    legal = can(s,w,rs)
                    assert legal == all(s.get(v,b)==b for v,b in t)
                    masks[i] |= int(legal)<<j
                    tests+=1
            for i,j in combinations(range(len(masks)),2):
                a,b = allstates[i],allstates[j]
                conflict = any(a[v]!=b[v] for v in L&a.keys()&b.keys())
                assert conflict==(masks[i]&masks[j]==0)
                pairs+=1
    print(n,"wires, lengths 0 through",h,"transcripts at sources",tests,
          "pairs",pairs,"dimension tests",dimtests)

if __name__=="__main__":
    compare(1,6)
    compare(2,4)
