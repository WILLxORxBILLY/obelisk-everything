"""Expression waves on the inspected slice (SPEC "Version 7", as revised the same day). Standard library only.
Agent-written 2026-11-08; the accord and direction readout of SPEC "Version 8" agent-written 2026-11-08.

Billy, 2026-11-08: "should be wave functions like electrons if anything", then "wait the wavespace is on the outside
though right?". A wave lives only outside the cone, on the slice region rho >= D with the hyperbolic profile of
FORMAL-MODEL Definition 11.1,
    ds^2 = drho^2 + f(rho)^2 dtheta^2,   f(rho) = D cosh(rho - D) + sinh(rho - D),
and obeys the free Schrodinger equation i psi_s = -1/2 Laplacian psi. The cone's surface rho = D is a reflecting
boundary (d psi / d rho = 0: no wave enters the inside), and so is the numerical wall at rho = D + 10.

A wave is a fact's expression: it starts as a packet centred at (theta_f, rho_0 = D + Delta(c)),
    psi_0 = exp(-[(rho - rho_0)^2 + (f(rho_0) wrap(theta - theta_f))^2] / (2 sigma^2)),  sigma = 0.6,
measured in the local frame. It is solved as a sum of angular modes, psi = sum_{m=-M..M} c_m U_|m|(rho, s) e^{i m theta}:
psi_0 is a product R(rho) Theta(theta), so every mode starts from the same radial profile R times its Fourier
coefficient c_m of Theta, and modes m and -m share one radial solution (the equation depends on m only through m^2).

Radial solver (RadialCN): Crank-Nicolson in s on a uniform cell-centred grid rho_j = r0 + (j + 1/2) h of [r0, r1],
operator in flux form
    (L u)_j = [f(rho_{j+1/2})(u_{j+1} - u_j) - f(rho_{j-1/2})(u_j - u_{j-1})] / (h^2 f(rho_j)) - m^2 u_j / f(rho_j)^2,
zero flux through both ends. f(rho_j) h L is symmetric, so the scheme is exactly unitary in sum_j |u_j|^2 f(rho_j) h.
The same class with f = sinh on [0, 10] and a packet at the axis is the version 7 (axis-released, hyperbolic) solver,
kept here only as the reference that the D -> 0 test compares against.
"""
import cmath
import math
from typing import Callable, Dict, List, Optional, Sequence

SIGMA = 0.6
DT = 0.01
N_DEFAULT = 1000
WALL_GAP = 10.0
M_MIN = 24
M_CAP = 255           # the page's angular transform has 512 points, so |m| <= 255
CAPTURE_MIN = 0.999
SAMPLE_DEPARTURE = 0.6


def outside_profile(D: float) -> Callable[[float], float]:
    """f_D outside the cone (Definition 11.1): D cosh(rho - D) + sinh(rho - D)."""
    def f(rho: float) -> float:
        t = rho - D
        return D * math.cosh(t) + math.sinh(t)
    return f


class RadialCN:
    """Crank-Nicolson for i u_s = -1/2 (u_rr + (f'/f) u_r - m^2 u / f^2) on [r0, r1], reflecting at both ends."""

    def __init__(self, f: Callable[[float], float], r0: float, r1: float, m: int, u0: Sequence[complex],
                 n: int = N_DEFAULT, dt: float = DT):
        self.n, self.dt, self.m = n, dt, m
        self.h = h = (r1 - r0) / n
        self.rho = [r0 + (j + 0.5) * h for j in range(n)]
        self.f = [f(r) for r in self.rho]
        faces = [f(r0 + j * h) for j in range(n + 1)]
        faces[0] = 0.0          # reflecting: no flux through r0 (the cone's surface, or the axis)
        faces[n] = 0.0          # reflecting numerical wall
        a, b, c = [], [], []
        for j in range(n):
            aj = faces[j] / (h * h * self.f[j])
            cj = faces[j + 1] / (h * h * self.f[j])
            a.append(aj)
            c.append(cj)
            b.append(-(aj + cj) - m * m / (self.f[j] ** 2))
        self.a, self.b, self.c = a, b, c
        k = 1j * dt / 4          # u_s = (i/2) L u, so (I - k L) u' = (I + k L) u
        self.k = k
        sub = [-k * x for x in a]
        dia = [1 - k * x for x in b]
        sup = [-k * x for x in c]
        cp, den = [0j] * n, [0j] * n
        den[0] = dia[0]
        cp[0] = sup[0] / den[0]
        for j in range(1, n):
            den[j] = dia[j] - sub[j] * cp[j - 1]
            cp[j] = sup[j] / den[j]
        self._sub, self._cp, self._den = sub, cp, den
        self.u = [complex(x) for x in u0]
        self.steps = 0

    @property
    def s(self) -> float:
        return self.steps * self.dt

    def step(self) -> None:
        n, u, a, b, c, k = self.n, self.u, self.a, self.b, self.c, self.k
        r = [0j] * n
        for j in range(n):
            lu = b[j] * u[j]
            if j > 0:
                lu += a[j] * u[j - 1]
            if j < n - 1:
                lu += c[j] * u[j + 1]
            r[j] = u[j] + k * lu
        sub, cp, den = self._sub, self._cp, self._den
        y = [0j] * n
        y[0] = r[0] / den[0]
        for j in range(1, n):
            y[j] = (r[j] - sub[j] * y[j - 1]) / den[j]
        for j in range(n - 2, -1, -1):
            y[j] -= cp[j] * y[j + 1]
        self.u = y
        self.steps += 1

    def run_to(self, s: float) -> None:
        target = int(round(s / self.dt))
        while self.steps < target:
            self.step()

    def weighted_norm(self) -> float:
        return self.h * sum((x.real * x.real + x.imag * x.imag) * fj for x, fj in zip(self.u, self.f))


def axis_wave_hyperbolic(m: int = 0, rho_max: float = WALL_GAP, n: int = N_DEFAULT, dt: float = DT,
                         sigma: float = SIGMA) -> RadialCN:
    """The version 7 axis-released solver on the hyperbolic plane (f = sinh rho), for m = 0: u_0 = exp(-rho^2/(2 sigma^2)),
    normalised so that 2 pi sum |u|^2 f h = 1. Kept as the reference for the D -> 0 test."""
    h = rho_max / n
    rho = [(j + 0.5) * h for j in range(n)]
    u0 = [r ** m * math.exp(-r * r / (2 * sigma * sigma)) for r in rho]
    z = math.sqrt(2 * math.pi * h * sum(x * x * math.sinh(r) for x, r in zip(u0, rho)))
    return RadialCN(math.sinh, 0.0, rho_max, m, [x / z for x in u0], n, dt)


def wrap_angle(t: float) -> float:
    """t wrapped into (-pi, pi]."""
    t = math.fmod(t + math.pi, 2 * math.pi)
    if t <= 0:
        t += 2 * math.pi
    return t - math.pi


def angular_profile(phi: float, f0: float, sigma: float = SIGMA) -> float:
    """Theta(phi) = exp(-(f0 wrap(phi))^2 / (2 sigma^2)), the packet's tangential factor."""
    w = wrap_angle(phi)
    return math.exp(-(f0 * w) ** 2 / (2 * sigma * sigma))


def angular_coefficients(f0: float, M: int, sigma: float = SIGMA, q: int = 8192) -> List[float]:
    """b_m = (1/2pi) integral_{-pi}^{pi} Theta(phi) cos(m phi) dphi for m = 0..M (Theta is even), by the midpoint rule
    on q points, and the integral of Theta^2 by the same rule (returned last)."""
    dphi = 2 * math.pi / q
    phis = [-math.pi + (i + 0.5) * dphi for i in range(q)]
    vals = [angular_profile(p, f0, sigma) for p in phis]
    out = []
    for m in range(M + 1):
        out.append(sum(v * math.cos(m * p) for v, p in zip(vals, phis)) * dphi / (2 * math.pi))
    out.append(sum(v * v for v in vals) * dphi)
    return out


def modes_needed(f0: float, sigma: float = SIGMA) -> int:
    """M = max(24, ceil(5 f0 / sigma)), capped at 255: the packet's angular width is sigma / f0, so its angular
    spectrum has width about f0 / sigma."""
    return min(M_CAP, max(M_MIN, int(math.ceil(5 * f0 / sigma))))


class ExpressionWave:
    """The wave of one expression on the slice at depth D (curvature units), centred at direction theta_f (radians)
    and departure delta0 >= 0, solved as M + 1 radial Crank-Nicolson problems (modes 0..M, with -m sharing m's)."""

    def __init__(self, D: float, delta0: float = SAMPLE_DEPARTURE, theta_f: float = 0.0, M: Optional[int] = None,
                 n: int = N_DEFAULT, dt: float = DT, sigma: float = SIGMA, gap: float = WALL_GAP):
        self.D, self.delta0, self.theta_f, self.sigma = D, delta0, theta_f, sigma
        self.rho0 = D + delta0
        f = outside_profile(D)
        self.f0 = f(self.rho0)
        self.M = modes_needed(self.f0, sigma) if M is None else M
        coeff = angular_coefficients(self.f0, self.M, sigma)
        b, theta2 = coeff[:-1], coeff[-1]
        self.r0, self.r1 = D, D + gap
        h = gap / n
        rho = [D + (j + 0.5) * h for j in range(n)]
        R = [math.exp(-(r - self.rho0) ** 2 / (2 * sigma * sigma)) for r in rho]
        radial = h * sum(x * x * f(r) for x, r in zip(R, rho))
        n0 = radial * theta2                       # the packet's norm, by direct quadrature
        captured = 2 * math.pi * radial * (b[0] ** 2 + 2 * sum(x * x for x in b[1:]))
        self.capture = captured / n0               # Parseval: share of the norm the modes hold
        scale = 1 / math.sqrt(captured)            # the represented wave is normalised to 1
        self.R = [x * scale for x in R]
        self.b = b                                 # c_{+-m} = b_m e^{-+ i m theta_f}
        self.solvers = [RadialCN(f, self.r0, self.r1, m, self.R, n, dt) for m in range(self.M + 1)]
        self.rho, self.h, self.fj = rho, h, self.solvers[0].f

    @property
    def s(self) -> float:
        return self.solvers[0].s

    def run_to(self, s: float) -> None:
        for S in self.solvers:
            S.run_to(s)

    def mode(self, m: int) -> List[complex]:
        """c_m U_|m|(rho_j, s) at the grid points."""
        am = abs(m)
        c = self.b[am] * cmath.exp(-1j * m * self.theta_f)
        return [c * x for x in self.solvers[am].u]

    def psi(self, rho_index: int, theta: float) -> complex:
        """The wave at grid point rho_index and direction theta: sum_m c_m U_|m| e^{i m theta}."""
        tot = self.b[0] * self.solvers[0].u[rho_index]
        for m in range(1, self.M + 1):
            Um = self.solvers[m].u[rho_index]
            tot += self.b[m] * Um * 2 * math.cos(m * (theta - self.theta_f))
        return tot

    def radial_probability(self) -> List[float]:
        """Probability per radial cell: 2 pi sum_m |c_m|^2 |U_|m||^2 f h (the angular modes are orthogonal)."""
        out = [0.0] * len(self.rho)
        for m in range(self.M + 1):
            w = 2 * math.pi * self.b[m] ** 2 * (1 if m == 0 else 2)
            for j, x in enumerate(self.solvers[m].u):
                out[j] += w * (x.real * x.real + x.imag * x.imag) * self.fj[j] * self.h
        return out

    def accord_shares(self) -> Dict[str, float]:
        """SPEC Version 8 item 4: accord with A at a place is c = e^{-(rho - D)} (Definition 11.4 with the default
        Delta). The mean accord E[c], and the shares close to the ideal (c >= e^-1, departure <= 1), middling
        (e^-3 <= c < e^-1) and far (c < e^-3), over the radial cells."""
        P = self.radial_probability()
        dep = [r - self.D for r in self.rho]
        return {"mean_accord": sum(p * math.exp(-x) for p, x in zip(P, dep)),
                "close": sum(p for p, x in zip(P, dep) if x <= 1), "middling": sum(p for p, x in zip(P, dep) if 1 < x <= 3),
                "far": sum(p for p, x in zip(P, dep) if x > 3)}

    def quadrant_shares(self, P_dirs: int = 512) -> List[float]:
        """SPEC Version 8 item 4: the shares by direction quadrant, [0, 90), [90, 180), [180, 270), [270, 360) degrees
        in the apex chart (necessary-many, many-contingent, contingent-one, one-necessary). For every radial cell, psi
        on P_dirs = 512 directions 2 pi l / P_dirs by one inverse FFT of the mode coefficients (as the page draws it);
        each direction carries |psi|^2 f h 2 pi / P_dirs, and the four directions on quadrant borders give half to each
        side. Exact for the total, since |psi|^2 is a trigonometric polynomial of degree at most 2M < P_dirs."""
        q = [0.0, 0.0, 0.0, 0.0]
        Q = P_dirs // 4
        dth = 2 * math.pi / P_dirs
        for j in range(len(self.rho)):
            X = [0j] * P_dirs
            for m in range(self.M + 1):
                u = self.b[m] * self.solvers[m].u[j]
                X[m % P_dirs] += u * cmath.exp(-1j * m * self.theta_f)
                if m > 0:
                    X[(P_dirs - m) % P_dirs] += u * cmath.exp(1j * m * self.theta_f)
            psi = ifft(X)
            w = self.fj[j] * self.h * dth
            for l, z in enumerate(psi):
                d = (z.real * z.real + z.imag * z.imag) * w
                if l % Q == 0:
                    k = l // Q
                    q[k] += d / 2
                    q[(k - 1) % 4] += d / 2
                else:
                    q[l // Q] += d
        return q

    def readout(self) -> Dict[str, object]:
        """SPEC Version 8 item 4 (replacing Version 7 revised item 4): s, norm, the accord shares, the quadrant shares,
        the probability within 1 unit of the wall and its flag (more than 1e-3), and the mode capture."""
        P = self.radial_probability()
        norm = sum(P)
        near = sum(p for p, r in zip(P, self.rho) if r >= self.r1 - 1.0)
        out = {"s": self.s, "norm": norm, "near_wall": near, "wall_flag": near > 1e-3, "capture": self.capture, "M": self.M}
        out.update(self.accord_shares())
        out["quadrants"] = self.quadrant_shares()
        return out


def ifft(X: Sequence[complex]) -> List[complex]:
    """Inverse discrete Fourier transform without scaling, sum_m X_m e^{+2 pi i m l / P}, radix 2 (P a power of two),
    the same iterative algorithm as model.js ifftInPlace."""
    a = list(X)
    P = len(a)
    j = 0
    for i in range(1, P):
        bit = P >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            a[i], a[j] = a[j], a[i]
    length = 2
    while length <= P:
        ang = 2 * math.pi / length
        wl = complex(math.cos(ang), math.sin(ang))
        half = length // 2
        for i in range(0, P, length):
            w = 1 + 0j
            for k in range(half):
                u, v = a[i + k], a[i + k + half] * w
                a[i + k] = u + v
                a[i + k + half] = u - v
                w *= wl
        length <<= 1
    return a


def surface_slope(u: Sequence[complex], h: float) -> complex:
    """d u / d rho at the left end of a cell-centred grid, from the quadratic through the first three cells."""
    return (-2 * u[0] + 3 * u[1] - u[2]) / h
