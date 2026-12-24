"""Roots of the witness and continuation chain in the register (F1-F8, F18) and the .obl words compare/turn/produce.
Own code, plain Python 3. Random items U (size 2..7) with a comparison D that is symmetric, self-silent and has a
positive pair (F2). Profiles r(a) = D(a, -) as bit masks over U; V = their XOR span (F7); B extended bilinearly (F8)."""
import random
random.seed(20261224)
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
trials = 0; c_eval = c_alt = c_nondeg = c_prod = c_parents = c_turn = c_wit = True
for _ in range(400):
    n = random.randint(2, 7)
    D = [[0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            D[i][j] = D[j][i] = random.randint(0, 1)
    if not any(D[i][j] for i in range(n) for j in range(n)):
        continue
    trials += 1
    row = [sum(D[a][b] << b for b in range(n)) for a in range(n)]
    # V = span of rows; keep, for each element, one expression as a set of items (coefficients)
    V = {0: frozenset()}
    for a in range(n):
        for v, ex in list(V.items()):
            w = v ^ row[a]
            if w not in V: V[w] = ex ^ {a}
    def B(u, v):   # bilinear extension (F8): B(sum r(a_i), sum r(b_j)) = XOR of D(a_i, b_j)
        return sum(D[i][j] for i in V[u] for j in V[v]) & 1
    bit = lambda v, b: (v >> b) & 1
    c_eval &= all(B(v, row[b]) == bit(v, b) for v in V for b in range(n))          # B(v, r(b)) = v(b)
    c_alt &= all(B(v, v) == 0 for v in V)                                          # alternating
    c_nondeg &= all(any(B(v, w) for w in V) for v in V if v)                      # nondegenerate on V
    T = lambda a, x: x ^ (a if B(a, x) else 0)                                     # F18 turn / .obl turn
    prod = lambda x, y: (x ^ y) if B(x, y) else 0                                  # .obl produce
    c_prod &= all(prod(x, y) == (T(x, y) if B(x, y) else 0) for x in V for y in V)
    c_parents &= all(B(prod(x, y), x) == 1 and B(prod(x, y), y) == 1 for x in V for y in V if B(x, y))
    c_turn &= all(T(a, T(a, x)) == x for a in V for x in V)
    c_wit &= all(B(T(a, x), x) == B(a, x) for a in V for x in V)
print('random comparison tables tried:', trials)
check(' 1 F7+F8: the pairing of any generated profile v with the profile of item b is v\'s own outcome at b: B(v, r(b)) = v(b)', c_eval)
check(' 2 so B is alternating on V (from self-silence and symmetry)', c_alt)
check(' 3 and non-degenerate on V: only the zero profile is silent to everything (derived, not assumed)', c_nondeg)
check(' 4 .obl produce(x, y) = B(x,y)(x + y) is the turned target T_x(y) when positive, and 0 when silent', c_prod)
check(' 5 what a positive encounter produces is other to both its inputs', c_parents)
check(' 6 F18: the turn undoes itself', c_turn)
check(' 7 the witness identity holds on every generated V: B(T_a x, x) = B(a, x)', c_wit)
print('ALL PASS' if ok else 'SOME FAIL')
