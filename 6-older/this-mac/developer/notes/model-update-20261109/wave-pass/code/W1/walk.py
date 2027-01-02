"""Agent-written 2026-11-09. Strand W1. Standard library only.

The 1+1 Dirac quantum walk (Meyer 1996; Bialynicki-Birula 1994; Strauch 2006;
Arrighi, Nesme and Forets 2014), with an optional U(1) gauge phase on the shift
(Peierls substitution; Arnault and Debbasch 2016) and an optional position-
dependent or intensity-dependent coin angle.

State: two lists R, L of complex amplitudes on sites 0..N-1 (periodic).
One step: coin exp(-i theta sigma_x) at every site, then R moves one site right
picking up exp(+i a), L moves one site left picking up exp(-i a).
In the continuum (spacing eps, theta = m eps) this is i d_t psi = (sigma_z p + m sigma_x) psi.
"""
import cmath, math

def step(R, L, theta, a=0.0, nonlin=None):
    """theta: float or list of per-site angles. a: gauge phase per link (float).
    nonlin: None or g; then theta_x = theta_x - g*(|R_x|^2+|L_x|^2) (self-induced mass dip)."""
    N = len(R)
    if isinstance(theta, (int, float)):
        th = [theta] * N
    else:
        th = theta
    if nonlin is not None:
        th = [th[x] - nonlin * (abs(R[x]) ** 2 + abs(L[x]) ** 2) for x in range(N)]
    Rc = [0j] * N; Lc = [0j] * N
    for x in range(N):
        c = math.cos(th[x]); s = math.sin(th[x])
        r, l = R[x], L[x]
        Rc[x] = c * r - 1j * s * l
        Lc[x] = -1j * s * r + c * l
    ep = cmath.exp(1j * a); em = cmath.exp(-1j * a)
    Rn = [0j] * N; Ln = [0j] * N
    for x in range(N):
        Rn[(x + 1) % N] = Rc[x] * ep
        Ln[(x - 1) % N] = Lc[x] * em
    return Rn, Ln

def norm2(R, L):
    return sum(abs(r) ** 2 + abs(l) ** 2 for r, l in zip(R, L))

def dens(R, L):
    return [abs(r) ** 2 + abs(l) ** 2 for r, l in zip(R, L)]

def dft(v, sign=-1):
    N = len(v)
    w = [cmath.exp(sign * 2j * math.pi * n / N) for n in range(N)]
    return [sum(v[x] * w[(n * x) % N] for x in range(N)) for n in range(N)]
