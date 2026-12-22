"""W2 check 1: finite speed (Q5) in classical activation fields.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_speed.py

Ring of circumference L, Amari field du/dt = -u + sum_y w(x-y) F(u(y, t - delay(x,y))) dx.
Two runs differ only by a small kick at site 0 at t = 0. We record the first time the
difference becomes nonzero at distance d.
  (a) instantaneous, exponential kernel (support everywhere): first step, any d.
  (b) instantaneous, compact kernel (support radius s): reaches d after ceil(d/s) Euler steps,
      so the arrival time is ceil(d/s)*dt and goes to 0 as dt -> 0: no finite speed in the limit.
  (c) delayed, delay = ceil(|x-y|/(v dt)) steps: never before d/v (strict cone).
Also: the Heaviside front speed of the instantaneous field, c = (sigma/(2k))(1-2k)
(Bressloff 2012, eq. 3.6), is unbounded as the threshold k -> 0.
"""
import math

def run(N, dx, dt, T, kernel, delay_steps, kick_site=0, kick=1e-3):
    # kernel: list over ring distance index m (0..N//2) of weight*dx
    def F(u):
        return 1.0 / (1.0 + math.exp(-8.0 * (u - 0.3)))
    nsteps = int(round(T / dt))
    maxd = max(delay_steps) if delay_steps else 0
    out = []
    for kicked in (False, True):
        u = [0.0] * N
        # the past (t < 0) is the same in both runs; the kick happens at t = 0
        hist = [[F(v) for v in u] for _ in range(maxd + 1)]  # hist[k] = F(u) k steps ago
        if kicked:
            u[kick_site] += kick
            hist[0] = [F(v) for v in u]
        traj = []
        for n in range(nsteps):
            new = [0.0] * N
            for i in range(N):
                s = 0.0
                for j in range(N):
                    m = abs(i - j); m = min(m, N - m)
                    w = kernel[m]
                    if w == 0.0:
                        continue
                    k = delay_steps[m] if delay_steps else 0
                    s += w * hist[k][j]
                new[i] = u[i] + dt * (-u[i] + s)
            u = new
            hist = [[F(v) for v in u]] + hist[:-1] if maxd > 0 else [[F(v) for v in u]]
            traj.append(list(u))
        out.append(traj)
    return out

def first_arrival(a, b, site, dt):
    for n, (ra, rb) in enumerate(zip(a, b)):
        if ra[site] != rb[site]:
            return (n + 1) * dt, abs(ra[site] - rb[site])
    return None, 0.0

N, dx = 100, 0.2          # ring circumference 20
d_index = 25              # distance 5.0
half = N // 2
expk = [0.6 * math.exp(-m * dx) * dx for m in range(half + 1)]
print("(a) instantaneous, exponential kernel, distance 5.0")
for dt in (0.05, 0.02):
    A, B = run(N, dx, dt, 0.5, expk, None)
    t, size = first_arrival(A, B, d_index, dt)
    print(f"    dt={dt}: first nonzero difference at t={t:.3f}, size {size:.3e}")

s = 1.0
compk = [(0.6 * dx if m * dx <= s + 1e-9 else 0.0) for m in range(half + 1)]
print("(b) instantaneous, compact kernel of radius 1.0, distance 5.0")
for dt in (0.05, 0.02, 0.01):
    A, B = run(N, dx, dt, 0.5, compk, None)
    t, size = first_arrival(A, B, d_index, dt)
    print(f"    dt={dt}: first nonzero difference at t={t:.3f} (= {round(t/dt)} steps), size {size:.3e}")

v = 2.0
print(f"(c) delayed, exponential kernel, axonal speed v={v}; cone says t >= {d_index*dx/v:.2f}")
for dt in (0.05, 0.02):
    dsteps = [math.ceil(m * dx / (v * dt) - 1e-12) for m in range(half + 1)]
    A, B = run(N, dx, dt, 4.0, expk, dsteps)
    t, size = first_arrival(A, B, d_index, dt)
    # check every site: no difference outside the cone at any step
    viol = 0
    for n in range(len(A)):
        tn = (n + 1) * dt
        for i in range(N):
            m = min(i, N - i)
            if A[n][i] != B[n][i] and m * dx > v * tn + 1e-9:
                viol += 1
    print(f"    dt={dt}: first nonzero difference at t={t:.3f}, size {size:.3e}; "
          f"site-steps with a difference outside the cone: {viol}")

print("(d) Heaviside front speed of the instantaneous field, sigma=1: c(k) = (1/(2k))(1-2k)")
for k in (0.4, 0.2, 0.1, 0.01, 0.001):
    print(f"    threshold {k}: c = {(1/(2*k))*(1-2*k):.2f}")
