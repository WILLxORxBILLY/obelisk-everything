"""p09 cone2d: the burn on an axisymmetric grid of the fixed 45-degree cone (apex A at h=1, base radius 1).

Interior fields (agent-written model, RESULT.md section "Model"):
  du/dt   = D lap u + Q k sigma chi          (u: released energy, sigma: stored structure)
  dsig/dt = -k sigma chi,  chi = 1 once u has reached u_star (=1) at that spot
Surface r = 1 - h: outflux beta*u per unit area (Robin, series half-cell resistance); axis: symmetry;
base h = 0: no flux (the base is not cone surface; assumption). Ignition: layer h < h_ign (default 0.1; set S: ball of radius h_ign at the axis, h=0.25), set to its
fully burned state (sigma = 0, u = Q sigma0).
Finite volumes on cells (i,j), centres r=(i+.5)d, h=(j+.5)d, inside iff i+j <= N-2; staircase faces at
r+h = 1 - d/2 carry beta/sqrt(2) so their total area matches the slant area.
Records: front height vs time, speed vs height, outflux by surface height and time, energy balance,
state left behind, and the strip-integrated outflux seen by sample places under the right-angle cast.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> cone2d.py <set> [N]
  optional 3rd arg: ignition size h_ign.  sets: A (D=.01,k=1,Lambda=4,beta=.0707), B (D=.1, same), C (D=.01,beta=.03), D (D=.01,Lambda=9), S (spot ignition, set A)
"""
import sys
import numpy as np
from transverse import h_quench, lam_slice, fast_speed

SETS = {"A": (0.01, 1.0, 4.0, 0.0707), "B": (0.1, 1.0, 4.0, 0.0707), "C": (0.01, 1.0, 4.0, 0.03),
        "D": (0.01, 1.0, 9.0, 0.0707), "S": (0.01, 1.0, 4.0, 0.0707)}


def run(name, N=200, T=None, verbose=True, qcut=None):
    D, k, Lam, beta = SETS[name]
    Q, ustar, sig0 = Lam, 1.0, 1.0
    d = 1.0 / N
    i = np.arange(N)[:, None] * np.ones((1, N))
    j = np.ones((N, 1)) * np.arange(N)[None, :]
    r = (i + 0.5) * d
    h = (j + 0.5) * d
    inside = (i + j) <= N - 2
    vol = 2 * np.pi * r * d * d * inside
    # face conductances. r-faces between (i,j) and (i+1,j): area 2 pi (i+1) d * d
    Ar = 2 * np.pi * (i + 1) * d * d
    Ah = 2 * np.pi * r * d
    in_r = np.zeros_like(inside); in_r[:-1, :] = inside[1:, :]
    in_h = np.zeros_like(inside); in_h[:, :-1] = inside[:, 1:]
    Gr = np.where(inside & in_r, D * Ar / d, 0.0)          # interior r-face conductance
    Gh = np.where(inside & in_h, D * Ah / d, 0.0)          # interior h-face conductance
    bf = beta / np.sqrt(2)
    res = 1.0 / bf + d / (2 * D)
    Sr = np.where(inside & ~in_r, Ar / res, 0.0)            # surface leak conductance, r-face
    Sh = np.where(inside & ~in_h, Ah / res, 0.0)            # surface leak conductance, h-face
    surf_area_true = np.where(inside & (~in_r | ~in_h), 1, 0)
    u = np.zeros((N, N))
    sig = np.where(inside, sig0, 0.0)
    hign = float(IGN) if IGN is not None else 0.1
    if name == "S":
        lit = inside & ((r - 0.0) ** 2 + (h - 0.25) ** 2 < hign ** 2)
    else:
        lit = inside & (h < hign)
    Qmap = Q * np.ones((N, N)) if qcut is None else Q * (h < qcut)   # control: no release above qcut
    u[lit] = Q * sig0          # the push: the region is set to its fully released state
    sig[lit] = 0.0
    gmax = np.max((Gr + np.roll(Gr, 1, 0) + Gh + np.roll(Gh, 1, 1) + Sr + Sh)[inside] / vol[inside])
    dt = 0.4 / gmax
    c0 = np.sqrt(D * k * (Lam - 1))
    if T is None:
        T = 1.6 / c0 + 30.0 / k
    nsteps = int(T / dt)
    # surface height bins for the outflux record
    nb = 50
    surf_cells = inside & ((Sr > 0) | (Sh > 0))
    hs = h[surf_cells] + 0.5 * d  # surface point beside the cell ~ (r+h=1) at height ~ h + d/2
    bins = np.minimum((hs * nb).astype(int), nb - 1)
    rec_every = max(1, int(0.05 / dt))
    times, front, front_axis, Fbins, Etot, Lost, released = [], [], [], [], [], [], []
    lost = 0.0
    E0 = np.sum(vol * (u + Qmap * sig))
    for n in range(nsteps):
        fr = Gr * (u - np.roll(u, -1, 0))   # flux from (i,j) to (i+1,j)
        fh = Gh * (u - np.roll(u, -1, 1))
        leak = (Sr + Sh) * u
        div = fr - np.roll(fr, 1, 0) + fh - np.roll(fh, 1, 1) + leak
        rate = k * sig * lit
        du = np.where(inside, -div / np.where(inside, vol, 1.0) + Qmap * rate, 0.0)
        u = u + dt * du
        sig = sig - dt * rate
        lit |= inside & (u >= ustar)
        lost += dt * leak.sum()
        if n % rec_every == 0:
            times.append(n * dt)
            front.append(h[lit].max() + 0.5 * d if lit.any() else 0.0)
            ax = lit[0, :]
            front_axis.append(h[0, ax].max() + 0.5 * d if ax.any() else 0.0)
            Fbins.append(np.bincount(bins, weights=leak[surf_cells], minlength=nb))
            Etot.append(np.sum(vol * (u + Qmap * sig)))
            Lost.append(lost)
    times = np.array(times); front = np.array(front); front_axis = np.array(front_axis)
    Fbins = np.array(Fbins); Etot = np.array(Etot); Lost = np.array(Lost)
    out = dict(name=name, D=D, k=k, Lam=Lam, beta=beta, N=N, dt=dt, T=T, times=times, front=front,
               front_axis=front_axis, Fbins=Fbins, Etot=Etot, Lost=Lost, E0=E0, sig=sig, u=u, lit=lit,
               inside=inside, r=r, h=h, vol=vol, nb=nb)
    return out


def report(o):
    D, k, Lam, beta = o["D"], o["k"], o["Lam"], o["beta"]
    t, f = o["times"], o["front_axis"]
    print(f"### set {o['name']}: D={D} k={k} Lambda={Lam} beta={beta} N={o['N']} dt={o['dt']:.2e} T={o['T']:.1f}")
    hq_pred = h_quench(D, k, Lam, beta)
    hq_wm = h_quench(D, k, Lam, beta, wellmixed=True)
    print(f"predicted quench height: lumped-slice Bessel {hq_pred}, surface-to-volume law {hq_wm}")
    print(f"simulated final front height (any lit cell) {o['front'][-1]:.4f}, on axis {f[-1]:.4f}")
    # speed vs height on axis
    print("height band | measured axis speed | predicted quasi-1D fast speed (Bessel slice loss) | lossless")
    c0 = np.sqrt(D * k * (Lam - 1))
    for a, b in [(0.1, 0.2), (0.2, 0.3), (0.3, 0.4), (0.4, 0.5), (0.5, 0.6), (0.6, 0.7), (0.7, 0.8), (0.8, 0.9)]:
        m = (f >= a) & (f < b)
        if m.sum() < 3 or np.ptp(t[m]) == 0:
            continue
        cm = np.polyfit(t[m], f[m], 1)[0]
        hm = 0.5 * (a + b)
        ell = lam_slice(1 - hm, D, beta) / k
        cp = np.sqrt(D * k) * fast_speed(Lam, ell)
        print(f"  [{a:.1f},{b:.1f}) | {cm:.4f} | {cp:.4f} | {c0:.4f}")
    # energy balance
    err = np.max(np.abs(o["Etot"] + o["Lost"] - o["E0"])) / o["E0"]
    print(f"energy balance: max |E(t) + lost(t) - E0| / E0 = {err:.2e};  fraction of E0 lost through surface by T: "
          f"{o['Lost'][-1]/o['E0']:.4f}")
    # surge through the surface
    Ftot = o["Fbins"].sum(axis=1)
    ip = np.argmax(Ftot)
    print(f"surface outflux: peak {Ftot[ip]:.4f} at t={t[ip]:.2f}; outflux at t=0+ {Ftot[1]:.4f}; at end {Ftot[-1]:.5f}")
    nb = o["nb"]
    hb = (np.arange(nb) + 0.5) / nb
    tpk = t[np.argmax(o["Fbins"], axis=0)]
    pk = o["Fbins"].max(axis=0)
    print("surface height | time of peak outflux there | peak outflux per bin")
    for q in range(0, nb, 5):
        print(f"  h_s={hb[q]:.2f} | t_peak={tpk[q]:.2f} | {pk[q]:.5f}")
    # state left behind
    sig, inside, h, r, vol = o["sig"], o["inside"], o["h"], o["r"], o["vol"]
    print("state left behind: mean remaining structure fraction by height band (volume-weighted), and in the outer skin")
    for a in np.arange(0, 1.0, 0.1):
        m = inside & (h >= a) & (h < a + 0.1)
        skin = m & (r > (1 - h) - 0.03)
        core = m & (r < 0.5 * (1 - h))
        if m.sum() == 0:
            continue
        print(f"  h in [{a:.1f},{a+0.1:.1f}): all {np.sum(vol[m]*sig[m])/np.sum(vol[m]):.3f}  "
              f"core {np.sum(vol[core]*sig[core])/max(np.sum(vol[core]),1e-30):.3f}  "
              f"outer skin(0.03) {np.sum(vol[skin]*sig[skin])/max(np.sum(vol[skin]),1e-30):.3f}")
    # what places outside see: strip [1 - r_x, h_x] under the right-angle cast (same direction)
    print("places outside (r_x, h_x): lit strip [1-r_x, h_x]; strip-integrated outflux: total, start/peak/end times")
    for rx, hx in [(0.5, 0.7), (0.9, 0.3), (0.9, 0.9), (0.3, 0.95), (0.15, 0.95), (1.2, 0.5)]:
        lo, hi = 1 - rx, hx
        if lo >= hi:
            print(f"  ({rx},{hx}) does not satisfy r+h>1"); continue
        mb = (hb >= lo) & (hb <= hi)
        s = o["Fbins"][:, mb].sum(axis=1)
        tot = np.trapezoid(s, t)
        if tot <= 0:
            print(f"  ({rx},{hx}) strip [{lo:.2f},{hi:.2f}]: sees nothing"); continue
        thr = 0.05 * s.max()
        above = np.where(s > thr)[0]
        print(f"  ({rx},{hx}) strip [{lo:.2f},{hi:.2f}]: total {tot:.4f}  above-5%-of-peak from t={t[above[0]]:.2f} "
              f"to t={t[above[-1]]:.2f}, peak at t={t[np.argmax(s)]:.2f}")
    print()


IGN = None
if __name__ == "__main__":
    if len(sys.argv) > 3:
        IGN = sys.argv[3]
    name = sys.argv[1] if len(sys.argv) > 1 else "A"
    N = int(sys.argv[2]) if len(sys.argv) > 2 else 200
    o = run(name, N)
    report(o)
    np.savez_compressed(f"cone2d_{name}_{N}.npz", times=o["times"], front=o["front"], front_axis=o["front_axis"],
                        Fbins=o["Fbins"], sig=o["sig"], inside=o["inside"])
