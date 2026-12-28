"""Retained checks for the cone track canon (tracker #216).

Agent-written 2026-11-13 by the worker session cone-track-canon. Session
783014d6 ran these checks inline and printed them to stdout only, so until now
they survived only in its transcript. They are rerun here with retained
output, with a few added checks marked NEW. Everything is floats or exact
algebra on stated encodings. Nothing here is adopted, and nothing gives a
meaning to anything Will holds.

Run: /Users/will/Developer/obelisk/package/.venv/bin/python -I track_checks.py > track_checks.out
"""
import math
import numpy as np
from scipy.stats import norm

rng = np.random.default_rng(20261113)
out = []


def say(s=""):
    print(s)


def sig(u):
    return 1.0 / (1.0 + np.exp(-u))


def logit(p):
    return np.log(p / (1 - p))


say("# Cone track checks (tracker #216); seed 20261113")
say()

# ---------------------------------------------------------------- polarity
say("## P. The polarity/catuskoti proposal (review of 783014d6, 01:15Z)")

# P1. M0 floor: x = m+ - m-, y = m+ + m- - c0 with m+-, m- >= 0 gives y >= |x| - c0.
c0 = 1.0
m = rng.uniform(0, 10, size=(100000, 2))
x = m[:, 0] - m[:, 1]
y = m[:, 0] + m[:, 1] - c0
viol = int(np.sum(y < np.abs(x) - c0 - 1e-12))
say(f"P1 M0 floor y >= |x| - c0: violations in 100000 samples = {viol}")
say("   so the 270-degree ray (x = 0, y < -c0) is unreachable: 'Is neither' cannot have positive departure under M0.")

# P2. M1 logit-Hadamard chart and its symmetries.
def m1(al, be, link=logit):
    a, b = link(al), link(be)
    return (a - b) / math.sqrt(2), (a + b) / math.sqrt(2)

ab = rng.uniform(0.01, 0.99, size=(20000, 2))
X, Y = m1(ab[:, 0], ab[:, 1])
al_back = sig((Y + X) / math.sqrt(2))
be_back = sig((Y - X) / math.sqrt(2))
inv_err = max(np.max(np.abs(al_back - ab[:, 0])), np.max(np.abs(be_back - ab[:, 1])))
Xt, Yt = m1(ab[:, 1], ab[:, 0])                       # tau: (al, be) -> (be, al)
Xk, Yk = m1(1 - ab[:, 1], 1 - ab[:, 0])               # kappa: -> (1-be, 1-al)
Xr, Yr = m1(1 - ab[:, 1], ab[:, 0])                   # R90: -> (1-be, al)
say(f"P2 M1 inverse max error = {inv_err:.1e}")
say(f"   tau   -> (-x, y):  max error {max(np.max(np.abs(Xt + X)), np.max(np.abs(Yt - Y))):.1e}")
say(f"   kappa -> (x, -y):  max error {max(np.max(np.abs(Xk - X)), np.max(np.abs(Yk + Y))):.1e}")
say(f"   R90   -> (-y, x):  max error {max(np.max(np.abs(Xr + Y)), np.max(np.abs(Yr - X))):.1e}")
above = (ab[:, 0] + ab[:, 1] > 1)
say(f"   'y > 0' agrees with 'al + be > 1' on {int(np.sum(above == (Y > 0)))} of {len(Y)} samples")

# P3. The link is arbitrary: artanh is half of logit; probit moves angles.
p = np.linspace(0.01, 0.99, 99)
say(f"P3 max |artanh(2p-1) - logit(p)/2| = {np.max(np.abs(np.arctanh(2*p-1) - logit(p)/2)):.1e}")
for name, link in (("logit", logit), ("probit", norm.ppf)):
    xx, yy = m1(0.9, 0.6, link)
    say(f"   point (0.9, 0.6) under {name}: angle {math.degrees(math.atan2(yy, xx)):.2f} deg")
# the base-rim point on the 0-degree ray (x = 1, y = 0) back in channel terms
for name, inv in (("logit", lambda u: sig(u)),
                  ("artanh", lambda u: (np.tanh(u) + 1) / 2),
                  ("probit", norm.cdf)):
    a = 1 / math.sqrt(2)
    say(f"   base-rim 'Is' point (x=1, y=0) under {name}: (al, be) = ({float(inv(a)):.2f}, {float(inv(-a)):.2f})")

# P4. Radiality: quadratic forms invariant under the symmetry groups.
def invariant_forms(mats):
    # symmetric 2x2 Q = [[q0, q1], [q1, q2]]; impose M^T Q M = Q for each M
    rows = []
    basis = [np.array([[1, 0], [0, 0]]), np.array([[0, 1], [1, 0]]), np.array([[0, 0], [0, 1]])]
    for M in mats:
        for (i, j) in ((0, 0), (0, 1), (1, 1)):
            rows.append([(M.T @ B @ M - B)[i, j] for B in basis])
    A = np.array(rows, dtype=float)
    return 3 - np.linalg.matrix_rank(A)

tau = np.array([[-1, 0], [0, 1]])
kap = np.array([[1, 0], [0, -1]])
r90 = np.array([[0, -1], [1, 0]])
say(f"P4 dimension of invariant quadratic forms: under tau = {invariant_forms([tau])}, "
    f"under tau and kappa (four-element group) = {invariant_forms([tau, kap])}, "
    f"with the quarter-turn added (eight-element square group) = {invariant_forms([tau, kap, r90])}")
Q = np.diag([1.0, 4.0])
say(f"   diag(1,4) invariant under tau and kappa: {all(np.allclose(M.T @ Q @ M, Q) for M in (tau, kap))}; "
    f"under the quarter-turn: {np.allclose(r90.T @ Q @ r90, Q)}")
say("   so the proposal's radiality lemma (four-element group gives one scale) is false as stated; equal scaling needs the square group.")

# P5. Fixed points: tau alone fixes a line; tau and kappa fix only the centre.
say("P5 fixed set of tau = the line x = 0 (shifts of y commute with tau); fixed set of tau and kappa = {(0,0)} only")

# P6. Circulation toy: each channel relaxes on its own; rates may differ by channel and by direction.
def switch(a0, b0, a1, b1, ka, kb, T=40.0, n=4000):
    t = np.linspace(0, T, n)
    a = a1 + (a0 - a1) * np.exp(-ka * t)
    b = b1 + (b0 - b1) * np.exp(-kb * t)
    return a - b, a + b - 1.0   # linear chart centred at the neutral point

def winding(xs, ys):
    ang = np.unwrap(np.arctan2(ys, xs))
    return (ang[-1] - ang[0]) / (2 * math.pi)

cases = {
    "rise faster than decay, same for both channels": (lambda up: 2.0 if up else 1.0, lambda up: 2.0 if up else 1.0),
    "decay faster than rise, same for both channels": (lambda up: 1.0 if up else 2.0, lambda up: 1.0 if up else 2.0),
    "Isn't-channel fast, Is-channel slow": (lambda up: 1.0, lambda up: 3.0),
}
for name, (ka, kb) in cases.items():
    x1, y1 = switch(1, 0, 0, 1, ka(False), kb(True))      # there: Is -> Isn't (a falls, b rises)
    x2, y2 = switch(0, 1, 1, 0, ka(True), kb(False))      # back: Isn't -> Is
    xs = np.concatenate([x1, x2]); ys = np.concatenate([y1, y2])
    side1 = "upper" if np.mean(y1[1:-1]) > 0 else "lower"
    side2 = "upper" if np.mean(y2[1:-1]) > 0 else "lower"
    say(f"P6 {name}: there {side1}, back {side2}, net turns {winding(xs, ys):+.2f}")
x1, y1 = switch(1, 0, 0, 1, 1.0, 1.0)
say(f"   rise = decay: path passes through the centre (max |y| = {np.max(np.abs(y1)):.1e}); winding undefined")
say("   so circulation round the centre needs Is and Isn't to behave differently (reversal asymmetry).")
say("P7 #194 builder/opposer cycle as a flicker between Is and Is both (14 to 72 degrees): NOT re-run here (needs the #194 package model); transcript only.")
say()

# ------------------------------------------------------- three-outcome picture
say("## Q. The three-outcome picture (783014d6, 01:42Z to 02:44Z)")

def point(rho):
    return rho[0, 0].real - rho[1, 1].real, 2 * rho[0, 1].real, rho[2, 2].real

def rand_state(complex_=False, pure=False):
    if pure:
        v = rng.normal(size=3) + (1j * rng.normal(size=3) if complex_ else 0)
        v = v / np.linalg.norm(v)
        return np.outer(v, v.conj())
    k = rng.integers(1, 4)
    G = rng.normal(size=(3, k)) + (1j * rng.normal(size=(3, k)) if complex_ else 0)
    R = G @ G.conj().T
    return R / np.trace(R).real

N = 50000
worst = -1e9
for _ in range(N):
    x_, y_, h_ = point(rand_state())
    worst = max(worst, math.hypot(x_, y_) - (1 - h_))
say(f"Q1 real tables: max departure over {N} random states = {worst:.1e} (<= 0 means all in the cone)")
dev = max(abs(math.hypot(*point(r)[:2]) - (1 - point(r)[2])) for r in (rand_state(pure=True) for _ in range(5000)))
say(f"Q2 real pure tables on the surface: max |r - (1 - h)| = {dev:.1e}")
diag_y = max(abs(point(np.diag(rng.dirichlet([1, 1, 1])))[1]) for _ in range(1000))
say(f"Q3 tables with no superposition (diagonal): max |second horizontal coordinate| = {diag_y:.1e} (the flat triangle)")
# departure = -2 * smallest eigenvalue of the is/isn't block, for points outside
errs = []
for _ in range(5000):
    h_ = rng.uniform(0, 0.99); th = rng.uniform(0, 2*math.pi); r_ = (1 - h_) + rng.uniform(0, 2)
    x_, y_ = r_ * math.cos(th), r_ * math.sin(th)
    B = np.array([[(1 - h_ + x_) / 2, y_ / 2], [y_ / 2, (1 - h_ - x_) / 2]])
    errs.append(abs(-2 * np.linalg.eigvalsh(B)[0] - (r_ - (1 - h_))))
say(f"Q4 departure = -2 x smallest eigenvalue of the is/isn't block: max error {max(errs):.1e}")
# NEW: complex tables land in the same cone; the cone alone does not force real numbers
worst_c = -1e9; inside_pure = 0
for _ in range(N):
    x_, y_, h_ = point(rand_state(complex_=True))
    worst_c = max(worst_c, math.hypot(x_, y_) - (1 - h_))
for _ in range(5000):
    x_, y_, h_ = point(rand_state(complex_=True, pure=True))
    if (1 - h_) - math.hypot(x_, y_) > 1e-9:
        inside_pure += 1
say(f"Q5 NEW complex tables with (rho00 - rho11, 2 Re rho01, rho22): max departure over {N} = {worst_c:.1e}; "
    f"pure complex tables strictly inside the cone: {inside_pure} of 5000")
say("   so the round cone is also the shadow of complex tables (dropping Im rho01). Real-only is a property of the")
say("   encoding (ConeStateSpace uses real matrices), not something the cone's shape forces. Pure complex tables")
say("   land inside, so a faithful picture with complex phases needs a third horizontal coordinate (2 Im rho01).")
# Self-duality angle: min pairing of cone points (depth <= 1) at half-angle theta
for deg in (30, 45, 60, 63.4349):
    t = math.tan(math.radians(deg))
    # extreme points: (r = t*D, D) with D in {0,1}, opposite directions on the rim
    minpair = 1 * 1 + (t * 1) * (t * 1) * math.cos(math.pi)
    say(f"Q6 half-angle {deg:.4g} deg: pairing x.x' + D.D' of two opposite rim points at depth D = 1 = {minpair:+.3f}")
say("   (the least pairing over the whole cone is min(0, this): the apex pairs to 0 with everything)")
say("   negative exactly when the half-angle exceeds 45 deg; below 45 deg the dual is wider than the cone (tests outside it).")
say("   783014d6 said 'at about 63 deg the pairing drops as low as -2.5'; at 63.43 deg (slope 2) the least value is -3 (it is -2.5 at about 61.9 deg).")
# A's test: chance of 'is' = rho00 = (D + x)/2 = half the pairing with the base-rim point in A's direction
e = max(abs(r[0, 0] - ((1 - point(r)[2]) + point(r)[0]) / 2) for r in (rand_state() for _ in range(2000)))
say(f"Q7 chance of 'is' = (depth + position along A's direction)/2, i.e. half the pairing measured from A with (1, depth 1): max error {e:.1e}")
say("   this is the pairing that W-091 took out of the theory; W-103 (Head branch) sets W-091 aside for self-duality only.")
say()

# ------------------------------------------------------------ mirror volume
say("## M. The 45-degree mirror and the room round the axis (NEW)")
# region where both arms land, outside: {D <= r <= 1, 0 <= D <= 1}; mirror image inside: {r <= D <= 1}
vol_out = 1/3   # integral over D<=r<=1 of r dr dD = integral_0^1 r * r dr
vol_in = 1/6    # integral over 0<=r<=D<=1 of r dr dD = integral_0^1 D^2/2 dD
gr = np.linspace(0, 1, 2001); R, D = np.meshgrid(gr, gr)
cell = (gr[1] - gr[0]) ** 2
num_out = float(np.sum(R * (D <= R)) * cell); num_in = float(np.sum(R * (R <= D)) * cell)
say(f"M1 flat-slice areas: both 1/2 (the mirror keeps areas in one slice)")
say(f"   room round the axis (weight r): outside part {vol_out:.4f} (grid {num_out:.4f}), its mirror image inside {vol_in:.4f} (grid {num_in:.4f})")
say("   so the swap r <-> D keeps lengths in one slice but halves the room when the slice is turned round the axis;")
say("   RESULTS finding 7 reads this (agent-written) as the root of the ring runs' hidden information at 45 deg; the computation here shows only the volumes.")

# ------------------------------------------------ complex tables, one dimension up (NEW, tracker #216 correction)
say()
say("## Q8. Complex three-outcome tables with the third horizontal coordinate (NEW)")
def point4(rho):
    return (rho[0, 0].real - rho[1, 1].real, 2 * rho[0, 1].real, 2 * rho[0, 1].imag, rho[2, 2].real)
worst4 = -1e9; dev4 = 0.0; errs4 = []
for _ in range(N):
    x_, y_, w_, h_ = point4(rand_state(complex_=True))
    worst4 = max(worst4, math.sqrt(x_*x_ + y_*y_ + w_*w_) - (1 - h_))
for _ in range(5000):
    x_, y_, w_, h_ = point4(rand_state(complex_=True, pure=True))
    dev4 = max(dev4, abs(math.sqrt(x_*x_ + y_*y_ + w_*w_) - (1 - h_)))
for _ in range(5000):
    h_ = rng.uniform(0, 0.99); v = rng.normal(size=3); v /= np.linalg.norm(v); r_ = (1 - h_) + rng.uniform(0, 2)
    x_, y_, w_ = r_ * v
    B = np.array([[(1 - h_ + x_) / 2, (y_ - 1j * w_) / 2], [(y_ + 1j * w_) / 2, (1 - h_ - x_) / 2]])
    errs4.append(abs(-2 * np.linalg.eigvalsh(B)[0] - (r_ - (1 - h_))))
say(f"Q8 complex tables, point (rho00-rho11, 2Re rho01, 2Im rho01, rho22): max departure over {N} = {worst4:.1e}; "
    f"pure tables on the surface: max |r - (1-h)| = {dev4:.1e}; departure = -2 x smallest eigenvalue: max error {max(errs4):.1e}")
# self-duality of the complex is/isn't block cone under the trace pairing: <X,Y> = Tr(XY) >= 0 for all PSD X, Y
mins = []
for _ in range(20000):
    a = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)); b = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    X = a @ a.conj().T; Y = b @ b.conj().T
    mins.append(np.trace(X @ Y).real)
say(f"   trace pairing of random PSD 2x2 complex blocks: least value {min(mins):.2e} (never negative: the cone lies in its dual)")
# converse: every Hermitian block outside the cone pairs negatively with some cone point (so the dual lies in the cone)
bad = 0
for _ in range(5000):
    v = rng.normal(size=3); v /= np.linalg.norm(v); t0 = rng.uniform(0, 1); r0 = t0 + rng.uniform(1e-3, 1)
    Y = np.array([[t0 + r0*v[0], r0*(v[1] - 1j*v[2])], [r0*(v[1] + 1j*v[2]), t0 - r0*v[0]]])   # outside: |r| > t
    lam, U = np.linalg.eigh(Y); u = U[:, 0]; X = np.outer(u, u.conj())                         # a cone point (rank one)
    if np.trace(X @ Y).real >= 0: bad += 1
say(f"   converse: points outside the block cone that pair non-negatively with every cone point tried: {bad} of 5000 (sampled, not proved: consistent with the dual lying in the cone, i.e. self-dual)")
# slice and shadow, computed
sl = 0.0; sh = -1e9
for _ in range(5000):
    rho = rand_state(complex_=True)
    x_, y_, w_, h_ = point4(rho)
    sh = max(sh, math.hypot(x_, y_) - (1 - h_))               # shadow: drop Im rho01, stays in the drawn cone
    re = rho.real.copy(); x2, y2, w2, h2 = point4(re + 0j)
    sl = max(sl, abs(w2))                                       # real tables lie on the slice Im rho01 = 0
say(f"   shadow: dropping Im rho01 keeps every complex table in the drawn cone (max departure {sh:.1e}); slice: real tables have Im rho01 = {sl:.1e}")
