"""W2 check 6: can a field without phase feel an Aharonov-Bohm flux through the cone's hole?
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_ab.py

Ring of N cells round a hole carrying flux Phi. Link phases a_n with sum a_n = Phi (the
holonomy); everywhere on the ring the field strength is zero. Two gauges with the same Phi:
  gauge A: all of Phi on one link;  gauge B: Phi/N on every link.
(1) Phase-bearing field: i dpsi_n/dt = -(e^{i a_n} psi_{n+1} + e^{-i a_{n-1}} psi_{n-1}).
    |psi|^2 must be the same in both gauges (gauge invariance) and must depend on Phi.
(2) A real activation field can only be told about the links through real numbers. The best
    attempt, du_n/dt = -u_n + g( cos(a_n) u_{n+1} + cos(a_{n-1}) u_{n-1} ), gives different
    answers in the two gauges: it is reading the gauge, not the flux. Any real law that is
    gauge invariant and local sees only the field strength, which is zero: it is identical for
    every Phi.
"""
import cmath, math

N = 24
def links(Phi, gauge):
    return [Phi if i == 0 else 0.0 for i in range(N)] if gauge == "A" else [Phi / N] * N

def schrod(Phi, gauge, T=6.0, dt=0.002):
    a = links(Phi, gauge)
    psi = [0j] * N; psi[N // 2] = 1 + 0j   # start opposite the link that carries Phi in gauge A
    def H(p):
        return [-(cmath.exp(1j * a[n]) * p[(n + 1) % N] + cmath.exp(-1j * a[n - 1]) * p[n - 1]) for n in range(N)]
    for _ in range(int(T / dt)):          # RK4
        k1 = [-1j * h for h in H(psi)]
        k2 = [-1j * h for h in H([p + dt / 2 * k for p, k in zip(psi, k1)])]
        k3 = [-1j * h for h in H([p + dt / 2 * k for p, k in zip(psi, k2)])]
        k4 = [-1j * h for h in H([p + dt * k for p, k in zip(psi, k3)])]
        psi = [p + dt / 6 * (q1 + 2 * q2 + 2 * q3 + q4) for p, q1, q2, q3, q4 in zip(psi, k1, k2, k3, k4)]
    return [abs(p) ** 2 for p in psi]

def real_field(Phi, gauge, T=6.0, dt=0.01, g=0.45):
    a = links(Phi, gauge)
    u = [0.0] * N; u[N // 2] = 1.0
    for _ in range(int(T / dt)):
        u = [u[n] + dt * (-u[n] + g * (math.cos(a[n]) * u[(n + 1) % N] + math.cos(a[n - 1]) * u[n - 1])) for n in range(N)]
    return u

anti = 0  # the cell opposite the start: paths round both sides of the hole meet here
for Phi in (0.0, math.pi / 2, math.pi):
    pA, pB = schrod(Phi, "A"), schrod(Phi, "B")
    gdiff = max(abs(x - y) for x, y in zip(pA, pB))
    uA, uB = real_field(Phi, "A"), real_field(Phi, "B")
    rdiff = max(abs(x - y) for x, y in zip(uA, uB))
    print(f"Phi={Phi:.4f}: phase field |psi|^2 at the far cell = {pA[anti]:.6f}; gauge A vs B max diff {gdiff:.1e}"
          f" | real field gauge A vs B max diff {rdiff:.3e}")
