"""Checks for spectral-predictive-state.md; stdlib only.

A. Exact Hankel rank of the controlled hold/release example equals the
   coarsest closed partition size of predictive-state.md (2 under hold, 4 with
   release), and a basis (spectral) realization recovered from Hankel blocks
   alone reproduces every conditional word probability exactly.
B. A chain whose Hankel rank (3) is strictly smaller than its coarsest closed
   target-preserving partition (4 blocks): a linear predictive state can be
   smaller than any lumping of complete state.
C. From simulated noisy samples, the empirical Hankel shows a singular-value
   gap at the predicted rank.
"""

from fractions import Fraction as F
from itertools import product
import random

STATES = tuple(product((0, 1), repeat=2))  # (c, m)
EPS = F(1, 20)                              # readout flip probability


# ---------- exact linear algebra over Fractions ----------

def rank_and_pivots(rows):
    """Row-reduce a copy; return rank and (pivot rows, pivot cols) of an invertible minor."""
    m = [list(r) for r in rows]
    order = list(range(len(m)))
    pivot_cols, r = [], 0
    for c in range(len(m[0]) if m else 0):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        order[r], order[piv] = order[piv], order[r]
        for i in range(r + 1, len(m)):
            if m[i][c]:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        pivot_cols.append(c)
        r += 1
    return r, order[:r], pivot_cols


def inverse(a):
    n = len(a)
    m = [list(row) + [F(int(i == j)) for j in range(n)] for i, row in enumerate(a)]
    for c in range(n):
        piv = next(i for i in range(c, n) if m[i][c] != 0)
        m[c], m[piv] = m[piv], m[c]
        p = m[c][c]
        m[c] = [x / p for x in m[c]]
        for i in range(n):
            if i != c and m[i][c]:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[c])]
    return [row[n:] for row in m]


def matmul(a, b):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def words(alphabet, max_len):
    out = [()]
    for n in range(1, max_len + 1):
        out += list(product(alphabet, repeat=n))
    return out


# ---------- A. controlled hold/release ----------

def step(state, action):
    c, m = state
    return (c ^ m, m) if action == "release" else state


def f_controlled(word):
    """P(o_1..o_t | a_1..a_t) from a uniform initial state; act, then read c with flip EPS."""
    law = {s: F(1, 4) for s in STATES}
    for action, obs in word:
        new = {}
        for s, p in law.items():
            nxt = step(s, action)
            like = 1 - EPS if nxt[0] == obs else EPS
            new[nxt] = new.get(nxt, F(0)) + p * like
        law = new
    return sum(law.values())


def hankel(f, prefixes, suffixes):
    return [[f(p + s) for s in suffixes] for p in prefixes]


def basis_realization(f, alphabet, prefixes, suffixes):
    """Recover (alpha0, {A_x}, alpha_inf) from Hankel blocks only (Balle et al. basis form)."""
    full = hankel(f, prefixes, suffixes)
    n, rows, cols = rank_and_pivots(full)
    P = [prefixes[i] for i in rows]
    S = [suffixes[j] for j in cols]
    H = hankel(f, P, S)
    Hinv = inverse(H)
    alpha0 = [[f(s) for s in S]]                       # empty prefix row
    alpha_inf = matmul(Hinv, [[f(p)] for p in P])       # empty suffix column
    ops = {x: matmul(Hinv, hankel(f, [p + (x,) for p in P], S)) for x in alphabet}
    return n, alpha0, ops, alpha_inf


def evaluate(model, word):
    _, alpha0, ops, alpha_inf = model
    v = alpha0
    for x in word:
        v = matmul(v, ops[x])
    return matmul(v, alpha_inf)[0][0]


def part_a():
    results = {}
    for name, actions in (("hold", ("hold",)), ("hold+release", ("hold", "release"))):
        alphabet = tuple(product(actions, (0, 1)))
        basis = words(alphabet, 2)
        rank, _, _ = rank_and_pivots(hankel(f_controlled, basis, basis))
        model = basis_realization(f_controlled, alphabet, basis, basis)
        assert model[0] == rank
        checked = 0
        for w in words(alphabet, 5):
            assert evaluate(model, w) == f_controlled(w), (name, w)
            checked += 1
        results[name] = (rank, checked)
    assert results["hold"][0] == 2 and results["hold+release"][0] == 4
    return results


# ---------- B. linear predictive state smaller than any lumping ----------
# States: A, B, C observe 0 then jump; E0 observes 0 forever; E1 observes 1 forever.
# A -> E0, B -> E1, C -> E0 or E1 with probability 1/2 each.

CHAIN = {
    "A": {"E0": F(1)}, "B": {"E1": F(1)}, "C": {"E0": F(1, 2), "E1": F(1, 2)},
    "E0": {"E0": F(1)}, "E1": {"E1": F(1)},
}
OBS = {"A": 0, "B": 0, "C": 0, "E0": 0, "E1": 1}


def coarsest_closed_partition():
    blocks = {}
    for s, o in OBS.items():
        blocks.setdefault(o, []).append(s)
    part = [tuple(b) for b in blocks.values()]
    while True:
        label = {s: i for i, b in enumerate(part) for s in b}
        new = []
        for b in part:
            sig = {}
            for s in b:
                row = [F(0)] * len(part)
                for t, p in CHAIN[s].items():
                    row[label[t]] += p
                sig.setdefault(tuple(row), []).append(s)
            new += [tuple(v) for v in sig.values()]
        if len(new) == len(part):
            return part
        part = new


def f_chain(word):
    """P(o_1..o_t) from a uniform start: emit OBS of current state, then transition."""
    law = {s: F(1, 5) for s in CHAIN}
    for obs in word:
        new = {}
        for s, p in law.items():
            if OBS[s] != obs:
                continue
            for t, q in CHAIN[s].items():
                new[t] = new.get(t, F(0)) + p * q
        law = new
    return sum(law.values())


def part_b():
    blocks = coarsest_closed_partition()
    basis = words((0, 1), 3)
    rank, _, _ = rank_and_pivots(hankel(f_chain, basis, basis))
    assert len(blocks) == 4 and rank == 3
    model = basis_realization(f_chain, (0, 1), basis, basis)
    for w in words((0, 1), 7):
        assert evaluate(model, w) == f_chain(w)
    return len(blocks), rank


# ---------- C. empirical Hankel from samples ----------

def jacobi_eigenvalues(a, sweeps=60):
    n = len(a)
    a = [row[:] for row in a]
    for _ in range(sweeps):
        off = sum(a[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < 1e-24:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(a[p][q]) < 1e-30:
                    continue
                theta = (a[q][q] - a[p][p]) / (2 * a[p][q])
                t = (1 if theta >= 0 else -1) / (abs(theta) + (theta * theta + 1) ** 0.5)
                c = 1 / (t * t + 1) ** 0.5
                s = t * c
                for k in range(n):
                    akp, akq = a[k][p], a[k][q]
                    a[k][p], a[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = a[p][k], a[q][k]
                    a[p][k], a[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted((a[i][i] for i in range(n)), reverse=True)


def part_c(seed=20261117, trajectories=1500, length=30, k=2):
    rng = random.Random(seed)
    alphabet = tuple(product(("hold", "release"), (0, 1)))
    windows = list(product(alphabet, repeat=k))
    idx = {w: i for i, w in enumerate(windows)}
    counts = [[0] * len(windows) for _ in windows]
    total = 0
    eps = float(EPS)
    for _ in range(trajectories):
        state = rng.choice(STATES)
        seq = []
        for _ in range(length):
            action = "release" if rng.random() < 0.5 else "hold"
            state = step(state, action)
            obs = state[0] ^ (rng.random() < eps)
            seq.append((action, obs))
        for t in range(length - 2 * k + 1):
            counts[idx[tuple(seq[t:t + k])]][idx[tuple(seq[t + k:t + 2 * k])]] += 1
            total += 1
    H = [[x / total for x in row] for row in counts]
    gram = [[sum(H[r][i] * H[r][j] for r in range(len(H))) for j in range(len(H))] for i in range(len(H))]
    sv = [max(e, 0.0) ** 0.5 for e in jacobi_eigenvalues(gram)]
    ratios = [x / sv[0] for x in sv]
    assert ratios[3] > 0.15 and ratios[4] < 0.08, ratios[:6]
    return ratios[:6]


def main():
    a = part_a()
    blocks, rank = part_b()
    ratios = part_c()
    print(
        "PASS: Hankel rank hold=2, hold+release=4 (= closed-partition sizes); "
        f"basis realization exact on {a['hold'][1] + a['hold+release'][1]} words; "
        f"chain rank {rank} < {blocks} closed blocks; "
        "sampled singular values " + ", ".join(f"{r:.3f}" for r in ratios) + "."
    )


if __name__ == "__main__":
    main()
