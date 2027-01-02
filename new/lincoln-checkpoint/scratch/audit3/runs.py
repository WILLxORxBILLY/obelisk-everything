"""Audit 3, own code. Items are explicit derivation trees. A start item is a number, a trace is a pair (actor tree, target tree).
Words are (x mask, z mask, sign). Every positive ordered pair of existing items is performed once ever and adds one trace."""
import itertools, random
from collections import Counter
rnd = random.Random(20261226)
par = lambda n: bin(n).count('1') & 1
B = lambda p, q: par(p[0] & q[1]) ^ par(p[1] & q[0])
def real(u, v): return par(u[1] & v[0])                                  # real words: X^x Z^z
def quat(u, v):                                                          # i*Hermitian word on every pair: all nonzero words square to -1
    # Hermitian H(x,z) = i^{x.z} X^x Z^z ; W = i H ; for OTHER u, v: W_u W_v = +- W_{u+v}. phase counted mod 4
    n = lambda a: bin(a).count('1')
    ph = 1 + n(u[0] & u[1]) + 1 + n(v[0] & v[1]) + 2 * n(u[1] & v[0]) - (1 + n((u[0] ^ v[0]) & (u[1] ^ v[1])))
    ph %= 4; assert ph in (0, 2), (u, v); return ph // 2
def mul(c, p, q): return (p[0] ^ q[0], p[1] ^ q[1], p[2] ^ q[2] ^ c(p, q))
def run(c, start, rounds, law=lambda a, x: True, limit=60000):
    """list of (tree -> word) after each round"""
    items = {i: w for i, w in enumerate(start)}; done = set(); hist = [dict(items)]
    for _ in range(rounds):
        L = list(items.items()); new = {}
        for ta, a in L:
            for tx, x in L:
                if ta != tx and B(a, x) and law(a, x) and (ta, tx) not in done:
                    done.add((ta, tx)); new[(ta, tx)] = mul(c, a, x)
        items.update(new); hist.append(dict(items))
        if len(items) > limit: raise SystemExit('too big')
    return hist
troot = lambda t: t if isinstance(t, int) else troot(t[1])
aroot = lambda t: t if isinstance(t, int) else aroot(t[0])
leaves = lambda t: {t} if isinstance(t, int) else leaves(t[0]) | leaves(t[1])
nodes = lambda t: 0 if isinstance(t, int) else 1 + nodes(t[0]) + nodes(t[1])
mirror = lambda t: t if isinstance(t, int) else (mirror(t[1]), mirror(t[0]))
def net(d, own):
    c = Counter()
    for t, w in d.items():
        k = own(t)
        if k: c[w[:2]] += k * (-1 if w[2] else 1)
    return {k: v for k, v in c.items() if v}
sub = lambda a, b: {k: a.get(k, 0) - b.get(k, 0) for k in set(a) | set(b) if a.get(k, 0) != b.get(k, 0)}
def starts(r, n): 
    nz = [(x, z) for x in range(2 ** r) for z in range(2 ** r) if x or z]
    return [rnd.choice(nz) + (rnd.randrange(2),) for _ in range(n)]
if __name__ == '__main__':
    print('A. Mirror: swap actor and target at every step of every derivation. Is that a symmetry of the whole run?')
    for name, c in (('real signs', real), ('all squares -1', quat)):
        for r in (1, 2, 3):
            ok = part = rev = cnt = n = 0
            for _ in range(40):
                st = starts(r, 3); H = run(c, st, 3 if r > 1 else 2); n += 1; X = H[-1]
                ok += all(mirror(t) in X and X[mirror(t)][:2] == w[:2] and X[mirror(t)][2] ^ w[2] == nodes(t) & 1 for t, w in X.items())
                cnt += all(Counter(w[:2] for t, w in X.items() if troot(t) == p) == Counter(w[:2] for t, w in X.items() if aroot(t) == p) for p in range(3))
                good = True
                for p in range(3):
                    T = [net(h, lambda t: troot(t) == p) for h in H]; A = [net(h, lambda t: aroot(t) == p) for h in H]
                    for i in range(len(H) - 1):
                        dT = sub(T[i + 1], T[i]); dA = sub(A[i + 1], A[i]); good &= dA == {k: v * (-1) ** (i + 1) for k, v in dT.items()}
                rev += good
            print(f'  {name}, {r} pair(s): mirror maps the run onto itself and flips the sign once per act: {ok}/{n} | same unsigned item counts per part: {cnt}/{n} | actor news in round k = (-1)^k target news: {rev}/{n}')
    print('B. Is the set of items the same in all four cases? keeper.py makes two entries for a trace that belongs to both.')
    st = [(1, 0, 0), (0, 1, 0)]; H = run(quat, st, 3)
    def keeperpy(start, n, keep, c=quat):
        s0 = Counter({(w, i): 1 for i, w in enumerate(start)}); cur = Counter(s0); out = [cur]
        for _ in range(n):
            new = Counter(s0)
            for (p, a), k in cur.items():
                for (q, b), l in cur.items():
                    if B(p, q):
                        for t in {'target': [b], 'actor': [a], 'both': [a, b], 'nobody': ['new']}[keep]: new[(mul(c, p, q), t)] += k * l
            cur = new; out.append(cur)
        return out
    print('  items after rounds 0..3, from the trees   :', [len(h) for h in H])
    for k in ('target', 'actor', 'nobody', 'both'): print(f'  items after rounds 0..3, keeper.py "{k}":', [sum(x.values()) for x in keeperpy(st, 3, k)])
    print('C. Both makers, done correctly (one item, two owners): does any part move? every start, every sign rule')
    for name, c in (('real signs', real), ('all squares -1', quat)):
        still = [0, 0]; n = 0
        for r in (1, 2, 3):
            for _ in range(40):
                st = starts(r, 3); H = run(c, st, 2 if r == 1 else 3); n += 1
                still[0] += all(net(h, lambda t: p in leaves(t)) == net(H[0], lambda t: t == p) for h in H for p in range(3))
                # shares: weight splits half/half at each act
                sh = lambda t, p: (1.0 if t == p else 0.0) if isinstance(t, int) else (sh(t[0], p) + sh(t[1], p)) / 2
                still[1] += all(net(h, lambda t: sh(t, p)) == net(H[0], lambda t: t == p) for h in H for p in range(3))
        print(f'  {name}: total still, "any maker owns it" {still[0]}/{n}; "half to each" {still[1]}/{n}')
    print('D. Unequal shares: target gets share g, actor gets 1-g. First news of the part "is" of {is, isnt}:')
    st = [(1, 0, 0), (0, 1, 0)]; H = run(quat, st, 1)
    for g in (1, .75, .5, .25, 0):
        sh = lambda t, p: (1.0 if t == p else 0.0) if isinstance(t, int) else (1 - g) * sh(t[0], p) + g * sh(t[1], p)
        print(f'  g = {g}:', sub(net(H[1], lambda t: sh(t, 0)), net(H[0], lambda t: sh(t, 0))))
