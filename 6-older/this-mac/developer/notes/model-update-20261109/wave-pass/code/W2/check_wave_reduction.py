"""W2 check 2: the delayed neural field as a damped wave equation.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_wave_reduction.py

1D. The space-time kernel G(x,t) = (1/(2 sigma)) e^{-|x|/sigma} delta(t - |x|/v) has the
Fourier-Laplace transform  G^(k,s) = gamma (gamma+s) / ((gamma+s)^2 + v^2 k^2),  gamma = v/sigma.
So phi = G * f obeys exactly  (d_t + gamma)^2 phi - v^2 d_xx phi = gamma (gamma + d_t) f,
a hyperbolic equation whose characteristic speed is exactly v.
2D. With w(r) = e^{-r/sigma}/(2 pi), the transform is A/(A^2+k^2)^{3/2}, A = 1/sigma + s/v
(Bressloff 2012 eq. 2.60). Not a polynomial in k, so no exact local PDE; the long-wavelength
approximation (Bressloff eq. 2.61) is ((1/sigma + d_t/v)^2 - (3/2) Lap) phi = f, whose
characteristic speed is sqrt(3/2) v, faster than the axonal speed v.
"""
import math, cmath

def quad(f, a, b, n=20000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3

sigma, v = 1.3, 2.0
gamma = v / sigma
print("1D transform identity, numerical quadrature vs closed form")
worst = 0.0
for k in (0.0, 0.5, 1.7, 4.0):
    for s in (0.3, 1.0 + 2.0j, 0.5 - 1.5j):
        a = 1 / sigma + s / v
        num = quad(lambda x: (1 / (2 * sigma)) * cmath.exp(-1j * k * x) * cmath.exp(-abs(x) * a), -60, 60)
        closed = gamma * (gamma + s) / ((gamma + s) ** 2 + v ** 2 * k ** 2)
        err = abs(num - closed)
        worst = max(worst, err)
        print(f"  k={k:4} s={s!s:>10}: quad={num:.6f} closed={closed:.6f} |diff|={err:.1e}")
print(f"  worst difference {worst:.1e}")

def J0(z):
    return quad(lambda t: math.cos(z * math.sin(t)), 0, math.pi, 400) / math.pi

print("2D transform identity (real A): 2 pi * int J0(kr) e^{-A r} r dr / (2 pi) vs A/(A^2+k^2)^{3/2}")
for A in (0.8, 1.5):
    for k in (0.0, 0.7, 2.0):
        num = quad(lambda r: J0(k * r) * math.exp(-A * r) * r, 0, 40, 4000)
        closed = A / (A * A + k * k) ** 1.5
        print(f"  A={A} k={k}: quad={num:.6f} closed={closed:.6f}")

print("Characteristic speeds (principal symbol)")
print(f"  1D exact equation: v = {v}")
print(f"  2D long-wavelength equation: sqrt(3/2) v = {math.sqrt(1.5)*v:.4f}  (ratio {math.sqrt(1.5):.4f})")
