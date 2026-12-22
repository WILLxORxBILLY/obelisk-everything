"""p01-surface-rule: the energy ledger, the section-3 bargain, and its conserving version.

Run:  cd <this folder> && PYTHONDONTWRITEBYTECODE=1 \
      /Users/will/Developer/obelisk/package/.venv/bin/python ledger.py > ledger_out.txt

Everything is one direction theta (two places share surface only within one theta, S3),
so a (r, h) half-plane outside the cone r = 1 - h.

Lattice: spacing D = 1/N. A place is (i, m): height h = i*D, cast length d = m*D (m >= 1),
so r = 1 - h + d. Its down arm lands at height h - d, its across arm at height h.
Surface patch j covers heights [j*D, (j+1)*D), j = 0..N-1. Place (i, m) lights patches
j = i-m .. i-1 (m patches). Only places whose down arm lands on the cone (i - m >= 0) and
whose height is below A (i <= N-1) are kept; places whose down arm would pass below the
base are a separate case that is not legislated here (brief, rule 8) and are simply
left out of this example.

Medium (S6a, removal): K[x, s] = footprint * exp(-gamma d), footprint uniform over the
strip, so k_x = sum_s K[x, s] = exp(-gamma d_x) <= 1.
"""
import numpy as np

np.set_printoptions(precision=5, suppress=False, linewidth=120)


def build(N=12, gamma=1.0):
    D = 1.0 / N
    places = [(i, m) for i in range(1, N) for m in range(1, N) if i - m >= 0]
    X, S = len(places), N
    K = np.zeros((X, S))
    d = np.zeros(X)
    for a, (i, m) in enumerate(places):
        d[a] = m * D
        for j in range(i - m, i):
            K[a, j] = (1.0 / m) * np.exp(-gamma * d[a])
    return places, K, d


# ---------------------------------------------------------------------------
# Part A. The section-3 bargain as written: du/dt = -c u + G u - T (ln u + 1),
#         G = K^T diag(Phi) K.  (Here K is used place x surface, so G = K diag(Phi) K^T.)
# ---------------------------------------------------------------------------
def bargain_rhs(u, K, Phi, c, T):
    I = K.T @ u
    return -c * u + K @ (Phi * I) - T * (np.log(u) + 1.0)


def rk4(f, y0, dt, n, record_every=1):
    y = y0.copy()
    out = [(0.0, y.copy())]
    for k in range(1, n + 1):
        k1 = f(y); k2 = f(y + 0.5 * dt * k1); k3 = f(y + 0.5 * dt * k2); k4 = f(y + dt * k3)
        y = y + dt / 6.0 * (k1 + 2 * k2 + 2 * k3 + k4)
        if not np.all(np.isfinite(y)):
            out.append((k * dt, y.copy()))
            break
        if k % record_every == 0:
            out.append((k * dt, y.copy()))
    return out


def part_A():
    print("=" * 90)
    print("PART A. Section-3 bargain as written, and with conserving coefficients")
    places, K, d = build(N=12, gamma=1.0)
    X, S = K.shape
    k_s = K.sum(axis=0)              # sum over places reaching patch s
    k_x = K.sum(axis=1)              # what fraction of a place's cast arrives at all
    c, T = 1.0, 0.05
    print(f"patches never lit (k_s = 0): {np.where(k_s == 0)[0].tolist()}")
    print(f"places X={X}, patches S={S}, k_x in [{k_x.min():.4f}, {k_x.max():.4f}]")

    def lam(Phi):
        G = K @ np.diag(Phi) @ K.T
        return np.linalg.eigvalsh(G).max(), G

    # threshold value of a uniform Phi
    lam1, _ = lam(np.ones(S))
    phi_star = c / lam1
    print(f"lambda_max(G) at Phi=1: {lam1:.5f}; uniform threshold Phi* = c/lambda = {phi_star:.4f}")
    u0 = np.full(X, 0.5)
    for label, phi in [("below threshold, Phi = 0.8 Phi*", 0.8 * phi_star),
                       ("above threshold, Phi = 1.5 Phi*", 1.5 * phi_star)]:
        Phi = np.full(S, phi)
        L, _ = lam(Phi)
        traj = rk4(lambda u: bargain_rhs(u, K, Phi, c, T), u0, 0.01, 6000, 1000)
        print(f"\n  {label}: lambda_max(G) - c = {L - c:+.4f}")
        for t, u in traj:
            print(f"    t={t:6.1f}  sum u = {u.sum():.6e}  max u = {u.max():.6e}")
        # measured growth rate over last two records
        if L > c:
            (t1, u1), (t2, u2) = traj[-2], traj[-1]
            rate = np.log(u2.sum() / u1.sum()) / (t2 - t1)
            print(f"    measured growth rate of sum u over last interval: {rate:.4f} "
                  f"(predicted asymptote lambda_max - c = {L - c:.4f})")
        # what reflectivity the bargain implies: rho_s = k_s Phi_s / c
        rho_impl = k_s * Phi / c
        print(f"    implied reflectivity rho_s = k_s Phi_s / c: max = {rho_impl.max():.4f}")

    # Conserving coefficients: clip the implied reflectivity at 1, i.e. Phi_s <= c / k_s.
    print("\n  Conserving version: Phi_s replaced by min(Phi_s, c/k_s)  (rho_s <= 1)")
    for mult in [1.5, 10.0, 1000.0]:
        cap = np.where(k_s > 0, c / np.where(k_s > 0, k_s, 1.0), 0.0)  # patch never lit: Phi irrelevant
        Phi = np.minimum(np.full(S, mult * phi_star), cap)
        L, G = lam(Phi)
        colsum = G.sum(axis=0).max()
        traj = rk4(lambda u: bargain_rhs(u, K, Phi, c, T), u0, 0.01, 6000, 2000)
        print(f"    asked Phi = {mult:7.1f} Phi*: lambda_max(G) = {L:.5f} <= c = {c};"
              f" max column sum of G = {colsum:.5f};"
              f" sum u at t=0,20,40,60: " + ", ".join(f"{u.sum():.4f}" for _, u in traj))
    # edge case: lossless medium, rho = 1 everywhere: lambda_max reaches c exactly
    Kl = (K > 0) * K / K.sum(axis=1, keepdims=True)   # gamma = 0: k_x = 1
    ks = Kl.sum(axis=0)
    G = Kl @ np.diag(np.where(ks > 0, c / np.where(ks > 0, ks, 1.0), 0.0)) @ Kl.T
    print(f"\n  Edge case gamma = 0, rho_s = 1 everywhere: lambda_max(G) = "
          f"{np.linalg.eigvalsh(G).max():.12f} (marginal, = c)")


# ---------------------------------------------------------------------------
# Part B. The full ledger: places, medium, surface, interior.
# ---------------------------------------------------------------------------
def ledger_run(K, khat, T_end, dt, kappa, rho_fn, phi_fn, P, sigma0, u0,
               place_loss=0.0, interior_loss=0.0, record=10):
    """Forward Euler written as transfers, so the ledger closes to rounding.
    State: u (places, energy), sigma (structure beneath each patch, energy).
    Per step:
      e_x   = kappa u_x                     emission (debited from the place)
      I_s   = sum_x K[x,s] e_x              arriving at patch s
      L_med = sum_x (1 - k_x) e_x           lost in the medium on the way in
      R_s   = rho_s I_s, A_s = (1-rho_s) I_s   surface rule (S2)
      F_s   = phi_s                         interior's own emission through patch s
      back_x = sum_s khat[s,x] (R_s + F_s)  returned to places
      L_ret = sum_s (1 - sum_x khat[s,x]) (R_s + F_s)
      du = P - e + back - place_loss*u ;  dsigma = A - F - interior_loss*sigma
    """
    u, sg = u0.copy(), sigma0.copy()
    kx = K.sum(axis=1)
    kh = khat.sum(axis=1)
    E0 = u.sum() + sg.sum()
    supplied = lost = 0.0
    rows = []
    n = int(round(T_end / dt))
    maxres = 0.0
    for step in range(n + 1):
        e = kappa * u
        I = K.T @ e
        rho = rho_fn(sg, I)
        assert np.all((rho >= 0) & (rho <= 1))
        R = rho * I
        A = I - R
        F = phi_fn(sg, I)
        back = khat.T @ (R + F)
        L = ((1 - kx) * e).sum() + ((1 - kh) * (R + F)).sum() \
            + place_loss * u.sum() + interior_loss * sg.sum()
        if step % record == 0:
            E = u.sum() + sg.sum()
            res = E - (E0 + supplied - lost)
            maxres = max(maxres, abs(res))
            rows.append((step * dt, E, u.max(), sg.max(), rho.min(), rho.max(), res))
        if step == n:
            break
        u = u + dt * (P - e + back - place_loss * u)
        sg = sg + dt * (A - F - interior_loss * sg)
        assert u.min() >= -1e-12 and sg.min() >= -1e-12, "positivity lost: reduce dt"
        supplied += dt * P.sum()
        lost += dt * L
    return rows, maxres


def print_rows(rows, every=1):
    print(f"    {'t':>7} {'E=sum u+sum sigma':>18} {'max u':>11} {'max sigma':>11}"
          f" {'rho min':>8} {'rho max':>8} {'ledger residual':>16}")
    for r in rows[::every]:
        print(f"    {r[0]:7.1f} {r[1]:18.6f} {r[2]:11.5f} {r[3]:11.5f} {r[4]:8.4f} {r[5]:8.4f} {r[6]:16.3e}")


def part_B():
    print("\n" + "=" * 90)
    print("PART B. The full ledger (places, medium, surface, interior)")
    places, K, d = build(N=12, gamma=1.0)
    X, S = K.shape
    # return along the same strip, with the same attenuation (reciprocal medium)
    share = (K > 0) / np.maximum((K > 0).sum(axis=0, keepdims=True), 1)   # split patch output over places lighting it
    att = np.exp(-1.0 * d)[:, None]
    khat = (share * att).T          # S x X, row sums <= exp(-gamma d_min) < 1
    kappa = 1.0
    sigma_half = 1.0
    rho_struct = lambda sg, I: sg / (sg + sigma_half)          # candidate: rho set by structure (R2)
    rho_coop = lambda sg, I: (sg / (sg + sigma_half)) * (I / (I + 0.05))  # structure x shared excitement
    phi_lin = lambda sg, I: 0.2 * sg                            # interior radiates in proportion to its store
    phi_stim = lambda sg, I: np.minimum(5.0 * I * sg / (sg + 0.01), 0.9 * sg / 0.01)  # stimulated release, paid from store

    rng = np.random.default_rng(1)
    u0 = rng.uniform(0.2, 1.0, X)
    sg0 = np.full(S, 0.5)
    P0 = np.zeros(X)

    print("\n  B1. Closed system (no supply), rho = sigma/(sigma+1), interior field 0.2 sigma:")
    rows, mr = ledger_run(K, khat, 40.0, 0.01, kappa, rho_struct, phi_lin, P0, sg0, u0, record=500)
    print_rows(rows); print(f"    max |ledger residual| = {mr:.2e}; E nonincreasing: "
                            f"{all(rows[k+1][1] <= rows[k][1] + 1e-12 for k in range(len(rows)-1))}")

    print("\n  B2. Closed system, cooperative reflectivity rho = [sigma/(sigma+1)] [I/(I+0.05)]:")
    rows, mr = ledger_run(K, khat, 40.0, 0.01, kappa, rho_coop, phi_lin, P0, sg0, u0, record=500)
    print_rows(rows); print(f"    max |ledger residual| = {mr:.2e}")

    print("\n  B3. Closed system, stimulated release (interior output 5 I sigma/(sigma+0.01), paid from store), "
          "large initial store sigma = 20:")
    rows, mr = ledger_run(K, khat, 40.0, 0.001, kappa, rho_struct, phi_stim, P0, np.full(S, 20.0), u0, record=5000)
    print_rows(rows); print(f"    max |ledger residual| = {mr:.2e}; bound E(0) = {rows[0][1]:.4f}")

    # Driven: constant supply to the farthest places, total P_bar
    far = np.array([m for (i, m) in places]) == max(m for (i, m) in places)
    P = np.where(far, 1.0, 0.0)
    P = P / P.sum() * 2.0
    Pbar = P.sum()
    lam_med = 1 - np.exp(-1.0 * d.min())       # min fraction lost per medium transit
    delta = lam_med * min(kappa, 0.2)
    print(f"\n  B4. Driven, supply P_bar = {Pbar} on the farthest places, medium loss per transit >= "
          f"{lam_med:.4f}; predicted uniform bound max(E0, P_bar/delta) with delta = lambda*min(kappa, phi) = {delta:.4f}"
          f" -> {max(u0.sum()+sg0.sum(), Pbar/delta):.3f}")
    rows, mr = ledger_run(K, khat, 400.0, 0.01, kappa, rho_struct, phi_lin, P, sg0, u0, record=5000)
    print_rows(rows); print(f"    max |ledger residual| = {mr:.2e}")

    print("\n  B5. Driven, but the interior never radiates (phi = 0) and has no loss: structure grows "
          "without bound, linearly (the extra assumption is needed):")
    rows, mr = ledger_run(K, khat, 400.0, 0.01, kappa, rho_struct, lambda sg, I: 0 * sg, P, sg0, u0, record=5000)
    print_rows(rows)
    (t1, E1), (t2, E2) = (rows[-2][0], rows[-2][1]), (rows[-1][0], rows[-1][1])
    print(f"    late slope dE/dt = {(E2 - E1) / (t2 - t1):.4f} (<= P_bar = {Pbar}); max u stays bounded: "
          f"{rows[-1][2]:.4f}")

    print("\n  B6. Counterexample to 'S2 alone suffices': surface conserves (rho <= 1) but the medium "
          "creates energy (k_x = 1.5):")
    K2 = (K > 0) / (K > 0).sum(axis=1, keepdims=True) * 1.5
    khat2 = ((K2 > 0) / np.maximum((K2 > 0).sum(axis=0, keepdims=True), 1)).T
    rows, mr = ledger_run(K2, khat2, 10.0, 0.001, kappa, lambda sg, I: np.ones_like(sg) * 0.99,
                          lambda sg, I: 0 * sg, P0, sg0, u0, record=2000)
    print(f"    {'t':>7} {'sum u + sum sigma':>18}")
    for r in rows:
        print(f"    {r[0]:7.1f} {r[1]:18.6e}")


# ---------------------------------------------------------------------------
# Part C. Section 3(d) 'caught ~ area / departure^2' against the medium budget.
# ---------------------------------------------------------------------------
def part_C():
    print("\n" + "=" * 90)
    print("PART C. Section 3(d): caught fraction ~ area/d^2 can exceed 1; solid-angle fraction cannot")
    # a disc of radius a seen face-on from distance d: exact solid-angle fraction of the full sphere
    a = 0.05
    for dd in [0.5, 0.1, 0.05, 0.02, 0.01, 0.001]:
        naive = (np.pi * a**2) / (4 * np.pi * dd**2)
        exact = 0.5 * (1 - dd / np.sqrt(dd**2 + a**2))
        print(f"    d = {dd:6.3f}: area/(4 pi d^2) = {naive:10.4f}   exact solid-angle fraction = {exact:.4f}")


if __name__ == "__main__":
    part_A()
    part_B()
    part_C()
