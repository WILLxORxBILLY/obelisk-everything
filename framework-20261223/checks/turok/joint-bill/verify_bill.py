"""Check, with no solver, the circuits found here for the comparings that step 276 left open (checks/BillFrontierCircuits.json,
Maldacena).  For each: rebuild the comparing from its two stored trees P and Q (turn T(s, t) = t + B(s, t) s on 8 bits with the
form B of find_circuits.py), project its reading onto its answers (the fixed leaves' rank basis) as find_circuits.make does,
check that this equals the stored truth table, and run the stored XOR-AND circuit on every input.
Usage: python3 verify_bill.py FILE.json ... (each holds seed, n, gates, circuit, out)."""
import json, ast, sys
m = 4; DIM = 2 * m; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev(tr[0], x), ev(tr[1], x))
def fixed(tr): return [] if tr == "x" else [tr] if isinstance(tr, int) else fixed(tr[0]) + fixed(tr[1])
def rank_basis(vs):
    basis = []
    for v in vs:
        r = v
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(r)
    return basis
def turns(tr): return 0 if not isinstance(tr, tuple) else 1 + turns(tr[0]) + turns(tr[1])
def reading(P, Q):
    f = [B(ev(P, x), ev(Q, x)) for x in range(1 << DIM)]
    basis = rank_basis(fixed(P) + fixed(Q)); N = len(basis); g = {}
    for x in range(1 << DIM):
        y = sum(B(b, x) << i for i, b in enumerate(basis))
        assert g.setdefault(y, f[x]) == f[x]
    return N, sum(g[r] << r for r in range(1 << N))
def run(circ, out, N, r):
    x = [(r >> j) & 1 for j in range(N)]; gv = []
    ev_ = lambda L: (L[0] + sum(x[j] for j in L[1]) + sum(gv[g] for g in L[2])) & 1
    for A, Bq in circ: gv.append(ev_(A) & ev_(Bq))
    return ev_(out)
store = {(c['seed'], c['n']): c for c in json.load(open('BillFrontierCircuits.json'))}
ok_all = True
for fn in sys.argv[1:]:
    c = json.load(open(fn)); s = store[(c['seed'], c['n'])]
    P, Q = ast.literal_eval(s['P']), ast.literal_eval(s['Q'])
    N, tt = reading(P, Q); t = turns(P) + turns(Q)
    same = (tt == int(s['tt']) == int(c['tt'])) and N == int(s['N']) and t == int(s['turns'])
    good = all(run(c['circuit'], c['out'], N, r) == (tt >> r) & 1 for r in range(1 << N))
    ok = same and good and len(c['circuit']) <= t
    ok_all &= ok
    print(f"seed {s['seed']} n {s['n']}: answers {N}, turns {t}, products {len(c['circuit'])}; truth table rebuilt from the trees: {same}; circuit right on all {1 << N} inputs: {good}; products <= turns: {len(c['circuit']) <= t}")
print('all ok:', ok_all)
