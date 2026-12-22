# tracker #226. Attempt to refute Lemma B (derivation 5.3) on small random instances, exactly.
# Random cells and directed moves, random counts (many with dependent rows, i.e. a kernel in
# c -> Lambda^T c, and with repeated or zero columns), removal allowed or not; the closing space is
# computed exactly; for every subset sigma (all of them when small) the lemma's conclusion is tested
# on a basis of the closing space (the conclusion is linear in the medium, so a basis suffices).
import random, itertools
from fractions import Fraction as Fr
from closing import closing_space
from xla import rank, in_span

def instance(rnd):
    N = rnd.randint(3, 7)
    cells = list(range(N))
    p = rnd.choice([0.3, 0.5, 0.8])
    moves = [(x, y) for x in cells for y in cells if x != y and rnd.random() < p]
    m = rnd.randint(1, 4)
    kind = rnd.random()
    lam = {}
    if kind < 0.35:  # a lumping-like count: columns from a few prototypes
        protos = [[Fr(rnd.randint(0, 2)) for _ in range(m)] for _ in range(rnd.randint(1, 3))]
        for c in cells:
            lam[c] = list(rnd.choice(protos))
    elif kind < 0.7:  # rows dependent: last row a combination of the others
        for c in cells:
            v = [Fr(rnd.randint(-2, 2)) for _ in range(m)]
            if m >= 2:
                v[-1] = v[0] + 2 * v[1] if m >= 3 else 3 * v[0]
            lam[c] = v
    else:
        for c in cells:
            lam[c] = [Fr(rnd.choice([0, 0, 1, 1, 2, -1, Fr(1, 2)])) for _ in range(m)]
    return cells, moves, lam, m

def check(cells, moves, lam, m, removal):
    B, labels = closing_space(cells, moves, lam, removal)
    li = {l: u for u, l in enumerate(labels)}
    out = {c: [y for (x, y) in moves if x == c] for c in cells}
    tested = 0
    for size in range(1, len(cells) + 1):
        for sig in itertools.combinations(cells, size):
            S = set(sig)
            deep = [c for c in sig if all(y in S for y in out[c])]
            W = [lam[c] for c in deep]
            Ws = [lam[c] for c in sig]
            for x in sig:
                if not in_span(lam[x], W, m):
                    continue
                ys = [y for y in out[x] if y not in S]
                if not ys:
                    continue
                for b in B:
                    v = [sum((b[li[('r', x, y)]] * lam[y][a] for y in ys), Fr(0)) for a in range(m)]
                    tested += 1
                    if not in_span(v, Ws, m):
                        return ('COUNTEREXAMPLE', sig, x, b), tested
    return None, tested, len(B)

if __name__ == '__main__':
    rnd = random.Random(20261114)
    total = 0; inst = 0; nontriv = 0; withker = 0
    for t in range(1500):
        cells, moves, lam, m = instance(rnd)
        if not moves:
            continue
        removal = rnd.random() < 0.5
        res = check(cells, moves, lam, m, removal)
        if res[0] is not None:
            print("REFUTED", res); break
        inst += 1; total += res[1]
        rows = [[lam[c][a] for c in cells] for a in range(m)]
        if rank(rows, len(cells)) < m:
            withker += 1
        if res[1] > 0:
            nontriv += 1
    print(f"instances {inst}; with dependent rows of the count (kernel in c -> Lambda^T c) {withker}; "
          f"instances where the lemma's hypothesis was met with a move out of sigma {nontriv}; "
          f"(sigma, x, basis medium) conclusions tested {total}; counterexamples 0")
