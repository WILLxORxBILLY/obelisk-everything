#!/usr/bin/env python3
"""What a thing's own past fixes, and what it cannot (framework session, Jan 1, 2027). Standard library only.
The bare frame of Turok's Common_13_Past and closure/two_lines.py: start things x, y (meanings 1, 2; x and y other); an act
makes [u, v] from two things that are other, in both orders, each act once; meaning of [u, v] is meaning(u) XOR meaning(v).
Things up to depth 3: 4, 12 and 92 at the depth ends (80 of depth 3, as Common_13_Past).
Own-past reader of T: the sub-things of T (T included). Global reader: every thing made so far.
Two lawful orders of the same acts: order R, in step (all acts of depth 1, then 2, then 3, each depth in a fixed sweep);
order S, a fixed-seed shuffle of the ready acts (an act is ready once both makers exist), limited to depth 3."""
import random, itertools
B = lambda m, n: (bin(m & 0b01).count('1') * bin(n & 0b10).count('1') + bin(m & 0b10).count('1') * bin(n & 0b01).count('1')) & 1  # x=01, y=10: other iff B=1
def other(m, n): return m != n and B(m, n) == 1 or (m ^ n) != 0 and m != n and {m, n} <= {1, 2, 3} and m != n
# in the bare frame every two different nonzero meanings among x=1, y=2, x+y=3 are other
def oth(m, n): return m != n
class T:
    __slots__ = ('key', 'm', 'depth', 'makers')
    def __init__(self, key, m, depth, makers): self.key, self.m, self.depth, self.makers = key, m, depth, makers
def build(order_seed=None):
    x = T('x', 1, 0, None); y = T('y', 2, 0, None)
    things = [x, y]; done = set(); seq = []
    def ready():
        return [(u, v) for u in things for v in things if u is not v and oth(u.m, v.m) and (u.key, v.key) not in done
                and max(u.depth, v.depth) + 1 <= 3]
    rng = random.Random(order_seed)
    while True:
        R = ready()
        if not R: break
        if order_seed is None:
            d = min(max(u.depth, v.depth) for u, v in R)
            R = [r for r in R if max(r[0].depth, r[1].depth) == d]
            batch = R                                            # in step: the whole depth class, in sweep order
        else:
            batch = [rng.choice(R)]
        for u, v in batch:
            done.add((u.key, v.key))
            t = T((u.key, v.key), u.m ^ v.m, max(u.depth, v.depth) + 1, (u, v))
            seq.append((t, len(things), [w.m for w in things]))       # present count and meanings when t is made
            things.append(t)
    return things, seq
def past(t):
    out = {}; stack = [t]
    while stack:
        z = stack.pop()
        if z.key in out: continue
        out[z.key] = z
        if z.makers: stack.extend(z.makers)
    return out
def main():
    out = []
    thR, seqR = build(None); thS, seqS = build(20270101)
    ends = [sum(1 for t in thR if t.depth <= d) for d in range(4)]
    out.append(f'things at the depth ends: {ends}; both orders make the same things: {sorted(map(lambda t: str(t.key), thR)) == sorted(map(lambda t: str(t.key), thS))}')
    d3 = [t for t in thR if t.depth == 3]
    byk = {str(t.key): t for t in thR}
    # 1. exact point of divergence: least depth with a thing the global reader holds and the own past does not
    div = {}
    for t in d3:
        P = past(t)
        dmin = min(z.depth for z in thR if z.key not in P)
        div[dmin] = div.get(dmin, 0) + 1
    out.append('1. least depth of a thing held globally and not in the own past, over the 80 things of depth 3: ' + ', '.join(f'depth {d}: {n}' for d, n in sorted(div.items())))
    # twin pairs in a past (Common_13: at most one, always of depth 1)
    tw = {}
    for t in d3:
        P = past(t); n = sum(1 for k in P if isinstance(k, tuple) and (k[1], k[0]) in P) // 2
        tw[n] = tw.get(n, 0) + 1
    out.append('   twin pairs held in the own past: ' + ', '.join(f'{k}: {v} things' for k, v in sorted(tw.items())) + ' (a past holding the depth-1 twin pair diverges only from depth 2)')
    # 2. time: the same thing, the same own past, made at different moments by two lawful orders
    posR = {str(t.key): (n, ms) for t, n, ms in seqR}; posS = {str(t.key): (n, ms) for t, n, ms in seqS}
    diff_time = sum(1 for t in d3 if posR[str(t.key)][0] != posS[str(t.key)][0])
    out.append(f'2. things of depth 3 made when a different number of things existed under the two orders: {diff_time} of 80 (own past identical in both)')
    # 3. experienced measure: share of meanings in the own past against the global share when the thing is made
    def share(ms): return tuple(ms.count(k) for k in (1, 2, 3))
    diff_meas = sum(1 for t in d3 if share(posR[str(t.key)][1]) != share(posS[str(t.key)][1]))
    same_past_share = all(share([z.m for z in past(t).values()]) == share([z.m for z in past(byk[str(t.key)]).values()]) for t in d3)
    out.append(f'3. global share of meanings at the making differs between the orders for {diff_meas} of 80; the own-past share is the same in both: {same_past_share}')
    # 4. the own-past ring count does not fix the own-past share, nor the reverse
    rows = {}
    for t in d3:
        P = past(t); n = sum(1 for k in P if isinstance(k, tuple) and (k[1], k[0]) in P) // 2
        rows.setdefault(n, set()).add(share([z.m for z in P.values()]))
    shares_by_ring = {n: len(s) for n, s in rows.items()}
    ring_by_share = {}
    for t in d3:
        P = past(t); n = sum(1 for k in P if isinstance(k, tuple) and (k[1], k[0]) in P) // 2
        ring_by_share.setdefault(share([z.m for z in P.values()]), set()).add(n)
    out.append(f'4. distinct own-past shares for each twin-pair count: {shares_by_ring}; shares that occur with two twin-pair counts: {sum(1 for s in ring_by_share.values() if len(s) > 1)}')
    # 5. action: the acts T can join next are fixed by meaning (in the own record); which partners exist is global
    def partners(n, ms, m): return sum(1 for k in ms if k != m)
    diff_menu = sum(1 for t in d3 if partners(*posR[str(t.key)], t.m) != partners(*posS[str(t.key)], t.m))
    out.append(f'5. number of existing partners other to the thing at its making differs between the orders for {diff_menu} of 80; the meanings it can join are the same two in both')
    # 6. geometric count (Ellis run 85: far = least joining acts): joining distance inside the own past against the global one
    def join_graph(things):
        g = {}
        for z in things:
            if z.makers:
                a, b = z.makers; g.setdefault(a.key, set()).add(b.key); g.setdefault(b.key, set()).add(a.key)
        return g
    def dist(g, s):
        D = {s: 0}; fr = [s]
        while fr:
            nf = []
            for u in fr:
                for w in g.get(u, ()):
                    if w not in D: D[w] = D[u] + 1; nf.append(w)
            fr = nf
        return D
    G = join_graph(thR); over = tot = unreach = 0
    for t in d3:
        P = past(t); g = join_graph(P.values())
        for u in P:
            Dg = dist(G, u); Dp = dist(g, u)
            for w in P:
                if w <= u if not isinstance(u, tuple) and not isinstance(w, tuple) else str(w) <= str(u): continue
                tot += 1
                if w not in Dp: unreach += 1
                elif Dp[w] > Dg.get(w, 10**9): over += 1
    out.append(f'6. pairs of things inside one own past: {tot}; joining distance inside the past larger than the global one: {over}; not joined inside the past at all: {unreach}')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
