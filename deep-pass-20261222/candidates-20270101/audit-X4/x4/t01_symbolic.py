"""X4 t01: symbolic checks (sympy) of the algebraic identities in Theorem M, steps 1, 3, 4,
and of the link between Theorem M's one-mode choice and paper 03's equivalent block.
Referee's own code. Nothing from the session's scripts is imported."""
import sympy as sp

J = sp.Matrix([[0, 1], [-1, 0]])
I2 = sp.eye(2)

def herm(M):
    return M.conjugate().T

ok = True
def check(name, expr):
    global ok
    z = sp.simplify(expr)
    good = (z == sp.zeros(*z.shape)) if hasattr(z, 'shape') else (z == 0)
    ok &= bool(good)
    print(f'{name}: {"exact" if good else "FAILS: " + str(z)}')

# ---- identity M^T J M = det(M) J for a general real 2x2 matrix
m11, m12, m21, m22 = sp.symbols('m11 m12 m21 m22', real=True)
M = sp.Matrix([[m11, m12], [m21, m22]])
check('M^T J M = det(M) J', M.T * J * M - M.det() * J)

# ---- step 1: same K, for P symmetric positive definite written as P = R^2, R symmetric
p11, p22 = sp.symbols('p11 p22', positive=True)
p12, b = sp.symbols('p12 b', real=True)
r11, r12, r22 = sp.symbols('r11 r12 r22', real=True)
R = sp.Matrix([[r11, r12], [r12, r22]])          # R = P^(1/2), symmetric, det R > 0
P = R * R
detP = P.det()
sq = R.det()                                      # sqrt(det P) when det R > 0
tau = b / sq
Y1 = sp.sqrt(1 + tau**2) * R
X1 = tau * J
K1 = Y1.T * (I2 - X1).inv() * Y1
check('step 1: K1 - (P + bJ)', (K1 - (P + b * J)).applyfunc(sp.simplify))

# ---- step 3: c(N) = lam(N) N = N + 2 (beta J)^T conj(N)^{-1} (beta J), N = Q + i beta J Hermitian
q11, q12, q22, beta = sp.symbols('q11 q12 q22 beta', real=True)
Q = sp.Matrix([[q11, q12], [q12, q22]])
N = Q + sp.I * beta * J
detN = sp.simplify(N.det())
check('det N = det Q - beta^2', detN - (Q.det() - beta**2))
lam = (Q.det() + beta**2) / (Q.det() - beta**2)
Nbar = N.conjugate()
check('conj(N)^{-1} = J N J^T / det N', (Nbar.inv() - J * N * J.T / detN).applyfunc(sp.simplify))
check('lam N - (N + 2 (bJ)^T conj(N)^{-1} (bJ))',
      (lam * N - (N + 2 * (beta * J).T * Nbar.inv() * (beta * J))).applyfunc(sp.simplify))

# ---- step 4: block k, lam(N_k) = (1+t^2)/(1-t^2) when det Y_k != 0; block contribution to calG
t = sp.symbols('t', real=True)
y11, y12, y21, y22 = sp.symbols('y11 y12 y21 y22', real=True)
Yk = sp.Matrix([[y11, y12], [y21, y22]])
Nk = Yk.T * (I2 - sp.I * t * J) * Yk / (1 + t**2)
Qk = Nk.applyfunc(sp.re)
bk = sp.im(Nk[0, 1])
lamk = sp.simplify((Qk.det() + bk**2) / (Qk.det() - bk**2))
check('lam(N_k) - (1+t^2)/(1-t^2)', sp.simplify(lamk - (1 + t**2) / (1 - t**2)))
Gk = Yk.T * (I2 + sp.I * t * J).inv() * Yk
check('Y_k^T (I + i t J)^{-1} Y_k - (1+t^2)/(1-t^2) N_k',
      (Gk - (1 + t**2) / (1 - t**2) * Nk).applyfunc(sp.simplify))
# 1x... the Kbar contribution: Y_k^T (I - i t J)(I - X^2)^{-1} Y_k with X = tJ, I - X^2 = (1+t^2) I
check('conj of Y_k^T (I + i tJ)(I - (tJ)^2)^{-1} Y_k equals N_k',
      ((Yk.T * (I2 + sp.I * t * J) * (I2 - (t * J) ** 2).inv() * Yk).conjugate() - Nk).applyfunc(sp.simplify))

# ---- one-mode block: N_1 = P - i b J = conj(calK), calG_1 = c(conj calK)
N1 = Y1.T * (I2 - sp.I * tau * J) * Y1 / (1 + tau**2)
check('N_1 - (P - i b J)', (N1 - (P - sp.I * b * J)).applyfunc(sp.simplify))
G1 = Y1.T * (I2 + sp.I * X1.applyfunc(lambda e: e)).inv() * Y1  # X1 = tau J -> I + i tau J
G1 = Y1.T * (I2 + sp.I * tau * J).inv() * Y1
Kbar = P - sp.I * b * J
lamK = (detP + b**2) / (detP - b**2)
check('calG_1 - lam(conj calK) conj calK', (G1 - lamK * Kbar).applyfunc(sp.simplify))

# ---- paper 03's M_eq = 2 S (S - iJp)^{-1} S - (S + iJp) with S = P, Jp = -b J (paper's K = K^T)
S = P
Jp = -b * J
Meq = 2 * S * (S - sp.I * Jp).inv() * S - (S + sp.I * Jp)
check("paper 03 M_eq - calG_1", (Meq - G1).applyfunc(sp.simplify))
# paper's MinOneReduction: a_eq = -j / sqrt(l1 l2), j = coefficient of J in the paper's antisymmetric part
# here paper's antisymmetric part = Jp = -b J, so j = -b and a_eq = b / sqrt(det P) = tau
print('paper 03 a_eq = -j/sqrt(det S) with j = -b  ->  a_eq = b/sqrt(det P) = tau (same one-mode X1)')
# paper's GAB_eq = (1 - GAA_eq^2)^(1/2) S^(1/2) = sqrt(1 + tau^2) P^(1/2) = Y1
check('paper 03 GAA_eq = -S^(-1/2) Jp S^(-1/2) equals tau J', (-(R.inv() * Jp * R.inv()) - tau * J).applyfunc(sp.simplify))

# ---- the Hermitian Schur complement of I + i Gamma (signs)
x = sp.symbols('x', real=True)
w = sp.symbols('w', real=True)
a11, a12, a21, a22 = sp.symbols('a11 a12 a21 a22', real=True)
Yg = sp.Matrix([[a11, a12], [a21, a22]])
Gam = sp.BlockMatrix([[x * J, Yg], [-Yg.T, w * J]]).as_explicit()
H = sp.eye(4) + sp.I * Gam
A_ = H[:2, :2]; B_ = H[:2, 2:]; C_ = H[2:, :2]; D_ = H[2:, 2:]
schur = D_ - C_ * A_.inv() * B_
check('Schur complement of I + iGamma = I + iW - Y^T (I + iX)^{-1} Y',
      (schur - (I2 + sp.I * w * J - Yg.T * (I2 + sp.I * x * J).inv() * Yg)).applyfunc(sp.simplify))

print('ALL SYMBOLIC CHECKS EXACT' if ok else 'SOME SYMBOLIC CHECK FAILED')
