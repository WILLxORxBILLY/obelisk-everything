"""Are the operator route's quarter turn (Q234: PTP = 0, J = 2P - I, (JT)^2 = -I) and Beal's step the same object?
Own code, plain Python 3, exact fractions. Beal's model: states (a, b), step (a, b) -> (b, not a); it is one 4-cycle,
so its only stationary law is uniform (derived, not supplied). Record = the current reading b; answer = the next
reading (not a), as a sign +1/-1 (the sign reading is supplied, as ROOTS.md and the audit note).
Operators on real functions of the state, inner product = the stationary law:
  P = conditional expectation onto functions of the record; J = 2P - I; T = multiply by the signed answer;
  U = Beal's step acting on functions, (U f)(s) = f(step s)."""
from fractions import Fraction as Fr
from itertools import product
S = list(product((0, 1), repeat=2))
step = lambda s: (s[1], 1 - s[0])
sg = lambda bit: 1 - 2 * bit
rec = lambda s: s[1]
ans = lambda s: sg(1 - s[0])
n = len(S)
def mat(f):   # matrix of a linear map given on basis vectors e_j
    cols = [f([Fr(int(i == j)) for i in range(n)]) for j in range(n)]
    return [[cols[j][i] for j in range(n)] for i in range(n)]
def P(v):
    out = []
    for i, s in enumerate(S):
        cls = [k for k, t in enumerate(S) if rec(t) == rec(s)]
        out.append(sum(v[k] for k in cls) / len(cls))
    return out
J = lambda v: [2 * p - x for p, x in zip(P(v), v)]
T = lambda v: [ans(s) * v[i] for i, s in enumerate(S)]
U = lambda v: [v[S.index(step(s))] for s in S]
mul = lambda A, B: [[sum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
I = [[Fr(int(i == j)) for j in range(n)] for i in range(n)]
neg = lambda A: [[-x for x in r] for r in A]
Pm, Jm, Tm, Um = mat(P), mat(J), mat(T), mat(U)
JT = mul(Jm, Tm)
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
orbit = [S[0]]
while step(orbit[-1]) != S[0]: orbit.append(step(orbit[-1]))
check(' 1 Beal\'s step is one cycle through all 4 states, so its only stationary law is uniform', len(orbit) == 4)
check(' 2 the operator route\'s condition holds: PTP = 0 (given the record, the next reading is evenly split)',
      mul(mul(Pm, Tm), Pm) == [[0] * n for _ in range(n)])
check(' 3 (JT)^2 = -I on the whole space (the minimal carrier ran P + T ran P is all four functions here)', mul(JT, JT) == neg(I))
check(' 4 Beal\'s step U is a quarter turn too, but not on everything: U^4 = I and U^2 != -I', mul(mul(Um, Um), mul(Um, Um)) == I and mul(Um, Um) != neg(I))
check(' 5 the two are different operators: U != JT and U != (JT)^-1', Um != JT and Um != neg(JT))
# where each turns: the record r, the answer s, the constant 1 and the product rs, as functions
r = [Fr(sg(rec(s))) for s in S]; a = [Fr(ans(s)) for s in S]; one = [Fr(1)] * n; ra = [x * y for x, y in zip(r, a)]
app = lambda A, v: [sum(A[i][j] * v[j] for j in range(n)) for i in range(n)]
check(' 6 Beal\'s step turns the plane (record, answer): r -> a, a -> -r; it fixes 1 and negates r*a',
      app(Um, r) == a and app(Um, a) == [-x for x in r] and app(Um, one) == one and app(Um, ra) == [-x for x in ra])
check(' 7 JT turns two other planes: (1, answer) and (record, record*answer)',
      app(JT, one) == [-x for x in a] and app(JT, a) == one and app(JT, r) == [-x for x in ra] and app(JT, ra) == r)
check(' 8 for this record they are not conjugate: (JT)^2 = -I but U^2 != -I, and conjugation keeps squares', mul(JT, JT) == neg(I) and mul(Um, Um) != neg(I))
# 9. (added Dec 25) every possible record: all 15 ways to split the four states into record classes. Wherever the
#    operator route applies (PTP = 0 for the next reading), JT moves the constant (JT 1 = -answer), while Beal's step
#    fixes it, so no record choice makes them one operator.
def partitions(xs):
    if not xs: yield []; return
    f, rest = xs[0], xs[1:]
    for p in partitions(rest):
        for i in range(len(p)): yield p[:i] + [[f] + p[i]] + p[i + 1:]
        yield [[f]] + p
applies = joined = 0
for part in partitions(list(range(n))):
    cls = {k: i for i, c in enumerate(part) for k in c}
    Pp = mat(lambda v: [sum(v[k] for k in part[cls[i]]) / len(part[cls[i]]) for i in range(n)])
    if mul(mul(Pp, Tm), Pp) != [[0] * n for _ in range(n)]: continue
    applies += 1
    Jp = [[2 * Pp[i][j] - I[i][j] for j in range(n)] for i in range(n)]
    JTp = mul(Jp, Tm)
    joined += (JTp == Um) or (mul(JTp, JTp) == mul(Um, Um))
check(' 9 of the 15 possible records, %d meet PTP = 0; for none of them is JT equal to Beal\'s step, or of the same square' % applies, applies > 0 and joined == 0)
# 10. (added after the third audit) the trivial record: JT and U have equal traces of all powers (both order 4 with
#     four distinct eigenvalues 1, -1, i, -i), so they are conjugate
Pt = mat(lambda v: [sum(v) / n] * n)
Jt = [[2 * Pt[i][j] - I[i][j] for j in range(n)] for i in range(n)]
JTt = mul(Jt, Tm)
def pw(A, k):
    R = I
    for _ in range(k): R = mul(R, A)
    return R
tr = lambda A: sum(A[i][i] for i in range(n))
same = [tr(pw(JTt, k)) for k in range(1, 5)] == [tr(pw(Um, k)) for k in range(1, 5)] and pw(JTt, 4) == I
check(' 10 the trivial record: JT and Beal\'s step have equal traces of all powers and both have order 4, so they are conjugate', same)
print('ALL PASS' if ok else 'SOME FAIL')
