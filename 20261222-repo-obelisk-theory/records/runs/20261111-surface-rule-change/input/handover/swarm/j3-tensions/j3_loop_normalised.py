"""j3-tensions: the loop operator in energy-normalised (conserving) form.

Reconciles p01 (bargain matrix G, conservation), p06 (strip-overlap M, threshold), p17 (R1, S7).
Claim checked: with a conserving medium (sum_s K(x,s) <= 1) and return along the same strip
normalised at each patch (Khat(s,y) = K(y,s)/ktilde_s), the round-trip operator is
    T = K diag(rho_s / ktilde_s) K^T      (symmetric, entrywise >= 0)
i.e. p06's M with surface weight w_s = rho_s / ktilde_s and p01's G with Phi_s = c rho_s / ktilde_s.
Its spectral radius is <= max_x k_x * max_s rho_s <= 1, with equality for a lossless medium and
total reflection. With a passive interior return B = R + Gamma (I - R) (columns of Gamma sum <= 1)
the radius stays <= 1. Hence a place gain g must reach 1/radius >= 1 for a pattern to switch on.

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python j3_loop_normalised.py
"""
import numpy as np

rng = np.random.default_rng(20261111)
N = 23  # 276 places, the session lattice

places = [(i, j) for i in range(1, N + 1) for j in range(1, N + 1) if i + j > N]
P = len(places)
S = N  # surface cells k = 0..N-1, heights [k/N, (k+1)/N]


def kernel(gamma=0.0):
    K = np.zeros((P, S))
    for x, (i, j) in enumerate(places):
        d = i + j - N                      # cast length in cells
        cells = range(N - i, j)            # strip heights [1 - r, h]
        for k in cells:
            K[x, k] = np.exp(-gamma * d / N) / d   # uniform footprint, total exp(-gamma d)
    return K


def T_of(K, rho, B=None):
    """round-trip operator place -> arrival -> (split / interior return) -> back to places"""
    kt = K.sum(axis=0)                      # ktilde_s
    lit = kt > 0
    Khat = np.zeros((S, P))
    Khat[lit, :] = (K[:, lit] / kt[lit]).T  # columns of Khat over places sum to 1 on lit patches
    if B is None:
        B = np.diag(rho)
    return Khat.T @ B @ K.T                 # back = T e  (rows: receiving place)


def radius(A):
    return float(np.max(np.abs(np.linalg.eigvals(A))))


print(f"places P = {P}, surface cells S = {S}")
K0 = kernel(0.0)
print("medium budget k_x: min %.6f max %.6f (lossless)" % (K0.sum(1).min(), K0.sum(1).max()))

# 1. symmetry and identity with p06's M and p01's G
rho1 = np.ones(S)
T = T_of(K0, rho1)
kt = K0.sum(axis=0)
M_w = K0 @ np.diag(rho1 / kt) @ K0.T
print("T symmetric: max|T - T^T| = %.2e ; max|T - K diag(rho/kt) K^T| = %.2e"
      % (np.abs(T - T.T).max(), np.abs(T - M_w).max()))
col = T.sum(axis=0)
print("lossless mirror: column sums min %.12f max %.12f ; spectral radius %.12f"
      % (col.min(), col.max(), radius(T)))
ev = np.sort(np.linalg.eigvalsh(T))[::-1]
print("lossless mirror: lambda2/lambda1 = %.5f" % (ev[1] / ev[0]))

# p06 uniform weighting for comparison (w = 1, c = 1, indicator strips): ratio 0.25107
Kind = (K0 > 0).astype(float)
M06 = Kind @ Kind.T / N
e6 = np.sort(np.linalg.eigvalsh(M06))[::-1]
print("p06 uniform M (unnormalised): lambda1 = %.4f (cells) ratio = %.5f" % (e6[0] * N, e6[1] / e6[0]))

# 2. taking in (rho < 1), removal, both
heights = (np.arange(S) + 0.5) / N
cases = {
    "rho = 1, gamma = 0": (np.ones(S), 0.0),
    "rho = 0.5": (0.5 * np.ones(S), 0.0),
    "rho = t (soft near base)": (heights, 0.0),
    "rho = 1 - t (soft near A)": (1 - heights, 0.0),
    "rho = 1, gamma = 1": (np.ones(S), 1.0),
    "rho = 1, gamma = 3": (np.ones(S), 3.0),
}
print("\nswitch-on place gain g* = 1/radius (>= 1 means places must emit more than they get back)")
for name, (rho, g) in cases.items():
    Tc = T_of(kernel(g), rho)
    r = radius(Tc)
    print(f"  {name:28s} radius {r:.6f}   g* {1 / r:.4f}")

# 3. passive interior return between heights: B = R + Gamma (I - R), Gamma column-stochastic
print("\npassive interior return (columns of Gamma sum to 1): radius never above 1")
worst = 0.0
for trial in range(300):
    rho = rng.uniform(0, 1, S)
    G = rng.uniform(0, 1, (S, S)) ** rng.uniform(1, 8)
    G /= G.sum(axis=0, keepdims=True)
    B = np.diag(rho) + G @ np.diag(1 - rho)
    worst = max(worst, radius(T_of(K0, rho, B)))
print("  300 random passive interiors, lossless medium: largest radius %.12f" % worst)
# the 'return everything at half height' interior that maximises p06's uniform-weighting radius
rho = np.zeros(S)
G = np.zeros((S, S)); G[S // 2, :] = 1.0
B = np.diag(rho) + G @ np.diag(1 - rho)
print("  all taken in, all returned at half height: radius %.6f (p06's pi^2/8 drop is an"
      " unnormalised-weighting effect)" % radius(T_of(K0, rho, B)))
# active return (gives back more than taken in, i.e. paid from the store)
G = np.eye(S) * 1.5
B = np.diag(np.zeros(S)) + G
print("  active return 1.5x everywhere (store-paid): radius %.6f -> g* %.4f < 1"
      % (radius(T_of(K0, np.zeros(S), B)), 1 / radius(T_of(K0, np.zeros(S), B))))

# 4. ceiling: with g below g*, iterate e <- g (T e) + f stays bounded; above, linear growth needs supply
T = T_of(K0, 0.8 * np.ones(S))
gstar = 1 / radius(T)
for g in (0.9 * gstar, 1.1 * gstar):
    e = np.ones(P)
    for _ in range(400):
        e = g * (T @ e) + 0.01
    print("  g/g* = %.1f: total emission after 400 rounds %.4e" % (g / gstar, e.sum()))
print("  (g > 1 means each place sends out more than it received: the excess is a supply,"
      " p01 R1b bounds its growth by E(0) + P t)")

# 5. the approved place domain is height < 1 (CURRENT-POSITION.md line 27, quoted by p11): drop the top row j = N
print("\napproved domain (h < 1): drop the 23 places with j = N")
keep = [x for x, (i, j) in enumerate(places) if j < N]
Kk = K0[keep, :]
lit = Kk.sum(axis=0) > 0
print("  places kept %d; surface cells lit %d of %d (top cell, next to A, lit by no place: p11 C2c)"
      % (len(keep), lit.sum(), S))
Kind_k = Kind[keep, :]
Mk = Kind_k @ Kind_k.T
ek = np.sort(np.linalg.eigvalsh(Mk))[::-1]
print("  p06 uniform weighting without the top row: lambda2/lambda1 = %.5f (with it 0.25107)" % (ek[1] / ek[0]))
kt_k = Kk.sum(axis=0)
w = np.zeros(S); w[lit] = 1.0 / kt_k[lit]
Tk = Kk @ np.diag(w) @ Kk.T
ekt = np.sort(np.linalg.eigvalsh(Tk))[::-1]
print("  conserving mirror without the top row: radius %.12f, lambda2/lambda1 = %.5f" % (ekt[0], ekt[1] / ekt[0]))
# irreducibility of the overlap graph without the top row
A = (Mk > 0).astype(int)
reach = np.zeros(len(keep), bool); reach[0] = True
for _ in range(len(keep)):
    reach = reach | (A[reach].sum(axis=0) > 0)
print("  overlap graph connected without the top row: %s" % bool(reach.all()))
