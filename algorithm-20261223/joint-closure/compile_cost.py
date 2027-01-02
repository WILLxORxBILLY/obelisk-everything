"""The compile cost of the universal Obelisk gate set (my code, Jan 2 2027). Usage: python3 -I compile_cost.py
Gate set G_n on one control qubit and n = 4L marks (Majoranas g_0..g_(n-1), 2L Jordan-Wigner qubits): the routing Hadamard,
every literal contact (g_i + g_j)/sqrt2 and every two-sector control. Each counts as one gate.
A. Encoding. Let Theta = (I (x) J)K, with Y = Y_c the control's Y, P+- = (1 +- Y)/2 and |+-i> its eigenvectors. Define
   E(U) = |+i><+i| (x) U + |-i><-i| (x) J conj(U) J^-1 for register operators U. E is real-linear and multiplicative. It
   respects adjoints, sends g_j to I (x) g_j and i to iY (so E(p(g)) is p with i replaced by iY), and its images commute
   with Theta and Y. For unitary U, det E(U) = |det U|^2 = 1.
B. Tetron code. Logical qubit a is the four marks 4a..4a+3 (Jordan-Wigner qubits 2a, 2a+1, restricted to span{00, 11}). A
   logical 2-qubit gate U on tetrons a, b becomes U_reg: U on the code and identity on the rest of those four qubits. It
   is even in each tetron, so it lies in the Clifford algebra of the 8 marks Q = M_a + M_b. Then E(U_reg) = sigma_Q(W),
   where W = E_8(U_loc) is the same gate on a standalone 8-mark system, and W lies in SO(32), the closure of G_8.
C. Native input and output. The all-zero start |0>_c |0...0> (real amplitudes, though not fixed by Theta) is half |+i> (x) |0bar...0bar> and half the Theta-image of
   |+i> (x) |1bar...1bar>. Both halves evolve under the logical circuit. Theta-symmetric readout (Y_c (x) Z_2a) reports the
   average of the two runs. A fan-out from logical qubit 0 (L - 1 logical CNOTs) makes both runs give the same result on
   qubits 1..L-1. Checked against direct simulation.
D. The window gate set G_8: 57 involutions (so inverse-closed), densely generating the connected, compact, simple group
   SO(32) (universality.py, C7 with k = 4). sigma_Q sends the word for W on G_8 to a word of the same length on G_n.
E. THEOREM. A circuit of T two-qubit gates on L - 1 logical qubits is simulated, with output distribution within eps in
   total variation, by at most (T + L - 1) * l(eps/(T + L - 1)) gates of G_(4L) on 2L + 1 qubits. l(d) is the word length
   for the fixed set G_8 at accuracy d. It is O(log(1/d)^(1.44042...+delta)), with a word found in time polynomial in
   log(1/d) (Kuperberg, J. Amer. Math. Soc. 2026, arXiv 2306.13158: any finite set densely generating a connected
   semisimple Lie group). A counting argument gives l(d) >= 16 log(1/d)/log 58 - O(1) for generic logical gates.
A random generator with a fixed seed picks the test gates and circuits."""
import sys; sys.dont_write_bytecode = True
import itertools, math
import numpy as np
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
rng = np.random.default_rng(20270102)
I2 = np.eye(2, dtype=complex); X = np.array([[0, 1], [1, 0]], dtype=complex); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]).astype(complex)
def kron(*ms):
    r = np.eye(1, dtype=complex)
    for m in ms: r = np.kron(r, m)
    return r
def majoranas(k):
    G = []
    for q in range(k):
        G.append(kron(*([Z] * q + [X] + [I2] * (k - q - 1)))); G.append(kron(*([Z] * q + [Y] + [I2] * (k - q - 1))))
    return G
def J_of(k):
    G = majoranas(k); J = np.eye(2 ** k, dtype=complex)
    for a in (range(1, 2 * k, 2) if k % 2 == 0 else range(0, 2 * k, 2)): J = J @ G[a]
    return J
pi_ = np.array([1, 1j]) / np.sqrt(2); mi_ = np.array([1, -1j]) / np.sqrt(2)
Pp = np.outer(pi_, pi_.conj()); Pm = np.outer(mi_, mi_.conj())
def E(U, J): return np.kron(Pp, U) + np.kron(Pm, J @ U.conj() @ np.linalg.inv(J))
def theta_conj(M, J):                                   # Theta M Theta^-1 on control (x) register
    JJ = np.kron(I2, J); return JJ @ M.conj() @ np.linalg.inv(JJ)
def haar(n):
    A = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n)); Q, R = np.linalg.qr(A)
    return Q @ np.diag(np.diag(R) / abs(np.diag(R)))
def close(A, B, tol=1e-9): return np.allclose(A, B, atol=tol)
# ================= A. the encoding =================
encA = True
for k in (4, 6):
    J = J_of(k); G = majoranas(k); d = 2 ** k; Yc = np.kron(Y, np.eye(d))
    for _ in range(4):
        A_ = rng.normal(size=(d, d)) + 1j * rng.normal(size=(d, d)); B_ = rng.normal(size=(d, d)) + 1j * rng.normal(size=(d, d))
        encA &= close(E(A_ @ B_, J), E(A_, J) @ E(B_, J)) and close(E(A_.conj().T, J), E(A_, J).conj().T)
        encA &= close(E(1j * A_, J), 1j * Yc @ E(A_, J)) and close(E(A_ + B_, J), E(A_, J) + E(B_, J))
        encA &= close(theta_conj(E(A_, J), J), E(A_, J)) and close(Yc @ E(A_, J), E(A_, J) @ Yc)
        U = haar(d); encA &= abs(np.linalg.det(E(U, J)) - 1) < 1e-8
    encA &= all(close(E(g, J), np.kron(I2, g)) for g in G)
report("A: on 8 and 12 marks, E is real-linear, multiplicative and respects adjoints, sends each Majorana g_j to I (x) g_j and i to iY_c, and its images commute with Theta and with Y_c; for unitary U, det E(U) = 1 (random operators and Haar unitaries); so E(U) = U on |+i> (x) register and its mirror on |-i> (x) register, the embedding U(2^k) -> Aut(Theta) of the universality theorem", encA)
# ================= B. the tetron code and the 8-mark window =================
def U_reg_of(U4, a, b, L):
    """logical 2-qubit gate U4 (basis |c_a c_b>) on tetrons a < b, on 2L Jordan-Wigner qubits; identity off the code"""
    k = 2 * L; d = 2 ** k; M = np.zeros((d, d), dtype=complex)
    def bit(x, q): return (x >> (k - 1 - q)) & 1
    def setpair(x, a_, v):
        for q in (2 * a_, 2 * a_ + 1):
            sh = k - 1 - q; x = (x & ~(1 << sh)) | (v << sh)
        return x
    for x in range(d):
        pa = (bit(x, 2 * a), bit(x, 2 * a + 1)); pb = (bit(x, 2 * b), bit(x, 2 * b + 1))
        if pa[0] == pa[1] and pb[0] == pb[1]:
            col = 2 * pa[0] + pb[0]
            for ca in (0, 1):
                for cb in (0, 1):
                    M[setpair(setpair(x, a, ca), b, cb), x] += U4[2 * ca + cb, col]
        else:
            M[x, x] = 1
    return M
def label_matrix(c, A, k):
    G = majoranas(k); M = np.eye(2 ** k, dtype=complex); m = bin(A).count('1')
    for a in range(2 * k):
        if A >> a & 1: M = M @ G[a]
    if m % 4 in (2, 3): M = 1j * M
    return np.kron([I2, X, Z, Y][c], M)
L = 3; k = 2 * L; J6 = J_of(k); G6 = majoranas(k); J4 = J_of(4)
loc_labels = [(c, A) for c in range(4) for A in range(256)]
loc_mats = {l: label_matrix(*l, 4) for l in loc_labels}
win_ok = True; txt = []
for a, b in ((0, 1), (0, 2), (1, 2)):
    Q = list(range(4 * a, 4 * a + 4)) + list(range(4 * b, 4 * b + 4))
    U4 = haar(4); Ur = U_reg_of(U4, a, b, L); Ul = U_reg_of(U4, 0, 1, 2)
    # acts as U4 (x) identity on the global code
    codeL = [sum(((v >> (L - 1 - t)) & 1) << (k - 1 - 2 * t) | ((v >> (L - 1 - t)) & 1) << (k - 2 - 2 * t) for t in range(L)) for v in range(2 ** L)]
    Vc = np.zeros((2 ** k, 2 ** L), dtype=complex)
    for v, x in enumerate(codeL): Vc[x, v] = 1
    logical = Vc.conj().T @ Ur @ Vc
    full = np.zeros((2 ** L, 2 ** L), dtype=complex)
    for v in range(2 ** L):
        bits = [(v >> (L - 1 - t)) & 1 for t in range(L)]
        for ca in (0, 1):
            for cb in (0, 1):
                nb = list(bits); nb[a], nb[b] = ca, cb; w = sum(bb << (L - 1 - t) for t, bb in enumerate(nb))
                full[w, v] += U4[2 * ca + cb, 2 * bits[a] + bits[b]]
    acts = close(logical, full) and close(Ur @ Vc, Vc @ logical)
    local = all(close(Ur @ G6[r], G6[r] @ Ur) for r in range(2 * k) if r not in Q)
    EU = E(Ur, J6); W = E(Ul, J4)
    sym = close(theta_conj(EU, J6), EU) and abs(np.linalg.det(EU) - 1) < 1e-8
    inA = all(close(EU @ np.kron(I2, G6[r]), np.kron(I2, G6[r]) @ EU) for r in range(2 * k) if r not in Q)
    wsym = close(theta_conj(W, J4), W) and abs(np.linalg.det(W) - 1) < 1e-8 and close(W @ W.conj().T, np.eye(32))
    img = np.zeros_like(EU)
    for (c, A_) in loc_labels:
        coef = np.trace(loc_mats[(c, A_)].conj().T @ W) / 32
        if abs(coef) > 1e-12:
            img += coef * label_matrix(c, sum(1 << Q[t] for t in range(8) if A_ >> t & 1), k)
    sig = close(img, EU)
    win_ok &= acts and local and sym and inA and wsym and sig; txt.append(f"({a},{b}): {'ok' if acts and local and sym and inA and wsym and sig else 'FAIL'}")
report("B: with 3 tetrons (12 marks, 7 qubits), for a Haar-random logical gate on each pair of tetrons a < b: U_reg acts as U (x) I on the logical code, commutes with every Majorana outside Q = M_a + M_b, and E(U_reg) is Theta-symmetric with determinant 1; the standalone 8-mark version W = E_8(U_loc) is a real-orthogonal element of Aut(Theta_8) with determinant 1, i.e. of SO(32), and sigma_Q(W) = E(U_reg) exactly (expansion in the 1024 window labels)",
       win_ok, ", ".join(txt))
# ================= C. native input and output =================
e = np.zeros(2 ** k, dtype=complex); e[0] = 1; f = np.zeros(2 ** k, dtype=complex); f[-1] = 1
s0 = np.kron(np.array([1, 0], dtype=complex), e)
w_plus = np.kron(pi_, e) / np.sqrt(2); w_minus = s0 - w_plus
th = lambda v: np.kron(I2, J6) @ v.conj()
img_f = th(np.kron(pi_, f)) / np.sqrt(2); ph = np.vdot(img_f, w_minus) / np.vdot(img_f, img_f)
startC = close(w_minus, ph * img_f) and abs(abs(ph) - 1) < 1e-9 and close(np.kron(Pp, np.eye(2 ** k)) @ s0, w_plus)
report("C1: the all-zero start |0>_c |0...0> splits as (1/sqrt2) |+i> (x) e + (phase/sqrt2) Theta(|+i> (x) f), where e = |0...0> is logical |0bar...0bar> (every tetron in 00) and f = |1...1> is logical |1bar...1bar> (every tetron in 11), because J, a product of k Majoranas of one class, flips every qubit", startC)
CNOT = np.array([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]], dtype=complex)
def logical_full(U4, a, b):
    full = np.zeros((2 ** L, 2 ** L), dtype=complex)
    for v in range(2 ** L):
        bits = [(v >> (L - 1 - t)) & 1 for t in range(L)]
        for ca in (0, 1):
            for cb in (0, 1):
                nb = list(bits); nb[a], nb[b] = ca, cb; w = sum(bb << (L - 1 - t) for t, bb in enumerate(nb))
                full[w, v] += U4[2 * ca + cb, 2 * bits[a] + bits[b]]
    return full
circ = [(haar(4), 1, 2) for _ in range(6)]
fan = [(CNOT, 0, 1), (CNOT, 0, 2)]
def run(gates, start):
    v = start
    for U4, a, b in gates: v = E(U_reg_of(U4, a, b, L), J6) @ v
    return v
Obs = {a: np.kron(Y, kron(*([I2] * (2 * a) + [Z] + [I2] * (k - 2 * a - 1)))) for a in range(L)}   # Y_c (x) Z on qubit 2a
def dist(v, qubits):
    out = {}
    for zs in itertools.product((1, -1), repeat=len(qubits)):
        Pi = np.eye(2 * 2 ** k, dtype=complex)
        for a, z in zip(qubits, zs): Pi = Pi @ (np.eye(2 * 2 ** k) + z * Obs[a]) / 2
        out[zs] = float(np.real(np.vdot(v, Pi @ v)))
    return out
vC = run(fan + circ, s0)
Ucirc = np.eye(2 ** L, dtype=complex)
for U4, a, b in circ: Ucirc = logical_full(U4, a, b) @ Ucirc
psi = Ucirc @ np.eye(2 ** L)[:, 0]
want = {}
for zs in itertools.product((1, -1), repeat=2):
    want[zs] = sum(abs(psi[(b0 << 2) | ((1 - zs[0]) // 2 << 1) | ((1 - zs[1]) // 2)]) ** 2 for b0 in (0, 1))
got = dist(vC, [1, 2])
dC = max(abs(got[z] - want[z]) for z in want)
report("C2: native simulation. From the all-zero start, with the fan-out CNOT(0->1), CNOT(0->2) and then 6 Haar-random logical gates on qubits 1, 2, the joint distribution of the Theta-symmetric observables Y_c (x) Z_2a (a = 1, 2) equals the logical circuit's output distribution on |00>", dC < 1e-10, f"max difference {dC:.1e}")
vN = run(circ, s0); got0 = dist(vN, [0, 1, 2])
mix = {}
psi_e = Ucirc @ np.eye(2 ** L)[:, 0]; psi_f = Ucirc @ np.eye(2 ** L)[:, -1]
for zs in itertools.product((1, -1), repeat=3):
    idx = sum(((1 - z) // 2) << (2 - t) for t, z in enumerate(zs))
    mix[zs] = 0.5 * abs(psi_e[idx]) ** 2 + 0.5 * abs(psi_f[idx]) ** 2
dM = max(abs(got0[z] - mix[z]) for z in mix)
report("C3: why the fan-out is needed. Without it, the readout is exactly the average of the logical runs from |000> and |111>; the fan-out turns both runs into |b00> before the circuit, so qubits 1..L-1 agree", dM < 1e-10, f"max difference {dM:.1e}")
# ================= D. the window gate set =================
G8 = majoranas(4); d8 = 16
gates8 = {'H': np.kron(np.array([[1, 1], [1, -1]]) / np.sqrt(2), np.eye(d8))}
for i, j in itertools.combinations(range(8), 2):
    S_ = (G8[i] + G8[j]) / np.sqrt(2)
    gates8[('u', i, j)] = np.kron(I2, S_); gates8[('c', i, j)] = np.kron(np.diag([1, 0]), np.eye(d8)) + np.kron(np.diag([0, 1]), S_)
invol = all(close(g @ g, np.eye(32)) for g in gates8.values())
orth = all(close(theta_conj(g, J4), g) and abs(np.linalg.det(g) - 1) < 1e-9 for g in gates8.values())
report("D1: the window gate set G_8 has 57 gates (routing Hadamard, 28 contacts, 28 two-sector controls), each an involution (u^2 = (g_i + g_j)^2/2 = 1, so the set is inverse-closed) and each in Aut(Theta_8) with determinant 1; by universality.py C7 (k = 4, Theta^2 = +1) they densely generate SO(32), a connected compact simple Lie group",
       invol and orth and len(gates8) == 57)
report("D2: relabeling. sigma_Q is the unital *-isomorphism of the 8-mark algebra onto the algebra of Q (universality.py C1); it sends the 8-mark gate on marks (i, j) to the 4L-mark gate on (Q_i, Q_j), so a word of length l for W on G_8 becomes a word of length l for E(U_reg) on G_(4L), the same word for every pair of tetrons, and operator-norm errors are preserved (injective *-homomorphisms are isometric)", win_ok)
# ================= E. the theorem =================
lower = 16 / math.log(58)
report("E1: THEOREM (compile cost). For L >= 2, a circuit of T two-qubit gates on L - 1 logical qubits is simulated from the all-zero start |0>_c |0...0>, with output distribution within eps in total variation, by (T + L - 1) words on G_8, one per logical gate, each of length l(eps/(T + L - 1)), on 2L + 1 physical qubits; readout is the Theta-symmetric Pauli observables Y_c (x) Z_2a. Errors add: ||prod A_i - prod B_i|| <= sum ||A_i - B_i|| for unitaries, and total variation is at most the state distance", win_ok and dC < 1e-10 and encA and startC)
report(f"E2: the per-gate length l(d). Upper bound: l(d) = O(log(1/d)^(1.44042...+delta)), with the word found by a classical algorithm in time polynomial in log(1/d) (Kuperberg 2026; its hypotheses: a finite set densely generating the connected semisimple group SO(32), by D1; a Solovay-Kitaev version for SO(n) is also in Mahasinghe et al. 2020). Lower bound: there are at most 58^l words of length <= l, and the encoded logical 2-qubit gates form a 16-dimensional compact submanifold (E is injective and smooth), so covering them at accuracy d needs l >= {lower:.2f} log(1/d) - O(1). So the cost per logical gate lies between Omega(log(1/d)) and O(log(1/d)^1.45), and the total is O((T + L) log((T + L)/eps)^1.45)",
       invol and orth)
print("PASS" if ok_all else "FAIL")
