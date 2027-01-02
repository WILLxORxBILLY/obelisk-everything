"""Build Common_18_Bend.obl: round a ring there is one thing to tell, the bend (Ellis run 87, the real half: Forced.lean
always_one, open_tells_nothing, one_thing_to_tell).  In D directions a ring of n places r_0..r_{n-1} goes round a middle of
D - 1 places m_1..m_{D-1}.  Links: the ring's n links (r_k, r_{k+1}, the last one closing it), every ring place to every middle
place, and the middle places to each other.  One number per link (a small change of its squared length).  Moving the places
by small steps changes those numbers by the rigidity map: link (a, b) changes by 2 (p_a - p_b).(u_a - u_b).  A reading is a
linear map from link numbers to numbers; it tells nothing of positions when it is 0 on every change made by moving places.
So the readings that tell something other than positions are the left null space of the rigidity map: their number is
(links) - (rank).  Computed exactly over the rationals, with the places at seeded random whole-number points.
real = every cell (the middle with one ring link, D + 1 places) has nonzero volume.  Controls: two neighbouring ring places
at one point; all places in one hyperplane (no cell is real).  Cases: D = 2..5, n = 3..8, 8 real placements and 2 of each
control.  One random placement (D = 2, n = 8, t6) has, by chance, a cell of zero area; it is kept.  Writes Common_18_Bend.obl and replay.json.  One model; no reserved or retired names."""
import itertools, json, random
from fractions import Fraction
def rank_and_null(M):                          # rows x cols over Q: rank, and a basis of the left null space (readings)
    R = [list(map(Fraction, r)) for r in M]; rows = len(R); cols = len(R[0]) if R else 0
    A = [R[i] + [Fraction(int(i == j)) for j in range(rows)] for i in range(rows)]; r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if A[i][c] != 0), None)
        if p is None: continue
        A[r], A[p] = A[p], A[r]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                f = A[i][c] / A[r][c]; A[i] = [x - f * y for x, y in zip(A[i], A[r])]
        r += 1
    return r, [row[cols:] for row in A[r:]]
def det(M):
    M = [list(map(Fraction, r)) for r in M]; n = len(M); d = Fraction(1)
    for c in range(n):
        p = next((i for i in range(c, n) if M[i][c] != 0), None)
        if p is None: return 0
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for i in range(c + 1, n):
            f = M[i][c] / M[c][c]; M[i] = [x - f * y for x, y in zip(M[i], M[c])]
    return d
def links(D, n):
    ring = [('r', k) for k in range(n)]; mid = [('m', i) for i in range(1, D)]
    L = [(('r', k), ('r', (k + 1) % n)) for k in range(n)]          # the last one, (r_{n-1}, r_0), closes the ring
    L += [(a, b) for a in ring for b in mid] + [(a, b) for a, b in itertools.combinations(mid, 2)]
    return ring + mid, L
def analyse(D, n, P, drop_closing=False):
    V, L = links(D, n)
    if drop_closing: L = [l for l in L if l != (('r', n - 1), ('r', 0))]
    idx = {v: i for i, v in enumerate(V)}
    M = []
    for a, b in L:
        row = [0] * (D * len(V))
        for t in range(D):
            g = 2 * (P[a][t] - P[b][t]); row[D * idx[a] + t] += g; row[D * idx[b] + t] -= g
        M.append(row)
    r, N = rank_and_null(M)
    return len(L), len(V), r, N
def cells_real(D, n, P):
    mid = [P[('m', i)] for i in range(1, D)]
    for k in range(n):
        S = [P[('r', k)], P[('r', (k + 1) % n)]] + mid
        if det([[x - y for x, y in zip(s, S[0])] for s in S[1:]]) == 0: return 0
    return 1
rng = random.Random(87)
rows, names = [], []
for D in range(2, 6):
    for n in range(3, 9):
        for trial in range(12):
            V, _ = links(D, n)
            P = {v: [rng.randint(-20, 20) for _ in range(D)] for v in V}
            kind = 'real' if trial < 8 else 'same' if trial < 10 else 'flat'
            if kind == 'same': P[('r', 1)] = list(P[('r', 0)])
            if kind == 'flat':
                for v in V: P[v][-1] = 0                 # every place in the hyperplane x_D = 0
            E, Vn, r, N = analyse(D, n, P); E2, _, r2, N2 = analyse(D, n, P, True)
            tell = E - r; opn = E2 - r2
            allnz = int(tell == 1 and all(x != 0 for x in N[0]))
            row = {'real': cells_real(D, n, P), 'd0': (D - 2) & 1, 'd1': (D - 2) >> 1 & 1, 'tell1': int(tell == 1),
                   'tell0': int(tell == 0), 'open0': int(opn == 0), 'allnz': allnz,
                   'rmax': int(r == D * Vn - D * (D + 1) // 2), 'same': int(kind == 'same'), 'flat': int(kind == 'flat'),
                   'E': E, 'V': Vn, 'rank': r, 'tell': tell, 'open': opn,
                   'P': {f'{a}{b}': P[(a, b)] for a, b in V}}
            rows.append(row); names.append(f'd{D}n{n}t{trial}')
READS = ['real', 'd0', 'd1', 'same', 'flat', 'tell1', 'tell0', 'open0', 'allnz', 'rmax']
J_ = ['# 1.  Where the cells are real, round each ring there is exactly one reading that tells something other than positions:',
      '#   the bend.  In 2, 3, 4 and 5 directions, for rings of 3 to 8 places.',
      'prove force(real, 1, tell1, 1)',
      '#   Moving places changes the link numbers in as many ways as places can move, less the rigid motions.',
      'prove force(real, 1, rmax, 1)',
      '# 2.  Before the ring closes there is nothing to tell: without the closing link, no reading is left.',
      'prove force(real, 1, open0, 1)',
      '#   So the bend reads every link, the closing one included: it is nonzero on each.',
      'prove force(real, 1, allnz, 1)',
      '# 3.  Controls: no cell is real in either kind.',
      'prove force(same, 1, real, 0)',
      'prove force(flat, 1, real, 0)',
      '#   All places in one hyperplane: many readings are left, not one.',
      'prove force(flat, 1, tell1, 0)',
      '#   Two ring places at one point: the count is still one, but the one reading sits on the link of length 0, not on every',
      '#   link, and it is still there once the ring is opened.  So the count alone does not see a false cell.',
      'prove force(same, 1, tell1, 1)',
      'prove force(same, 1, allnz, 0)',
      'prove force(same, 1, open0, 0)',
      '# 4.  What follows the real cells exactly is "nothing before the ring closes" (with them, the bend reading every link);',
      '#   the count does not.  One random placement (d2n8t6) has, by chance, three places on a line: it falls with the controls.',
      'prove covers([real], open0)',
      'prove covers([real], allnz)',
      'refute covers([real], tell1)',
      'prove force(real, 0, open0, 0)',
      'refute covers([d0, d1], open0)']
hdr = ['# Round a ring there is one thing to tell, the bend (Ellis run 87, real half).  Agent-written, 2027-01-02.  Generated by gen20.py.',
       '# Eight words only.  One model.  Cases d<D>n<n>t<k>: in D directions (2 to 5) a ring of n places (3 to 8) round a middle of',
       '#   D - 1 places; links: the ring, ring to middle, middle to middle; one number per link.  Places at seeded random whole points;',
       '#   t0..t7 random placements, t8, t9 two neighbouring ring places at one point, t10, t11 every place in one hyperplane.',
       '# Reads: real = every cell (middle and one ring link) has nonzero volume; d0, d1 = D - 2; same, flat = the two controls;',
       '#   tell1, tell0 = the readings that tell something other than positions number 1, 0 (links less the rank of the moves,',
       '#   exact over the rationals); open0 = none is left once the closing link is taken out; allnz = the one reading is nonzero on',
       '#   every link; rmax = the moves have full rank (D per place, less the D(D+1)/2 rigid motions).']
def line(k): return f'read {k} = [' + ','.join(str(r[k]) for r in rows) + ']'
txt = '\n'.join(hdr + ['model Bend { case [' + ', '.join(names) + '] }', 'read one = [' + ','.join('1' for _ in rows) + ']'] + [line(k) for k in READS] + J_) + '\n'
open('Common_18_Bend.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows}, open('replay.json', 'w'), indent=0)
import collections
c = collections.Counter((r['real'], r['same'], r['flat'], r['tell'], r['open']) for r in rows)
print(len(rows), 'cases;', sum(1 for j in J_ if not j.startswith('#')), 'judgments'); print({k: v for k, v in sorted(c.items())})
print('per D (E, V, rank) for n=6 real:', sorted({(int(nm[1]), r['E'], r['V'], r['rank']) for nm, r in zip(names, rows) if r['real'] and 'n6' in nm}))
