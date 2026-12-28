"""Enumerate all labelled nonsingular alternating basis tables through d=6."""
from itertools import combinations
from collections import Counter

def components(rows):
    left = set(1<<i for i in range(len(rows)))
    parts = []
    while left:
        todo = [left.pop()]
        part = set(todo)
        for x in todo:
            for y in tuple(left):
                if rows[x.bit_length()-1] & y:
                    left.remove(y)
                    part.add(y)
                    todo.append(y)
        parts.append(part)
    return parts

def closure(seed, B):
    out = set(seed)
    queue = list(seed)
    for x in queue:
        for y in tuple(out):
            if B(x,y) and x^y not in out:
                out.add(x^y)
                queue.append(x^y)
    return out

def run(d):
    parity = [bin(i).count('1')%2 for i in range(1<<d)]
    edges = list(combinations(range(d),2))
    hist = Counter()
    for code in range(1<<len(edges)):
        rows = [0]*d
        for k,(i,j) in enumerate(edges):
            if code>>k & 1:
                rows[i] |= 1<<j
                rows[j] |= 1<<i
        dual = [0]
        for r in rows:
            dual += [x^r for x in dual]
        if len(set(dual)) != 1<<d:
            continue
        def B(x,y):
            return parity[dual[x]&y]
        parts = components(rows)
        old = closure([1<<i for i in range(d)],B)
        assert len(old)<(1<<d)-1
        picks = []
        if len(parts)>1:
            picks = [(min(parts[0]),min(p)) for p in parts[1:]]
        else:
            for a,c in combinations(sorted(parts[0]),2):
                if not B(a,c) and any(B(a,b) and B(c,b) for b in parts[0]):
                    picks = [(a,c)]
                    break
            if not picks:
                assert all(B(a,b) for a,b in combinations(parts[0],2))
                picks = [(1,2^4)]
        for a,b in picks:
            assert a in old and b in old and not B(a,b) and a^b not in old
            for x in range(1<<d):
                y = x^a if B(x,a) else x
                z = y^b if B(y,b) else y
                assert B(x,z)==B(x,a^b)
        new = closure(old | {a^b for a,b in picks},B)
        assert len(new)==(1<<d)-1
        hist[len(parts),len(picks)] += 1
    print('dimension',d,'(components, extractions)',dict(sorted(hist.items())), 'total',sum(hist.values()))

if __name__ == '__main__':
    for d in (4,6):
        run(d)
