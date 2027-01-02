"""The cut behind the 8-product circuit of comparing (2762, 14).  Its leaf turn T(x, 95) = 95 + B(x, 95) x.  On the half
{B(x, 95) = 0} the node is the constant 95, so the reading there is the reading of the comparing with T(x, 95) replaced by 95;
on {B(x, 95) = 1} it is the comparing with T(x, 95) replaced by x + 95.  Checked on every x; then the first restriction is shown
to be a quadratic whose form has rank 2 (so one product computes it).  Rests on T(s, t) = t + B(s, t) s only."""
import json, ast
exec(open('verify_bill.py').read().split('store =')[0])
s = [c for c in json.load(open('BillFrontierCircuits.json')) if c['seed'] == 2762 and c['n'] == 14][0]
P, Q = ast.literal_eval(s['P']), ast.literal_eval(s['Q'])
def sub(tr, old, new):
    if tr == old: return new
    if isinstance(tr, tuple): return (sub(tr[0], old, new), sub(tr[1], old, new))
    return tr
class Shift:                                     # a leaf x + c
    def __init__(s, c): s.c = c
def ev2(tr, x):
    if isinstance(tr, Shift): return x ^ tr.c
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev2(tr[0], x), ev2(tr[1], x))
old = ('x', 95)
P0, Q0 = sub(P, old, 95), sub(Q, old, 95); P1, Q1 = sub(P, old, Shift(95)), sub(Q, old, Shift(95))
ok0 = all(B(ev(P, x), ev(Q, x)) == B(ev2(P0, x), ev2(Q0, x)) for x in range(256) if B(x, 95) == 0)
ok1 = all(B(ev(P, x), ev(Q, x)) == B(ev2(P1, x), ev2(Q1, x)) for x in range(256) if B(x, 95) == 1)
def turns2(tr): return 0 if not isinstance(tr, tuple) else 1 + turns2(tr[0]) + turns2(tr[1])
# the half {B(x,95) = 0}, in answer coordinates: which hyperplane of the 7 answers it is, and the reading on it
basis = rank_basis(fixed(P) + fixed(Q)); N = len(basis)
ans = lambda x: sum(B(bv, x) << i for i, bv in enumerate(basis))
L = next(l for l in range(1, 1 << N) if all((bin(l & ans(x)).count('1') & 1) == B(x, 95) for x in range(256)))
half = {}
for x in range(256):
    if B(x, 95) == 0: half[ans(x)] = B(ev2(P0, x), ev2(Q0, x))
pts = sorted(half); hb = []; span = {0}
for p in pts:
    if p not in span: hb.append(p); span |= {q ^ p for q in span}
def point(z):
    v = 0
    for j in range(len(hb)):
        if z >> j & 1: v ^= hb[j]
    return v
vals = [half[point(z)] for z in range(1 << len(hb))]; n6 = len(hb)
a = list(vals)
for i in range(n6):
    for r in range(1 << n6):
        if r >> i & 1: a[r] ^= a[r ^ (1 << i)]
deg = max(bin(r).count('1') for r in range(1 << n6) if a[r])
M = [0] * n6
for r in range(1 << n6):
    if a[r] and bin(r).count('1') == 2:
        i, j = [k for k in range(n6) if r >> k & 1]; M[i] ^= 1 << j; M[j] ^= 1 << i
b = []
for v in M:
    for w in b: v = min(v, v ^ w)
    if v: b.append(v)
print('restriction to B(x,95) = 0 equals the comparing with T(x,95) -> 95 (turns', turns2(P0) + turns2(Q0), '):', ok0)
print('restriction to B(x,95) = 1 equals the comparing with T(x,95) -> x + 95:', ok1)
print('the half B(x,95) = 0 is the answer hyperplane', L, '; the reading on it (6 inputs): degree', deg, '; rank of its quadratic form', len(b), '(so one product)')
