# tracker #226. Theorem 12 (S15) from STATEMENTS.md alone: closing spaces of D, E, F on the board.
import sys, time
from fractions import Fraction as Fr
from closing import closing_space, board, count_D, count_E, count_F, coord_zero_on_space, space_rank
from xla import rank

def surf(c):
    return c[0] == c[1]

def inside(c):
    return c[0] < c[1]

def into_surface(lab):
    return lab[0] == 'r' and surf(lab[2])

def surf_inside(lab):
    return lab[0] == 'r' and ((surf(lab[1]) and inside(lab[2])) or (inside(lab[1]) and surf(lab[2])))

def run(n, removal):
    cells, moves = board(n)
    out = {}
    for name, cnt, pred in (('D', count_D, into_surface), ('E', count_E, into_surface), ('F', count_F, surf_inside)):
        B, labels = closing_space(cells, moves, cnt(n), removal)
        rate_cols = [u for u, l in enumerate(labels) if l[0] == 'r']
        dim = space_rank(B, list(range(len(labels))))
        bad = coord_zero_on_space(B, labels, pred)
        out[name] = (dim, len(bad), bad[:4])
    return out

if __name__ == '__main__':
    for removal in (False, True):
        for n in (3, 4, 5, 6):
            if removal and n == 6:
                pass
            t = time.time()
            res = run(n, removal)
            print(f"removal={removal} n={n} ", {k: (v[0], v[1]) for k, v in res.items()},
                  "examples of non-zero forbidden rates:", {k: v[2] for k, v in res.items() if v[1]},
                  f"({time.time()-t:.1f}s)", flush=True)
    # spanning fact
    for n in range(3, 10):
        vs = []
        for i in range(n):
            for j in range(n):
                if abs(i - j) >= 2 and i < j:
                    v = [0] * n; v[i] += 1; v[j] += 1; vs.append(v)
        print("spanning fact n=%d: rank of e_i+e_j (|i-j|>=2) = %d" % (n, rank(vs, n) if vs else 0))
