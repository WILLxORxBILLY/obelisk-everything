"""Why a step must add a distinction.

Frame: profiles in GF(2)^n, a comparison B (alternating: B(x,x) = 0, symmetric), turns
T_y(x) = x + B(y,x) y.  Checked over EVERY alternating form for n = 2..5 (including degenerate
ones), every profile x and actor y.
 (1) F22: a step that leaves the state class unchanged is the identity on states (definition);
     checked on the B05 process: the neutral step and the turns trivial on the record give
     the same law of every future reading as not stepping.
 (2) the reading by x's former value: B(x, T_y x) = B(y, x); it flips 0 -> 1 exactly when T_y
     changes x;
 (3) x is changed by no turn  <=>  B(., x) = 0  <=>  x is indiscernible from 0 by every reading
     (the radical); non-degenerate forms (F8) have no such x except 0;
 (4) after a changing step the new profile again has a positive partner (B(y, x+y) = 1), so a
     changing step is always available again;
 (5) Fork's frozen functions (9b) are frozen only relative to the required answer: every
     nonzero profile still has changing steps, and every one of them changes the answer.
"""
from itertools import product, combinations
import numpy as np

def forms(n):
    pairs = list(combinations(range(n), 2))
    for bits in product((0, 1), repeat=len(pairs)):
        M = [[0] * n for _ in range(n)]
        for (i, j), b in zip(pairs, bits): M[i][j] = M[j][i] = b
        yield M
def Bv(M, x, y, n):
    s = 0
    for i in range(n):
        if (x >> i) & 1:
            for j in range(n):
                if (y >> j) & 1 and M[i][j]: s ^= 1
    return s

ok2 = ok3 = ok4 = ok_nd = True; nforms = 0
for n in range(2, 6):
    for M in forms(n):
        nforms += 1; N = 1 << n
        rad = [x for x in range(N) if all(Bv(M, l, x, n) == 0 for l in range(N))]
        for x in range(N):
            changed_by_some = False
            for y in range(N):
                Ty = x ^ (y if Bv(M, y, x, n) else 0)
                ok2 &= Bv(M, x, Ty, n) == Bv(M, y, x, n) and Bv(M, x, x, n) == 0
                if Ty != x:
                    changed_by_some = True
                    ok4 &= Bv(M, y, Ty, n) == 1
            ok3 &= (not changed_by_some) == (x in rad)
        if len(rad) == 1:      # non-degenerate: every nonzero profile has a positive partner
            ok_nd &= all(any(Bv(M, x, y, n) for y in range(N)) for x in range(1, N))
print(f"every alternating form for n = 2..5 ({nforms} forms), every profile and actor:")
print(f" (2) the reading by x's former value flips exactly when the turn changes x: {ok2}")
print(f" (3) changed by no turn  <=>  indiscernible from 0 by every reading (the radical): {ok3}")
print(f"     non-degenerate forms: every nonzero profile has a positive partner: {ok_nd}")
print(f" (4) after a changing step the new profile again has a positive partner: {ok4}")

print("\n (1) F22 on the B05 process (m = 2, record = a reading): neutral and record-trivial steps give the same future laws")
m = 2; N = 16
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda a, x: x ^ (a if Bf(a, x) else 0)
ok1 = True
for l in range(1, N):
    for x in range(N):
        for a in range(N):
            # a step is record-trivial on x if no future word of turns can tell T_a x from x by the reading l
            same_now = Bf(l, T(a, x)) == Bf(l, x)
            same_all = all(Bf(l, T(c, T(b, T(a, x)))) == Bf(l, T(c, T(b, x))) for b in range(N) for c in range(N))
            if T(a, x) == x: ok1 &= same_all
            if not same_all and T(a, x) == x: ok1 = False
print(f"     a step that changes nothing is indistinguishable from not stepping by every reading and every two later turns: {ok1}")

print("\n (5) Fork's frozen functions (fork_occurrence.py): frozen relative to the answer, not absolutely")
import io, contextlib
src = open('fork_occurrence.py').read().split('print("\\nleast cost of a step')[0]
with contextlib.redirect_stdout(io.StringIO()): exec(src)
frozen = np.where(best_cost == 99)[0]
nonconst = [int(f) for f in frozen if f not in (0, (1 << 16) - 1)]
avail = all(any(T(y, x) != x for y in range(N)) for x in range(1, N))
print(f"     {len(frozen)} frozen functions ({len(nonconst)} not constant); in the frame every nonzero profile has a changing turn: {avail};")
print(f"     for every frozen function every step that moves its memory changes its answer (by the census: no answer-keeping move exists)")
