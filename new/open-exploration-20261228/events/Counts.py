"""Count parity carried around loops, computed directly from labeled transitions."""
from collections import Counter
from itertools import combinations, permutations


def rank_add(basis,v):
    while v:
        k = v.bit_length()-1
        if k not in basis:
            basis[k] = v
            return
        v ^= basis[k]


def check(n,kind):
    slots = range(n)
    edges = list(combinations(slots,2))
    labels = list(permutations(slots,2))
    def graph(mask):
        v = [0]*n
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:
                v[i] |= 1<<j
                v[j] |= 1<<i
        return tuple(v)
    def components(G):
        unseen = set(slots)
        while unseen:
            Q = [unseen.pop()]
            for i in Q:
                for j in tuple(unseen):
                    if G[i]>>j&1:
                        unseen.remove(j)
                        Q.append(j)
            yield set(Q)
    def moves(g):
        for k,(i,j) in enumerate(labels):
            if not (g[i]>>j&1): continue
            row = g[i]^(1<<j)
            if not row and kind=='visible': continue
            t = list(g)
            t[j] ^= row
            for a in slots:
                if row>>a&1:
                    t[a] ^= 1<<j
            yield k,tuple(t)
    todo = {graph(m) for m in range(1<<len(edges))}
    out = Counter()
    while todo:
        G = todo.pop()
        # For full profiles start with actual comparison rows as binary vectors.
        def slot_moves(v):
            for k,(i,j) in enumerate(labels):
                if not pair[v[i],v[j]]: continue
                t = list(v)
                t[j] ^= v[i]
                yield k,tuple(t)
        if kind=='slots':
            # Pairing on rows, including nontrivial radical in the slot list.
            rep = {}
            for s in range(1<<n):
                y = 0
                for i in slots:
                    if s>>i&1: y ^= G[i]
                rep[y] = s
            pair = {(a,b):(a&rep[b]).bit_count()%2 for a in rep for b in rep}
        step = slot_moves if kind=='slots' else moves
        Q = [G]
        parity = {G:0}
        basis,seen = {},set()
        for g in Q:
            for k,h in step(g):
                seen.add(k)
                p = parity[g]^(1<<k)
                if h not in parity:
                    Q.append(h)
                    parity[h] = p
                    if kind!='slots': todo.discard(h)
                rank_add(basis,p^parity[h])
        expected, masks = set(),[]
        for C in components(G):
            if kind=='visible' and len(C)<3: continue
            ids = {k for k,(i,j) in enumerate(labels) if i in C and j in C}
            expected.update(ids)
            if kind=='visible' and len(C)==3:
                masks.extend(sum(1<<k for k in ids if labels[k][0]==i) for i in C)
            if kind=='slots' and len(C)==2:
                masks.append(sum(1<<k for k in ids))
        assert seen==expected
        assert all((u & b).bit_count()%2==0 for u in masks for b in basis.values())
        assert len(seen)-len(basis)==len(masks)
        out['starts'] += 1 if kind=='slots' else len(Q)
        out['visited'] += len(Q)
        out['families'] += 1
    return tuple(out[k] for k in ('starts','visited','families'))


if __name__=='__main__':
    for k,top in [('all',5),('visible',5),('slots',4)]:
        print(k, 'n=2..%d (starts,visited,families)'%top,[check(n,k) for n in range(2,top+1)])
