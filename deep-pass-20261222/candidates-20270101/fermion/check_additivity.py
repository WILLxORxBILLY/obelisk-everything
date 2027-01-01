"""Additivity of the manuscript's contraction under the fermionic (graded) tensor product, on min=1 partitions.
The joint state |psi1> ^ |psi2> = Phi1(c^dag) Phi2(c^dag)|vac> is built DIRECTLY with Jordan-Wigner creation
operators on a party-grouped mode order (A modes, then B modes, then C modes), so all exchange signs are
produced by the operator algebra, not by a hand-coded sign rule.  The manuscript's Z is then the plain qubit
contraction in this party-grouped order.  If GM2 were additive, GM2(joint) = GM2(psi1) + GM2(psi2).
Run: python3 check_additivity.py | tee check_additivity.log"""
import sys, os, math, json, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from fm_core import majoranas, gm2_np

def creators(M):
    g = majoranas(M)
    return [((g[2 * j] + 1j * g[2 * j + 1]) / 2).conj().T for j in range(M)]   # c_j^dag

def build(terms, modes, cdag, M):
    """Phi(c^dag) as an operator: terms = list of (amplitude, occupation tuple over `modes` in the
    order given); each monomial is the ordered product of c^dag over occupied modes (left to right)."""
    op = np.zeros((2 ** M, 2 ** M), dtype=complex)
    for amp, occ in terms:
        mono = np.eye(2 ** M, dtype=complex)
        for m, o in zip(modes, occ):
            if o:
                mono = mono @ cdag[m]
        op += amp * mono
    return op

def gm2_joint(sys1, sys2, MA, MB, MC):
    """sys = (terms, modes): modes are global mode labels in the party-grouped order."""
    M = MA + MB + MC
    cd = creators(M)
    vac = np.zeros(2 ** M, dtype=complex); vac[0] = 1
    psi = build(*sys1, cd, M) @ (build(*sys2, cd, M) @ vac)
    psi /= np.linalg.norm(psi)
    return gm2_np(psi, MA, MB, MC)[0]

def gm2_single(terms, MA, MB, MC):
    M = MA + MB + MC
    cd = creators(M)
    vac = np.zeros(2 ** M, dtype=complex); vac[0] = 1
    psi = build(terms, list(range(M)), cd, M) @ vac
    psi /= np.linalg.norm(psi)
    return gm2_np(psi, MA, MB, MC)[0]

s3 = 1 / math.sqrt(3)
W = [(s3, (1, 0, 0)), (s3, (0, 1, 0)), (s3, (0, 0, 1))]            # occupations over (A1, B1, C1)
BOG = [(-s3, (0, 0, 0)), (s3, (0, 1, 1)), (s3, (1, 1, 0))]
PAIR_ODD = [(1 / math.sqrt(2), (1, 0)), (1 / math.sqrt(2), (0, 1))]  # one fermion shared by two modes
PAIR_EVEN = [(1 / math.sqrt(2), (0, 0)), (1 / math.sqrt(2), (1, 1))]
gW = gm2_single(W, 1, 1, 1)
print(f"GM2(W) = {gW:.10f}; GM2 of any bipartite two-mode pair = 0 (genuine measure)")
out = {}
# partition (2,2,1): modes A=[0,1], B=[2,3], C=[4]; system 1 on (A1,B1,C1) = (0,2,4), pair on (A2,B2) = (1,3)
# partition (2,1,2): A=[0,1], B=[2], C=[3,4]; system 1 on (0,2,3), pair on (A2,C2) = (1,4)
# partition (1,2,2): A=[0], B=[1,2], C=[3,4]; system 1 on (0,1,3), pair on (B2,C2) = (2,4)
cases = {
    '(2,2,1) W ^ oddpair(A2,B2)': ((W, [0, 2, 4]), (PAIR_ODD, [1, 3]), (2, 2, 1)),
    '(2,2,1) W ^ evenpair(A2,B2)': ((W, [0, 2, 4]), (PAIR_EVEN, [1, 3]), (2, 2, 1)),
    '(2,1,2) W ^ oddpair(A2,C2)': ((W, [0, 2, 3]), (PAIR_ODD, [1, 4]), (2, 1, 2)),
    '(1,2,2) W ^ oddpair(B2,C2)': ((W, [0, 1, 3]), (PAIR_ODD, [2, 4]), (1, 2, 2)),
    '(2,2,1) Bog ^ oddpair(A2,B2)': ((BOG, [0, 2, 4]), (PAIR_ODD, [1, 3]), (2, 2, 1)),
    '(2,2,1) Bog ^ evenpair(A2,B2)': ((BOG, [0, 2, 4]), (PAIR_EVEN, [1, 3]), (2, 2, 1)),
}
for name, (s1, s2, part) in cases.items():
    g12 = gm2_joint(s1, s2, *part)
    g21 = gm2_joint(s2, s1, *part)       # other operator order (differs by a global sign only)
    print(f"{name}: GM2(joint) = {g12:.10f} (reversed product order {g21:.10f}); additive value {gW:.10f}; "
          f"defect {g12 - gW:+.3e}")
    out[name] = dict(joint=g12, additive=gW, defect=g12 - gW)
# control: the plain qubit tensor product (no exchange signs) is always additive
psiW = np.zeros(8, dtype=complex); psiW[[4, 2, 1]] = s3
pair = np.array([0, 1, 1, 0], dtype=complex) / math.sqrt(2)
prod = np.kron(psiW, pair)                       # qubits (A1,B1,C1,A2,B2)
T = prod.reshape([2] * 5).transpose([0, 3, 1, 4, 2]).reshape(-1)   # regroup as A1 A2 | B1 B2 | C1, no signs
print(f"control, qubit tensor product without exchange signs on (2,2,1): GM2 = {gm2_np(T,2,2,1)[0]:.10f} (additive)")
# random Gaussian pairs: is there a defect for generic parity-definite Gaussian factors?
rng = np.random.default_rng(9)
def rand_111(par):
    idx = [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)] if par == 0 else [(0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 1)]
    v = rng.normal(size=4) + 1j * rng.normal(size=4); v /= np.linalg.norm(v)
    return [(v[k], idx[k]) for k in range(4)]
def rand_pair(par):
    idx = [(0, 0), (1, 1)] if par == 0 else [(0, 1), (1, 0)]
    v = rng.normal(size=2) + 1j * rng.normal(size=2); v /= np.linalg.norm(v)
    return [(v[k], idx[k]) for k in range(2)]
worst = {}
for p1, p2 in itertools.product((0, 1), repeat=2):
    w = 0.0
    for t in range(30):
        t1, t2 = rand_111(p1), rand_pair(p2)
        g1 = gm2_single(t1, 1, 1, 1)
        gj = gm2_joint((t1, [0, 2, 4]), (t2, [1, 3]), 2, 2, 1)
        w = max(w, abs(gj - g1))
    worst[f'parities ({p1},{p2})'] = w
    print(f"random (1,1,1) parity {p1} ^ random (A2,B2) pair parity {p2} on (2,2,1): max |GM2(joint) - GM2(psi1)| = {w:.3e}")
out['random_defects'] = worst
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_additivity.json'), 'w'), indent=1)
print("DONE")
