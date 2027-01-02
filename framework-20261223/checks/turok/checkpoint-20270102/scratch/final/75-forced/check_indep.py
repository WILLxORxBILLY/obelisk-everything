"""Independent replay of Common_16_Forced (gen18.py), another method: supports as frozensets built from answer profiles and
subsets; Force read as the set of answers on the support; runs listed by an explicit stack, depth first, least send first;
the joint state from the union of forced answers checked for a clash.  Every read of every case is recomputed and compared
with replay.json, case by case, in the same order."""
import itertools, json
def mk(N, Q, ask):
    def forced(S):
        out = {}
        for q in Q:
            a = {ask(q, x) for x in S}
            if len(a) == 1: out[q] = min(a)
        return out
    def sends(A, B):
        L = []
        for d, S, R in ((0, A, B), (1, B, A)):
            for q, v in forced(S).items():
                R2 = frozenset(x for x in R if ask(q, x) == v)
                if R2 and R2 != R: L.append(((d, q, v), R2))
        return sorted(L, key=lambda t: t[0])
    def runs(A, B):
        out, stack = [], [((), A, B)]
        while stack:
            seq, a, b = stack.pop(); m = sends(a, b)
            if not m: out.append((seq, (a, b))); continue
            for (d, q, v), R2 in reversed(m):
                stack.append((seq + ((d, q, v),), a, R2) if d == 0 else (seq + ((d, q, v),), R2, b))
        return out
    def refd(A, B):
        for S, R in ((A, B), (B, A)):
            for q, v in forced(S).items():
                if all(ask(q, x) != v for x in R): return 1
        return 0
    def joint(A, B):
        fa, fb = forced(A), forced(B)
        F = [(q, v) for q, v in list(fa.items()) + list(fb.items())]
        clash = {q for q, v in F if (q, 1 - v) in F}
        keep = lambda S: frozenset(x for x in S if all(q not in clash and ask(q, x) == v for q, v in F))
        return keep(A), keep(B)
    return sends, runs, refd, joint
aR = lambda q, f: (f >> q) & 1
RT = mk(16, range(4), aR)
prof = [frozenset(f for f in range(16) if all(v is None or aR(q, f) == v for q, v in enumerate(p))) for p in itertools.product([None, 0, 1], repeat=4)]
TB = mk(8, range(1, 8), lambda q, x: bin(q & x).count('1') & 1)
DG = mk(3, range(2), lambda q, x: int((q, x) in {(0, 2), (1, 1)}))
mask = lambda S: sum(1 << x for x in S)
G = [('r', RT, A, B) for A in prof for B in prof if len(RT[0](A, B)) >= 2]
subs = [frozenset(c) for n in range(1, 9) for c in itertools.combinations(range(8), n)]
subs.sort(key=mask)
G += [('g', TB, A, B) for A in subs for B in subs if not A & B and len(A) + len(B) <= 3 and len(TB[1](A, B)) >= 2]
G.append(('l', DG, frozenset({0}), frozenset({1, 2})))
R = json.load(open('replay.json')); i = bad = 0
for tag, (sends, runs, refd, joint), A, B in G:
    rs = runs(A, B); can = rs[0]
    for k, (seq, e) in enumerate(rs):
        row = {'rt': int(tag == 'r'), 'lean': int(tag == 'l'), 'agree': int(bool(A & B)), 'endc': int(e == can[1]),
               'firstc': int(seq[0] == can[0][0]), 'endj': int(e == joint(A, B)), 'refd': refd(*e), 'len2': int(len(seq) >= 2)}
        name = f'{tag}{mask(A)}_{mask(B)}_{k}'
        bad += name != R['cases'][i] or row != R['rows'][i]; i += 1
print(i, 'cases (of', len(R['cases']), '); mismatches:', bad + (i != len(R['cases'])))
