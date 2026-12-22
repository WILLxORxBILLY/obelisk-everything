"""W2 check 4: re-entry on a ring in a continuous excitable medium (Barkley 1991 model).
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_barkley_ring.py

u_t = u(1-u)(u - (v+b)/a)/eps + u_xx,  v_t = u - v,  a=0.75, b=0.06, eps=0.02.
A pulse is started with a refractory tail on one side (unidirectional block). For each ring
circumference L we record whether it circulates for T=150 and its rotation period.
This model is reaction-diffusion, so it has no strict light cone (diffusion); the point here is
the circulation condition and the period, not Q5.
"""
a, b, eps = 0.75, 0.06, 0.02
dx, dt = 0.25, 0.01

def run(L, T=150.0):
    n = int(round(L / dx))
    u = [0.0] * n; v = [0.0] * n
    for i in range(4):
        u[i] = 1.0
    for i in range(1, int(4 / dx) + 1):       # refractory tail behind (to the left)
        v[(-i) % n] = 0.7
    cross = []
    probe = n // 2
    prev = u[probe]
    steps = int(T / dt)
    for s in range(steps):
        lap = [(u[(i + 1) % n] - 2 * u[i] + u[i - 1]) / (dx * dx) for i in range(n)]
        nu = [0.0] * n; nv = [0.0] * n
        for i in range(n):
            ui, vi = u[i], v[i]
            nu[i] = ui + dt * (ui * (1 - ui) * (ui - (vi + b) / a) / eps + lap[i])
            nv[i] = vi + dt * (ui - vi)
        u, v = nu, nv
        if prev < 0.5 <= u[probe]:
            cross.append(s * dt)
        prev = u[probe]
    alive = max(u) > 0.5
    return alive, cross

# free pulse speed: on a long ring, distance per period
for L in (40.0, 20.0, 12.0, 10.0, 9.0, 8.75, 8.5, 8.25, 8.0, 7.0, 6.0, 5.0):
    alive, cr = run(L)
    pers = [round(y - x, 2) for x, y in zip(cr, cr[1:])]
    tail = pers[-4:]
    spd = round(L / tail[-1], 3) if tail else None
    print(f"L={L:5}: circulating at T=150: {alive}; last periods {tail}; speed L/period {spd}")
