"""Recover the fixed gate addresses using the historical interpreter's actual tables."""
from itertools import product

from bank import actors, axes, span


def search(values, kits):
    alphabet = sorted(actors)
    table = dict(zip(alphabet, values['whole']['transitions'], strict=True))

    def h(c,v):
        return values[f'b{c}'][v & 255]

    def step(c,v,rev=False):
        g, t = c & 255, v & 255
        b = h(g,t)
        sign = (v >> 8) ^ values[f'd{g}'][t] ^ (b & ((c >> 8) ^ rev))
        return table[g][t] | (sign << 8)

    def meet(begin, end, edges, maxdepth):
        todo = [[begin], [end]]
        seen = [{begin:()}, {end:()}]
        for depth in range(maxdepth):
            r = depth % 2
            next_layer = []
            for v in todo[r]:
                for symbol, u in edges(v,r):
                    if u in seen[r]:
                        continue
                    before = seen[r][v]
                    seen[r][u] = (symbol,)+before if r else before+(symbol,)
                    if u in seen[1-r]:
                        return seen[0][u]+seen[1][u]
                    next_layer.append(u)
            todo[r] = next_layer
        return None

    codes = (1,7)
    initial = tuple(product(codes, repeat=2))
    goal = tuple((y,x^6) for x,y in initial)
    def swaps(state,rev):
        for i in (0,1):
            for c in [None]+alphabet:
                nxt = []
                for row in state:
                    u = list(row)
                    a = c or u[1-i]
                    u[i] = step(a,u[i],rev)
                    nxt.append(tuple(u))
                yield ('xy'[i], c or 'xy'[1-i]), tuple(nxt)
    assert meet(initial, goal, swaps, 4) is None
    print('two-role signed swap-and-toggle: no length through four, full stock')

    # Prepare Y. Retain both signed outputs and the difference in hit counts.
    menu = [c for c in alphabet if c in span(axes[:6])]
    queue = [(1,7,0)]
    paths = {queue[0]: ()}
    for u,v,d in queue:
        path = paths[u,v,d]
        if (not d and u < 256 and v < 256 and h(u,1)==h(u,7)
                and h(v,1)==h(v,7) and h(u,1)!=h(v,1)):
            # Reverse with the *same* positive letters, checking signed cleanup.
            r,s = u,v
            for c in reversed(path):
                r,s = step(c,r),step(c,s)
            if (r,s) == codes:
                break
        for c in menu:
            t = step(c,u), step(c,v), d+h(c,u)-h(c,v)
            if t not in paths:
                paths[t] = path+(c,)
                queue.append(t)
    else:
        raise AssertionError('no control conversion')

    # Seek a balanced, flag-only hit log on the target with these frozen actors.
    inputs = list(product(codes, repeat=3))
    start = tuple(z for x,y,z in inputs), 0
    end = tuple(z^(6 if x==y==7 else 0) for x,y,z in inputs), 0
    body_menu = [c for c in menu if h(c,1)==h(c,7)] + ['x','y']

    def body(state,rev):
        targets, diff = state
        for c in body_menu:
            addressed = [x if c=='x' else (v if y==7 else u) if c=='y' else c
                         for x,y,z in inputs]
            hits = [h(a,t) for a,t in zip(addressed,targets)]
            if any(hits[i]!=hits[i&2] for i in range(8)):
                continue
            new = tuple(step(a,t,rev) for a,t in zip(addressed,targets))
            yield c, (new,diff+(-1 if rev else 1)*(hits[0]-hits[2]))

    w = meet(start,end,body,7)
    assert w is not None
    complete = [('y',c) for c in path]+[('z',c) for c in w]+[('y',c) for c in reversed(path)]
    assert complete==kits['route']
    print('native control discovery', path, (u,v), 'shortest balanced body', w)
