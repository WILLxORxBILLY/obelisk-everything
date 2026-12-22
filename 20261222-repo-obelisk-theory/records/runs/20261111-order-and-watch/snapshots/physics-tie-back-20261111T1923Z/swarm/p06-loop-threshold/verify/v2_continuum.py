"""Independent continuum limits (verifier). Different method from the package (which refines the
place lattice): Galerkin / Nystrom on the continuum surface kernel itself.
Continuum surface kernel for t<=t': G(t,t') = int_{a<t} int_{b>t'} c(a,b) da db, operator
(S phi)(t) = int G(t,t') w(t') phi(t') dt'.
- product-form weightings: G = psi(min) chi(max) in closed form; Nystrom with Gauss-Legendre
  composite rule; Richardson in the number of nodes.
- footprint: G = ln(t'(1-t)/(t'-t)) (verifier re-derived), log singular; piecewise-constant
  Galerkin with the -ln|t-t'| part integrated exactly over cell pairs, the rest by Gauss."""
import numpy as np, scipy.linalg as sl
g = 2.0
def psi_chi(kind):
    if kind in ('uniform', 'area'): return (lambda t: t), (lambda t: 1 - t)
    if kind == 'atten':
        return (lambda t: (np.exp(2*g*t) - 1)/(2*g)), (lambda t: (np.exp(-2*g*t) - np.exp(-2*g))/(2*g))
    if kind == 'ringplace':   # c = r = 1 - a
        return (lambda t: t - t**2/2), (lambda t: 1 - t)
def w_of(kind, t): return (1 - t) if kind == 'area' else np.ones_like(t)

def nystrom(kind, n):
    # composite Gauss-Legendre, n panels x 6 points
    x, wq = np.polynomial.legendre.leggauss(6)
    e = np.linspace(0, 1, n + 1)
    t = ((e[:-1, None] + e[1:, None]) / 2 + (np.diff(e)[:, None] / 2) * x[None, :]).ravel()
    q = (np.diff(e)[:, None] / 2 * wq[None, :]).ravel()
    ps, ch = psi_chi(kind)
    lo = np.minimum.outer(t, t); hi = np.maximum.outer(t, t)
    G = ps(lo) * ch(hi)
    s = np.sqrt(q * w_of(kind, t))
    vals = sl.eigvalsh(s[:, None] * G * s[None, :])[::-1]
    return vals[:3]

print("product-form weightings: continuum Nystrom (panels 50, 100, 200)")
for kind in ['uniform', 'area', 'atten', 'ringplace']:
    out = [nystrom(kind, n) for n in (50, 100, 200)]
    print(f"{kind:10s} lam1={out[-1][0]:.8f} lam2/lam1 = " + ", ".join(f"{o[1]/o[0]:.7f}" for o in out)
          + f"   lam3/lam1={out[-1][2]/out[-1][0]:.7f}")
print("uniform exact: lam1=1/pi^2=%.8f ratio=0.25" % (1/np.pi**2))

# footprint
def Phi(x):  # second antiderivative of ln|x|: Phi'' = ln|x|
    with np.errstate(divide='ignore', invalid='ignore'):
        return np.where(x == 0, 0.0, x**2 * np.log(np.abs(x)) / 2 - 3 * x**2 / 4)
def footprint_galerkin(n):
    h = 1.0 / n; e = np.arange(n + 1) * h
    i = np.arange(n)
    # exact int_{cell i} int_{cell j} ln|s - u| du ds
    D = (i[:, None] - i[None, :]) * h
    Lg = Phi(D + h) - 2 * Phi(D) + Phi(D - h)
    # smooth-ish part ln(max) + ln(1-min) by Gauss 6x6 per cell pair (integrable log ends)
    x, wq = np.polynomial.legendre.leggauss(6)
    tt = ((e[:-1, None] + e[1:, None]) / 2 + h / 2 * x[None, :])  # n x 6
    ww = h / 2 * wq
    T = tt.ravel(); Wt = np.tile(ww, n)
    lo = np.minimum.outer(T, T); hi = np.maximum.outer(T, T)
    F = np.log(hi) + np.log(1 - lo)
    F = (F * np.outer(Wt, Wt)).reshape(n, 6, n, 6).sum(axis=(1, 3))
    A = (F - Lg) / h   # Galerkin matrix with orthonormal piecewise-constant basis: (1/h) int int K
    vals = sl.eigvalsh(A)[::-1]
    return vals[:3]
print("\nfootprint: piecewise-constant Galerkin on the continuum kernel")
res = {}
for n in (200, 400, 800, 1600):
    v = footprint_galerkin(n); res[n] = v
    print(f"n={n:5d} lam1={v[0]:.7f} lam2/lam1={v[1]/v[0]:.7f} lam3/lam1={v[2]/v[0]:.7f}")
r = {n: res[n][1]/res[n][0] for n in res}
print("Richardson (assume O(1/n)): %.6f ; (assume O(1/n^2)): %.6f" % (2*r[1600]-r[800], (4*r[1600]-r[800])/3))
