"""Audit 3, part 2, own code. One pair, start {is, isnt}. Items are derivation trees. Laws may read the two meanings of the pair and how
many items of each meaning are present (counts), use no names (the 6 comparison-keeping maps), and act on positive pairs only."""
import itertools, random
from functools import lru_cache
M = (1, 2, 3); B = lambda u, v: int(u != v)                       # on one pair, nonzero meanings are other exactly when different
@lru_cache(None)
def mean(t): return t if isinstance(t, int) else mean(t[0]) ^ mean(t[1])
@lru_cache(None)
def depth(t): return 0 if isinstance(t, int) else 1 + max(depth(t[0]), depth(t[1]))
def counts(X):
    c = [0, 0, 0]
    for t in X: c[mean(t) - 1] += 1
    return tuple(c)
def canon(c, u, v):                                               # orbit of (counts, actor meaning, target meaning): (count of actor, of target, of third)
    return (c[u-1], c[v-1], c[(u ^ v) - 1])
def undone(X): return [(i, j) for i in X for j in X if mean(i) != mean(j) and (i, j) not in X]
def allowed(X, law):
    c = counts(X); return [(i, j) for i, j in undone(X) if law(*canon(c, mean(i), mean(j)))]
START = frozenset((1, 2))
if __name__ == '__main__':
    print('P. A law that forbids for a while and still gives one result. "Perform every positive pair, except that while exactly four items')
    print('   are present, skip a pair whose two meanings have one item each."')
    skip = lambda a, t, o: not (a + t + o == 4 and a == 1 and t == 1)
    print('   allowed for (is, isnt) at counts (1,1,0):', skip(1, 1, 0), '; at (1,1,2), more company:', skip(1, 1, 2))
    seen = {START}; todo = [START]; fours = 0; stuck = bad = 0
    while todo:
        X = todo.pop(); A = allowed(X, skip)
        if not A: stuck += 1
        if len(X) == 4: fours += 1; bad += len(A) < len(undone(X))
        if len(X) >= 5: continue
        for r in range(1, min(len(A), 3) + 1):
            for s in itertools.combinations(A, r):
                Y = X | set(s)
                if len(Y) <= 5 and Y not in seen: seen.add(Y); todo.append(Y)
    print(f'   states reached with at most 5 items: {len(seen)}; stuck: {stuck}; four-item states: {fours}, in {bad} of them some act really is forbidden')
    print('   from five items on every pair is allowed for ever, so every fair order makes every derivation. More company DID forbid.')
    rnd = random.Random(3)
    def rand_run(law, D=2, one=False):
        X = START
        while True:
            A = [a for a in allowed(X, law) if depth(a) <= D]
            if not A: return X
            X = X | set(rnd.sample(A, 1 if one else rnd.randint(1, len(A))))
    full = START
    for _ in range(2): full = full | set(undone(full))
    ok = 0
    for _ in range(200):
        # run past the four-item stage without a depth cap first, then finish depth 2
        X = START
        while len(X) < 5: X = X | {rnd.choice(allowed(X, skip))}
        while True:
            A = [a for a in allowed(X, skip) if depth(a) <= 2]
            if not A: break
            X = X | set(rnd.sample(A, rnd.randint(1, len(A))))
        ok += full <= X
    print(f'   200 random orders: all {len(full)} derivations of depth at most 2 made in {ok}')
    print('Q. Do any laws of this kind stop, and still give one result in every order? ALL laws that read counts up to 5 items (and forbid beyond, or allow beyond).')
    keys = set()
    def pat(n): return [(a, t, o) for a in range(1, n) for t in range(1, n) for o in range(0, n) if a + t + o == n]
    keys = [k for n in (2, 3, 4) for k in pat(n)]
    print('   count patterns (actor, target, third) with 2, 3, 4 items:', keys)
    res = {}
    for beyond in (0, 1):
        one_end = []; tot = 0
        for bits in itertools.product((0, 1), repeat=len(keys)):
            T = dict(zip(keys, bits))
            if not T[(1, 1, 0)]: continue
            tot += 1; law = lambda a, t, o: T.get((a, t, o), beyond)
            ends = set(); seen = {START}; todo = [START]
            while todo and len(ends) < 2:
                X = todo.pop(); A = allowed(X, law)
                if not A: ends.add(X); continue
                if len(X) >= 5 and beyond: ends.add('goes on'); continue
                for r in range(1, len(A) + 1):
                    for s in itertools.combinations(A, r):
                        Y = X | set(s)
                        if Y not in seen: seen.add(Y); todo.append(Y)
            if len(ends) == 1: one_end.append((bits, next(iter(ends))))
        print(f'   beyond 4 items {"allow" if beyond else "forbid"} everything: {tot} laws take the first step; one ending in every order: {len(one_end)}; of these the ending is a stop in', sum(e != 'goes on' for _, e in one_end))
        if one_end: print('     the count patterns that may be forbidden:', sorted({k for b, _ in one_end for k, x in zip(keys, b) if not x}), '| always allowed:', [k for i, k in enumerate(keys) if all(b[i] for b, _ in one_end)])
