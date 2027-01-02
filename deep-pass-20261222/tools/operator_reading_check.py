"""The families as operators, checked with explicit matrices (my reading; the Pauli reading is proposed by the
register, F8 "background knowledge, not yet source-checked" and F4 OF.3, not adopted; corrected Dec 28, audit L3-31). 1. Full family of rank 2n = the nonidentity n-qubit Pauli operators: for profiles u, v (bits x then z per
qubit, matching the pass's B), W_u W_v = -W_v W_u exactly when B(u, v) = 1, and W_u W_v is the Pauli of u + v up to a
phase. 2. Edges on d marks have the combinatorics of the Majorana pair operators i g_a g_b (Jordan-Wigner, d = 2n modes
on n qubits), but they are not the same sets: two pairs anticommute exactly when they share one mark, and their product
is, up to a phase, the pair on the two unshared marks; as sets the Jordan-Wigner pairs span a space with a radical (the
parity commutes with every pair), so they are not themselves reaches (MEASURE-FROM-THE-PROCESS.md). (corrected Dec 28,
audit M4b-26: item 2 and the PASS line said "Edges on d marks = Majorana pair operators")
3. The quadratic sets are the Pauli bases of so(2^n) (hyperbolic) and sp(2^n) (elliptic).
So the process reads: draw two operators by their shares, keep them if they anticommute, take their product.
Own code, Python 3, numpy."""
import itertools, numpy as np
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]]); Z = np.array([[1, 0], [0, -1]]); Y = 1j * X @ Z
def kron(*ms):
    out = np.array([[1]])
    for m in ms: out = np.kron(out, m)
    return out
def pauli(u, n):
    ms = []
    for i in range(n):
        x, z = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
        ms.append(I2 if not x and not z else X if x and not z else Z if z and not x else X @ Z)
    return kron(*ms)
def B(u, v, n): return sum(((u >> 2 * i) & 1) * ((v >> 2 * i + 1) & 1) + ((u >> 2 * i + 1) & 1) * ((v >> 2 * i) & 1) for i in range(n)) & 1
def prop(A, C):          # A = c C for a nonzero scalar c?
    k = np.argmax(abs(C)); c = A.flat[k] / C.flat[k]
    return abs(c) > 1e-9 and np.allclose(A, c * C)
ok = True
for n in (1, 2, 3):
    good = True
    for u in range(1, 4 ** n):
        for v in range(1, 4 ** n):
            A, Bm = pauli(u, n), pauli(v, n)
            anti = np.allclose(A @ Bm, -Bm @ A)
            good &= anti == bool(B(u, v, n))
            if u != v: good &= prop(A @ Bm, pauli(u ^ v, n))
    ok &= good
    print('Paulis on %d qubit(s): anticommute exactly when B = 1, product = Pauli of the sum up to a phase: %s' % (n, good))
for n in (2, 3):
    d = 2 * n
    g = []
    for k in range(n):
        g.append(kron(*([Z] * k + [X] + [I2] * (n - k - 1))))
        g.append(kron(*([Z] * k + [Y] + [I2] * (n - k - 1))))
    E = list(itertools.combinations(range(d), 2)); op = {e: 1j * g[e[0]] @ g[e[1]] for e in E}
    good = True
    for e in E:
        for f in E:
            if e == f: continue
            share = len(set(e) & set(f))
            anti = np.allclose(op[e] @ op[f], -op[f] @ op[e])
            good &= anti == (share == 1)
            if share == 1: good &= prop(op[e] @ op[f], op[tuple(sorted(set(e) ^ set(f)))])
    ok &= good
    print('Majorana pairs on %d modes: anticommute exactly when they share one mark, product = pair on the unshared marks: %s' % (d, good))
# 3. the quadratic sets as Lie algebras: hyperbolic Q(x) = sum x_i z_i (Q = 1: real antisymmetric Paulis, so(2^n));
#    elliptic Q'(x) = Q(x) + x_1 + z_1 (Q' = 1: Paulis with J W^T J^-1 = -W, J = (i Y) on the first qubit, sp(2^n))
def Wreal(u, n):
    ms = []
    for i in range(n):
        x, z = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
        ms.append(np.linalg.matrix_power(X, x) @ np.linalg.matrix_power(Z, z))
    return kron(*ms)
for n in (2, 3):
    Qh = lambda x: sum(((x >> 2 * i) & 1) * ((x >> 2 * i + 1) & 1) for i in range(n)) & 1
    Qe = lambda x: (Qh(x) + (x & 1) + ((x >> 1) & 1)) & 1
    J = kron(*([X @ Z] + [I2] * (n - 1)))
    hyp = [u for u in range(1, 4 ** n) if Qh(u)]; ell = [u for u in range(1, 4 ** n) if Qe(u)]
    anti = all(np.allclose(Wreal(u, n).T, -Wreal(u, n)) for u in hyp) and all(not np.allclose(Wreal(u, n).T, -Wreal(u, n)) for u in range(1, 4 ** n) if not Qh(u))
    symp = all(np.allclose(J @ Wreal(u, n).T @ np.linalg.inv(J), -Wreal(u, n)) for u in ell) and \
           all(not np.allclose(J @ Wreal(u, n).T @ np.linalg.inv(J), -Wreal(u, n)) for u in range(1, 4 ** n) if not Qe(u))
    m = 2 ** n
    closed = all((u ^ v) in set(S) for S in (hyp, ell) for u in S for v in S if B(u, v, n))
    good = anti and symp and closed and len(hyp) == m * (m - 1) // 2 and len(ell) == (m // 2) * (m + 1)
    ok &= good
    print('rank %d: hyperbolic set (%d) = antisymmetric Paulis = so(%d) basis: %s; elliptic set (%d) = sp(%d) basis: %s; both closed under anticommuting products: %s'
          % (2 * n, len(hyp), m, anti, len(ell), m, symp, closed))
print(('PASS' if ok else 'FAIL') + ' under the proposed Pauli reading (not adopted): the full families match the Pauli operators (su), the'
      ' quadratic sets the so and sp Pauli bases, and the edges families have the combinatorics of the Majorana pairs (so(d); not'
      ' the same sets); comparison = anticommutation, sum = product up to a phase')
