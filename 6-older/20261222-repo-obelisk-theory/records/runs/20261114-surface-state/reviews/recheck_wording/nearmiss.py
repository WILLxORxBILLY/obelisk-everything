"""Near misses and wording tests for S13, S14 and NEXT_DECISIVE_STEP (a). tracker #226 recheck."""
from fractions import Fraction as Fr
import random
from board import closing, in_space, s14_rate, board, nullspace

random.seed(11)
R = lambda: Fr(random.randint(1, 9), 4)

def vec(moves, f): return [f(x, lab) for x, lab, y in moves]

for n in (3, 4, 5):
    moves, B, C = closing(n, 'rowcol')
    a_up = [R() for _ in range(n)]; a_dn = [R() for _ in range(n)]
    b_up = [R() for _ in range(n)]; b_dn = [R() for _ in range(n)]
    def base(x, lab):
        i, j = x
        return {'i+': a_up[i], 'i-': a_dn[i], 'j+': b_up[j], 'j-': b_dn[j]}[lab]
    v0 = vec(moves, base)
    # A: one band, one side: row index of band 1 steps up at double pace on the inside (i<j) only
    vA = vec(moves, lambda x, lab: base(x, lab) * (2 if (lab == 'i+' and x[0] == 1 and x[0] < x[1]) else 1))
    # B: mirror asymmetry: outside place (i,j) i>j and its mirror (j,i) -- compare r((i,j)->(i+1,j)) with r((j,i)->(j,i+1))
    rr = dict(((x, lab), r) for (x, lab, y), r in zip(moves, v0))
    mirror_diff = any(rr[((i, j), 'i+')] != rr[((j, i), 'j+')] for i in range(n) for j in range(n) if i > j and i < n - 1)
    print(f"S13 n={n}: generic a,b law state={in_space(C, v0)}; place and its mirror image move by different rules={mirror_diff}; "
          f"band-1 row step doubled inside only: state={in_space(C, vA)}")

for n in (2, 3, 4, 5):
    moves, B, C = closing(n, 'T')
    p = [R() for _ in range(n)]; q = [R() for _ in range(n)]
    half = [Fr(1, 2)] * n
    Z = [Fr(0)] * n
    # C: contact number differs between the sides, all rates positive
    th_lo = Z[:]; th_hi = [Fr(1)] * n
    vC = vec(moves, lambda x, lab: s14_rate(n, x, lab, p, q, half, half, th_lo, th_hi))
    pos = all(r > 0 for r in vC)
    # D: surface cell sends everything outside (i-moves at the surface carry all, i.e. to (k+1,k) and ... )
    one = [Fr(1)] * n; zero = [Fr(0)] * n
    vD = vec(moves, lambda x, lab: s14_rate(n, x, lab, p, q, one, zero, Z, Z))  # up: all by i+ -> (k+1,k) outside; down: all by j- -> (k,k-1) outside
    sides = [y for (x, lab, y), r in zip(moves, vD) if x[0] == x[1] and r != 0]
    allout = all(y[0] > y[1] for y in sides)
    # F: one far cell (|i-j|>=2) on the inside steps its row index at double pace
    vF = vec(moves, lambda x, lab: s14_rate(n, x, lab, p, q, half, half, Z, Z) * (2 if (x[1] - x[0] >= 2 and lab == 'i+' and x == (0, 2)) else 1))
    print(f"S14 n={n}: contact on inside 1, outside 0, all rates positive={pos}: state={in_space(C, vC)}; "
          f"surface sends all outside (targets outside={allout}): state={in_space(C, vD)}; "
          + (f"one inside far cell doubled: state={in_space(C, vF)}" if n >= 3 else ""))
    if n >= 3:
        # mirror comparison under C: (j+1,j)->(j+1,j+1) vs mirror (j,j+1)->(j+1,j+1)
        rr = dict(((x, lab), r) for (x, lab, y), r in zip(moves, vC))
        print(f"   under C: r((1,0)->(1,1)) = {rr[((1,0),'j+')]}, mirror r((0,1)->(1,1)) = {rr[((0,1),'i+')]}")

# E: row sums alone, column moves different on the two sides
for n in (3, 4, 5):
    moves, B, C = closing(n, 'row')
    a_up = [R() for _ in range(n)]; a_dn = [R() for _ in range(n)]
    vE = vec(moves, lambda x, lab: {'i+': a_up[x[0]], 'i-': a_dn[x[0]]}.get(lab, Fr(5) if x[0] < x[1] else Fr(1, 3)))
    print(f"row sums alone n={n}: closing dim {len(B)}; column steps 5 on the inside and 1/3 outside: state={in_space(C, vE)}")

# G: what the n=2 extra S13 laws look like
moves, B, C = closing(2, 'rowcol')
print("n=2 rows+cols closing basis:")
for b in B: print("  ", {f"{x}{lab}": str(r) for (x, lab, y), r in zip(moves, b) if r != 0})
