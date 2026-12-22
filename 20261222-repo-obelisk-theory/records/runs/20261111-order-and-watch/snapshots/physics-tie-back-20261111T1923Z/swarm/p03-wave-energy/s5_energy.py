"""S5 and W12 checks: the energy reading of the cone (agent-written, package p03).

Energy reading: a point of the model, as a vector from A, is K = (E, P) with
E = D = 1 - h (depth below A) and P = r (cos theta, sin theta) (across, as a 2-vector).
G(K) = E^2 - |P|^2 (2+1 Minkowski form, light speed 1).  A's cone: E >= |P|.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> s5_energy.py
"""
import numpy as np

rng = np.random.default_rng(1111)
out = []


def say(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    out.append(s)


def G(K):
    K = np.asarray(K, float)
    return K[..., 0] ** 2 - np.sum(K[..., 1:] ** 2, axis=-1)


def null(E, th):
    return np.array([E, E * np.cos(th), E * np.sin(th)])


# 1. two-contribution mass formula
worst = 0.0
for _ in range(10000):
    E1, E2 = rng.uniform(0, 1, 2)
    t1, t2 = rng.uniform(0, 2 * np.pi, 2)
    K = null(E1, t1) + null(E2, t2)
    worst = max(worst, abs(G(K) - 2 * E1 * E2 * (1 - np.cos(t1 - t2))))
say("1. m^2 = 2 E1 E2 (1 - cos alpha): max error over 1e4 random pairs =", f"{worst:.1e}")

# 2. many-member pattern: M^2 = sum_{i<j} 2 Ei Ej (1 - cos(ti - tj)); timelike iff >= 2 directions
worst = 0.0
for _ in range(2000):
    n = rng.integers(2, 9)
    E = rng.uniform(0, 1, n)
    t = rng.uniform(0, 2 * np.pi, n)
    K = sum(null(E[i], t[i]) for i in range(n))
    pair = sum(2 * E[i] * E[j] * (1 - np.cos(t[i] - t[j])) for i in range(n) for j in range(i + 1, n))
    worst = max(worst, abs(G(K) - pair))
same = sum(null(e, 0.7) for e in rng.uniform(0, 1, 6))
say("2. pattern formula, 2000 random patterns of 2-8 members: max error =", f"{worst:.1e}",
    "; six members all in one direction: G(total) =", f"{G(same):.1e}")

# 3. superadditivity (reverse triangle inequality) for future causal vectors
viol = 0
for _ in range(20000):
    def rand_causal():
        E = rng.uniform(0, 1)
        rho = E * rng.uniform(0, 1)
        th = rng.uniform(0, 2 * np.pi)
        return np.array([E, rho * np.cos(th), rho * np.sin(th)])
    a, b = rand_causal(), rand_causal()
    if np.sqrt(max(G(a + b), 0)) + 1e-12 < np.sqrt(max(G(a), 0)) + np.sqrt(max(G(b), 0)):
        viol += 1
say("3. M(K1+K2) >= M(K1)+M(K2) on 2e4 random future causal pairs: violations =", viol)

# 4. every interior point (depth E <= 1) is the total of two surface points with E1 + E2 = E
worst = 0.0
for _ in range(5000):
    E = rng.uniform(0.01, 1)
    rho = E * rng.uniform(0, 0.999)
    th = rng.uniform(0, 2 * np.pi)
    K = np.array([E, rho * np.cos(th), rho * np.sin(th)])
    # symmetric decomposition: E1 = E2 = E/2, directions th +- beta with cos beta = rho/E
    beta = np.arccos(rho / E)
    K2 = null(E / 2, th + beta) + null(E / 2, th - beta)
    worst = max(worst, np.abs(K2 - K).max())
say("4. interior point = sum of two surface points (energies E/2 each): max error =", f"{worst:.1e}")

# 5. Lorentz transitivity on a mass shell: boost K to A's axis, with M preserved
def boost_to_rest(K):
    E, P = K[0], K[1:]
    M = np.sqrt(G(K))
    beta = P / E
    b2 = beta @ beta
    gam = 1 / np.sqrt(1 - b2)
    L = np.eye(3)
    L[0, 0] = gam
    L[0, 1:] = -gam * beta
    L[1:, 0] = -gam * beta
    if b2 > 0:
        L[1:, 1:] = np.eye(2) + (gam - 1) * np.outer(beta, beta) / b2
    return L, M


worst_axis, worst_form = 0.0, 0.0
eta3 = np.diag([1.0, -1.0, -1.0])
for _ in range(2000):
    E = rng.uniform(0.1, 1)
    rho = E * rng.uniform(0, 0.99)
    th = rng.uniform(0, 2 * np.pi)
    K = np.array([E, rho * np.cos(th), rho * np.sin(th)])
    L, M = boost_to_rest(K)
    KK = L @ K
    worst_axis = max(worst_axis, abs(KK[0] - M) + np.abs(KK[1:]).max())
    worst_form = max(worst_form, np.abs(L.T @ eta3 @ L - eta3).max())
say("5. boost of a random interior point onto A's axis: max |boosted - (M,0,0)| =", f"{worst_axis:.1e}",
    "; boost preserves G: max error =", f"{worst_form:.1e}")

# 6. balanced ('cone-like') pattern: a ring of k equal null contributions totals to the axis
for k in (2, 3, 7, 64):
    K = sum(null(0.3, 2 * np.pi * i / k) for i in range(k))
    say(f"6. ring of {k} equal contributions (E=0.3 each): total =", np.round(K, 12),
        "; M =", f"{np.sqrt(G(K)):.6f}", "= E_total" if abs(np.sqrt(G(K)) - K[0]) < 1e-12 else "")

# 7. places are space-like; a place's two landings are null, same direction, energies r and 1-h
worst_s2, worst_gap, n_spacelike = 0.0, 0.0, 0
for _ in range(5000):
    h = rng.uniform(0, 1)
    r = rng.uniform(1 - h + 1e-9, 1)
    th = rng.uniform(0, 2 * np.pi)
    place = np.array([1 - h, r * np.cos(th), r * np.sin(th)])
    n_spacelike += int(G(place) < 0)
    down = null(r, th)            # lands at height 1 - r, depth r, distance r
    across = null(1 - h, th)      # lands at height h, depth 1 - h, distance 1 - h
    d = r + h - 1
    worst_gap = max(worst_gap, abs((down[0] - across[0]) - d))
    s2 = r * r - (1 - h) ** 2     # R13 / WedgeLorentz sep^2
    worst_s2 = max(worst_s2, abs(s2 - (down[0] ** 2 - across[0] ** 2)), abs(s2 - d * (d + 2 * (1 - h))))
    assert abs(G(down + across)) < 1e-12
say("7. 5000 random places: space-like =", n_spacelike, "/ 5000;",
    "E_down - E_across = d: max err", f"{worst_gap:.1e};",
    "s^2 = E_down^2 - E_across^2 = d(d+2D): max err", f"{worst_s2:.1e};",
    "a place's two landings sum to a null vector (asserted)")

# 8. elastic momentum transfer is space-like or null
mx = -np.inf
for _ in range(20000):
    M0 = rng.uniform(0, 1)
    def onshell():
        p = rng.normal(size=2)
        return np.array([np.sqrt(M0 ** 2 + p @ p), *p])
    q = onshell() - onshell()
    mx = max(mx, G(q))
say("8. q = p1 - p3 for equal-mass states (2e4 samples): max G(q) =", f"{mx:.2e}", "(<= 0 means space-like/null)")

# 9. the two quadratic forms on the meridian plane differ by a 45 degree rotation
# eta(v) = 2 v_r v_h (casts null);  G(v) = v_D^2 - v_r^2 = v_h^2 - v_r^2 (surface null)
c, s = np.cos(np.pi / 4), np.sin(np.pi / 4)
worst = 0.0
for _ in range(1000):
    vr, vh = rng.normal(size=2)
    wr, wh = c * vr - s * vh, s * vr + c * vh     # rotate by +45 degrees
    worst = max(worst, abs((wh ** 2 - wr ** 2) - 2 * vr * vh))
say("9. G(R45 v) = eta(v) = 2 v_r v_h on 1000 random vectors: max error =", f"{worst:.1e}")
# the cast arms in G: down (0,-1) and across (-1,0) in (r,h)
say("   G of the down arm direction (v_r,v_h)=(0,-1):", 1.0, "(time-like);",
    "G of the across arm (-1,0):", -1.0, "(space-like); eta of both: 0 (null)")

with open("s5_energy.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
