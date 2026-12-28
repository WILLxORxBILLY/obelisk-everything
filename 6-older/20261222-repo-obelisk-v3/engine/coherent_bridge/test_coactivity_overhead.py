"""Checks for theory/acquisition/coactivity-overhead-bound.md (two-mode law, counterfamilies, bounds)."""
from __future__ import annotations

import math
import unittest
from fractions import Fraction

try:
    import numpy as np
    from engine.coherent_bridge import coactivity_overhead as co
    HAVE = True
except ImportError:
    HAVE = False


def _wall_root_upper(value: Fraction) -> Fraction:
    """Upper dyadic enclosure used in the wall certificates."""
    denominator = 1 << 16
    scaled = value.numerator * denominator**2 // value.denominator
    return Fraction(math.isqrt(scaled) + 1, denominator)


def _wall_cover(certified, eta_lower: Fraction, eta_upper: Fraction, max_depth: int) -> int:
    """Bisect diameter and covariance-extremum intervals until every box is certified."""
    units = (2, Fraction(1, 2), 2)
    initial = ((eta_lower, eta_upper),
               (Fraction(0), Fraction(1, 2)), (Fraction(0), Fraction(13)))
    pending = [(initial, 0)]
    leaves = 0
    while pending:
        box, depth = pending.pop()
        if certified(box):
            leaves += 1
            continue
        if depth >= max_depth:
            raise AssertionError(f"Uncertified wall box at depth {depth}: {box}")
        axis = max(range(3), key=lambda i: (box[i][1] - box[i][0]) / units[i])
        lo, hi = box[axis]
        mid = (lo + hi) / 2
        for half in ((lo, mid), (mid, hi)):
            pending.append((box[:axis] + (half,) + box[axis+1:], depth + 1))
    return leaves


def _mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, left in enumerate(p):
        for j, right in enumerate(q):
            out[i + j] += left * right
    return out


def _ancilla_five_bound_signs() -> bool:
    """``P < 0`` termwise and ``P² − (32a)² r²`` has every coefficient positive.

    ``a = 1 + 3z + 4z²``, ``d = 4 + 8z + 9z²``, ``r² = 1 + 6z + 17z² + 16z³``,
    ``P = 16(a² + r²) − 5(1+z)d²``.
    """
    a, d, r2 = [1, 3, 4], [4, 8, 9], [1, 6, 17, 16]
    aa, dd = _mul(a, a), _mul(d, d)
    mixed = _mul([1, 1], dd)
    width = max(len(aa), len(r2), len(mixed))
    P = [16 * (aa[i] if i < len(aa) else 0) + 16 * (r2[i] if i < len(r2) else 0)
         - 5 * (mixed[i] if i < len(mixed) else 0) for i in range(width)]
    factored = _mul([-1, -1], [48, 160, 296, 464, 405])
    if P != factored:
        return False
    Q = [32 * c for c in a]
    diff = _mul(P, P)
    subtract = _mul(_mul(Q, Q), r2)
    gap = [diff[i] - (subtract[i] if i < len(subtract) else 0) for i in range(len(diff))]
    return all(c < 0 for c in P) and all(c > 0 for c in gap)


def _ancilla_covariance(g: float, h: float):
    den = (2.0 - g) * (1.0 + h * h - g)
    C = np.zeros((3, 3), dtype=complex)
    C[0, 0] = (2.0 - g + 2.0 * h * h) / den
    C[1, 1] = 1.0 / (1.0 + g)
    C[2, 2] = (g * g - 3.0 * g + 2.0 + 2.0 * h * h) / den
    coupling = g * h / den
    C[0, 2] = 1j * coupling
    C[2, 0] = -1j * coupling
    return C


def _poly(coeffs, x: float) -> float:
    """Evaluate a polynomial from lowest degree."""
    acc = 0.0
    power = 1.0
    for coeff in coeffs:
        acc += coeff * power
        power *= x
    return acc


def _sturm_roots_in_open_interval(coeffs, left: float, right: float) -> int:
    """Number of distinct real roots in ``(left, right)`` by a Sturm count."""
    seq = [list(coeffs)]
    a, b = seq[0], _poly_deriv(seq[0])
    while any(b):
        seq.append(b)
        a, b = b, _poly_mod(a, b)
    def changes(x: float) -> int:
        vals = [_poly(row, x) for row in seq]
        count = 0
        prev = 0.0
        for val in vals:
            if val == 0.0:
                continue
            if prev != 0.0 and (prev < 0) != (val < 0):
                count += 1
            prev = val
        return count
    return changes(left) - changes(right)


def _poly_deriv(coeffs):
    return [coeff * i for i, coeff in enumerate(coeffs) if i] or [0]


def _poly_mod(a, b):
    a = [float(c) for c in a]
    b = [float(c) for c in b]
    while b and abs(b[-1]) < 1e-12:
        b.pop()
    if not b:
        return [0.0]
    while len(a) >= len(b):
        factor = a[-1] / b[-1]
        shift = len(a) - len(b)
        for i, coeff in enumerate(b):
            a[i + shift] -= factor * coeff
        while a and abs(a[-1]) < 1e-9:
            a.pop()
        if not a:
            return [0.0]
    return [-c for c in a] or [0.0]


def _middle_ray(eta: float, t: float):
    """H-eigenvalues and the orthonormal pair of Theorem 9."""
    phi = (4 - eta * eta + 4j * eta) / (4 + eta * eta)
    norm = 1 + t * t / 2
    e = np.array([1, t, -0.5 * t * t * np.conjugate(phi)], dtype=complex) / norm
    f = np.array([-0.5 * t * t * phi, t * phi, 1], dtype=complex) / norm
    return np.array([-eta, 0.0, eta]), e, f


def _middle_ray_L(eta: float, t: float) -> float:
    """The polynomial ``L`` of Theorem 9. Nonpositive on ``η ≤ 2√2``."""
    u, v = eta * eta, t * t
    p = u + 4
    s = u + 1
    even = (u * u * v * v + 8 * u * u * v - 4 * u * u - 48 * u * v - 32 * u
            - 16 * v * v - 64 * v - 64)
    odd = -4 * v * (u * u + u * v - 2 * u + 4 * v + 8)
    eff = even * even - u * odd * odd
    radius = p * p * (v + 2) ** 2 + 2 * u * v * (u - 4) ** 2
    return s * eff - 3 * radius * p * p * (v + 2) ** 2 * math.sqrt(s)


def _pair(n: int):
    e = np.zeros(n, dtype=complex)
    f = np.zeros(n, dtype=complex)
    e[0], f[1] = 1.0, 1.0
    return e, f


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class TwoModeLawTests(unittest.TestCase):
    def test_closed_form_matches_lyapunov_for_every_two_mode_hamiltonian(self) -> None:
        rng = np.random.default_rng(0)
        e, f = _pair(2)
        for _ in range(40):
            k0, c = rng.uniform(0.5, 3.0), rng.uniform(0.2, 4.0)
            nu = rng.uniform(0.5, 6.0)
            g = rng.uniform(-0.95, 0.95) * k0
            H = co.random_hamiltonian(2, rng.uniform(0.0, 3.0) * k0, rng)
            got = co.overhead(H, g, e, f, nu=nu, k0=k0, c=c)["L"]
            want = co.two_mode_overhead(g, co.two_mode_rho(H, k0=k0), nu / c, k0=k0)
            self.assertAlmostEqual(got / want, 1.0, places=8)
            self.assertGreaterEqual(got, 1.0 - 1e-9)
            # No two-mode instance beats the detuned one at the same spectral diameter.
            ev = np.linalg.eigvalsh(H)
            self.assertLessEqual(got, co.two_mode_law(g, 0.5 * (ev[-1] - ev[0]), nu, k0=k0, c=c) * (1 + 1e-9))

    def test_two_eigenvalue_symbols_obey_the_eigenvalue_floor(self) -> None:
        rng = np.random.default_rng(3)
        for n in (2, 3, 5, 8):
            for _ in range(25):
                gap = float(rng.uniform(0.0, 6.0))
                cut = int(rng.integers(0, n))
                levels = np.array([-gap] * cut + [gap] * (n - cut), dtype=float)
                raw = rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2))
                frame, _ = np.linalg.qr(raw)
                spec = co.zero_coupling_spectrum(levels, frame[:, 0], frame[:, 1])
                self.assertLessEqual(spec["mu_min"], -1.0 / math.sqrt(spec["s"]) + 1e-9)
        detuned = co.zero_coupling_spectrum(np.array([-2.0, 2.0]), *_pair(2))
        self.assertAlmostEqual(detuned["mu_min"], -1.0 / math.sqrt(detuned["s"]), places=12)

    def test_middle_ray_obeys_the_floor_through_two_root_two(self) -> None:
        # Theorem 9. The coefficient polynomials are lowest degree first.
        factors = {
            4: [-27, 41, -18, -26, -3, 1],
            3: [33, -72, 177, 0, -21, 8, 3],
            1: [33, -8, 177, -64, -21, 8, 3],
            2: [54, -385, 1467, 182, 744, -766, 42, 224, -6, -25, 3, 2],
        }
        for degree, coeffs in factors.items():
            self.assertEqual(_sturm_roots_in_open_interval(coeffs, 1, 3), 0)
            self.assertGreater(_poly(coeffs, 1) * _poly(coeffs, 3), 0)
        self.assertLess(_poly(factors[4], 1), 0)
        self.assertGreater(_poly(factors[3], 1), 0)
        self.assertGreater(_poly(factors[1], 1), 0)
        self.assertGreater(_poly(factors[2], 1), 0)

        for eta in (0.5, 1.0, 1.652, 2.0, 2.5, 2 * math.sqrt(2)):
            for t in (0.0, 0.02, 0.1, 0.4, 1.5):
                spec = co.zero_coupling_spectrum(*_middle_ray(eta, t))
                self.assertLessEqual(spec["mu_min"], -1.0 / math.sqrt(spec["s"]) + 1e-9)
                self.assertLessEqual(_middle_ray_L(eta, t), 1e-9)
        past = co.zero_coupling_spectrum(*_middle_ray(3.0, 0.02))
        self.assertGreater(past["mu_min"], -1.0 / math.sqrt(past["s"]))
        self.assertGreater(_middle_ray_L(3.0, 0.02), 0.0)
        # The closed form is the engine's middle-level family.
        levels, e, f = co.three_mode_family(2.4, 0.2)
        ray_levels, ray_e, ray_f = _middle_ray(2.4, 0.2)
        self.assertTrue(np.allclose(levels, ray_levels))
        phase = np.vdot(ray_e, e) / abs(np.vdot(ray_e, e))
        self.assertTrue(np.allclose(e, phase * ray_e))
        phase = np.vdot(ray_f, f) / abs(np.vdot(ray_f, f))
        self.assertTrue(np.allclose(f, phase * ray_f))

    def test_detuned_family_attains_the_law_and_zero_coupling_gives_one_plus_eta_squared(self) -> None:
        e, f = _pair(2)
        for h in (0.0, 0.7, 2.0, 9.0):
            H = h * (np.outer(e, e.conj()) - np.outer(f, f.conj()))
            self.assertAlmostEqual(co.overhead(H, 0.0, e, f, nu=0.5)["L"], 1.0 + h * h, places=9)
            for g, nu in ((0.4, 0.5), (-0.8, 3.0)):
                self.assertAlmostEqual(co.overhead(H, g, e, f, nu=nu)["L"] / co.two_mode_law(g, h, nu), 1.0, places=9)

    def test_scale_function_is_increasing_in_rho(self) -> None:
        # d/d rho [ rho phi(g / rho) ] > 0, the step that makes the detuned family the two-mode maximum.
        for mu in (0.0, 0.3, 5.0, math.inf):
            for x in np.linspace(0.0, 0.999, 400):
                d = 1e-6
                lo, hi = max(x - d, 0.0), min(x + d, 0.9999)
                slope = (math.log(co.phi(hi, mu)) - math.log(co.phi(lo, mu))) / (hi - lo)
                self.assertLess(x * slope, 2.0 * x * (1.0 - x) / ((1.0 + x) * (1.0 + x * x)) + 1e-6)


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class ZeroCouplingTests(unittest.TestCase):
    def test_spectral_formula_agrees_with_the_lyapunov_evaluator(self) -> None:
        rng = np.random.default_rng(1)
        for n in (3, 5):
            levels = rng.uniform(-2.0, 2.0, size=n)
            Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            e, f = Q[:, 0], Q[:, 1]
            direct = co.overhead(np.diag(levels), 0.0, e, f, nu=0.8, k0=1.3, c=0.6)["L"]
            self.assertAlmostEqual(direct / co.overhead_at_zero(levels, e, f, k0=1.3), 1.0, places=8)

    def test_dimension_free_bound_holds_on_random_instances(self) -> None:
        rng = np.random.default_rng(2)
        for _ in range(300):
            n = int(rng.integers(2, 9))
            h = float(rng.choice([0.2, 1.0, 3.0, 10.0, 40.0]))
            levels = rng.uniform(-h, h, size=n)
            levels[0], levels[1] = -h, h
            Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            value = co.overhead_at_zero(levels, Q[:, 0], Q[:, 1])
            self.assertLessEqual(value, co.zero_coupling_upper(h) * (1 + 1e-9))
            self.assertLessEqual(value, co.zero_coupling_dimension_bound(h, n) * (1 + 1e-9))

    def test_upper_function_is_squeezed_between_its_stated_envelopes(self) -> None:
        self.assertAlmostEqual(co.zero_coupling_upper(0.0), 1.0, places=9)
        for h in (0.3, 1.0, 2.0, co.ETA_CRIT, 10.0, 1e3):
            s = 1.0 + h * h
            U = co.zero_coupling_upper(h)
            self.assertGreaterEqual(U, s)
            self.assertLessEqual(U, min(s * s, 2.0 * s, co.C_INF * (s + 1.0)) * (1 + 1e-9))
        self.assertAlmostEqual(co.zero_coupling_upper(1e4) / (1.0 + 1e8), co.C_INF, places=5)

    def test_third_mode_beats_two_modes_exactly_above_two_root_two(self) -> None:
        self.assertAlmostEqual(co.second_variation(co.ETA_CRIT, 0.0), 0.0, places=12)
        for h in (0.5, 1.5, 2.5, 2.8):
            for level in np.linspace(-0.99 * h, 0.99 * h, 41):
                self.assertLess(co.second_variation(h, float(level)), 0.0)
        for h in (2.9, 3.2, 6.0):
            self.assertGreater(co.second_variation(h, 0.0), 0.0)
        # The second-order coefficient is the stated closed form, and the exact value agrees with it.
        for h in (2.0, 3.2, 6.0):
            rate = 2.0 * h * h * (math.sqrt(1.0 + h * h) - 3.0) / (4.0 + h * h)
            # three_mode_family has |e_j|^2 + |f_j|^2 = 2 eps^2, hence the factor two.
            self.assertAlmostEqual(2.0 * co.second_variation(h, 0.0), rate, places=12)
        for h, level in ((2.0, 0.0), (3.2, 0.0), (6.0, 0.0), (6.0, 1.5), (4.0, -1.0), (2.0, 0.7), (9.0, -6.0)):
            eps = 2e-3
            levels, e, f = co.three_mode_family(h, eps, level)
            self.assertAlmostEqual(abs(np.vdot(e, f)), 0.0, places=14)
            rate = 2.0 * co.second_variation(h, level)
            measured = (math.log(co.overhead_at_zero(levels, e, f)) - math.log(1.0 + h * h)) / eps ** 2
            self.assertAlmostEqual(measured, rate, delta=2e-3 * max(1.0, abs(rate)))
        # A decisive instance at fixed controls: three modes, same spectral diameter, larger overhead.
        levels, e, f = co.three_mode_family(3.2, 0.06)
        self.assertGreater(co.overhead_at_zero(levels, e, f), (1.0 + 3.2 ** 2) * 1.001)
        levels, e, f = co.three_mode_family(2.5, 0.06)
        self.assertLess(co.overhead_at_zero(levels, e, f), 1.0 + 2.5 ** 2)

    def test_comb_family_reaches_the_sharp_large_detuning_constant(self) -> None:
        previous = 1.0
        for h, m in ((1e2, 20), (1e3, 63), (1e4, 251)):
            levels, e, f = co.comb_family(h, m)
            self.assertAlmostEqual(abs(np.vdot(e, f)), 0.0, places=14)
            self.assertAlmostEqual(np.linalg.norm(e), 1.0, places=14)
            s = 1.0 + h * h
            value = co.overhead_at_zero(levels, e, f)
            self.assertGreaterEqual(value, co.comb_lower_bound(h, m) * (1 - 1e-9))
            self.assertLessEqual(value, co.zero_coupling_upper(h) * (1 + 1e-9))
            self.assertGreater(value / s, previous)
            previous = value / s
        self.assertGreater(previous, 1.45)
        self.assertLess(previous, co.C_INF)
        self.assertGreater(co.comb_lower_bound(1e6, 1000) / (1.0 + 1e12), 1.45)


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class GeneralCouplingTests(unittest.TestCase):
    def test_two_mode_budget_stays_under_four_up_to_the_damping_wall(self) -> None:
        # Theorem 4b. The factor 4 is approached at zero detuning, large noise, g near k0.
        for h in (0.0, 0.4, 1.5):
            for g in (0.0, 0.5, 0.9, 0.99):
                for nu in (0.0, 1.0, 100.0):
                    got = co.two_mode_law(g, h, nu)
                    self.assertLess(got, 4.0 * (1.0 + h * h))
                    self.assertGreaterEqual(got, 1.0 - 1e-9)
        near = co.two_mode_law(0.999, 0.0, 1.0e6)
        self.assertGreater(near, 3.9)

    def test_decoupled_slow_mode_overhead_falls_to_one(self) -> None:
        # F3 is saturated, u†Cu = 1/(1-g), and the overhead still tends to 1.
        H = np.diag([0.5, -0.5]).astype(complex)
        u = np.array([1.0, 0.0], complex)
        v = np.array([0.0, 1.0], complex)
        e = (u + v) / np.sqrt(2.0)
        f = (u - v) / np.sqrt(2.0)
        previous = 2.0
        for g in (0.9, 0.99, 0.999):
            _T, C, _dC = co.stationary_pair(H, g, e, f)
            self.assertAlmostEqual(float(np.real(C[0, 0])), 1.0 / (1.0 - g), places=8)
            got = co.overhead(H, g, e, f, nu=0.5)["L"]
            self.assertLess(got, previous)
            previous = got
        self.assertLess(previous, 1.01)

    def test_soft_mode_ancilla_beats_the_two_mode_law(self) -> None:
        H, e, f = co.ancilla_family(0.3)
        got = co.overhead(H, 0.9, e, f, nu=100.0)["L"]
        self.assertGreater(got, 4.33)
        self.assertLess(co.two_mode_law(0.9, 0.3, 100.0), 4.05)
        ev = np.linalg.eigvalsh(H)
        self.assertAlmostEqual(ev[-1] - ev[0], 0.6, places=12)

    def test_commuting_hamiltonian_stays_under_four_in_every_dimension(self) -> None:
        # Theorem 4c. Frequencies cancel, dark modes do not enter, dimension does not enter.
        omega = [2.0, -1.0, 0.4, -0.7, 1.1]
        H = np.diag(omega).astype(complex)
        u = np.zeros(5, complex)
        v = np.zeros(5, complex)
        u[0] = 1.0
        v[1] = 1.0
        e, f = (u + v) / np.sqrt(2.0), (u - v) / np.sqrt(2.0)
        for g in (0.2, 0.5, 0.9):
            zero = co.overhead(H, g, e, f, nu=1.0e-8)["L"]
            infinite = co.overhead(H, g, e, f, nu=1.0e8)["L"]
            self.assertAlmostEqual(zero, co.commuting_overhead(g, noise="zero"), places=6)
            self.assertAlmostEqual(infinite, co.commuting_overhead(g, noise="infinite"), places=6)
            self.assertLess(infinite, 4.0)
            self.assertLess(zero, infinite)

    def test_ancilla_wall_is_exact_and_between_four_and_five(self) -> None:
        # Theorem 4d. The closed covariance, its wall, and 4(1+η²) < L∞(3/10) < 5(1+η²).
        for g, h in ((0.4, 0.3), (0.9, 0.7), (0.99, 1.5)):
            H, e, f = co.ancilla_family(h)
            T = co.coupling_template(e, f)
            A = np.eye(3) - g * T + 1j * H
            C = _ancilla_covariance(g, h)
            residual = A @ C + C @ A.conj().T - 2.0 * np.eye(3)
            self.assertLess(np.linalg.norm(residual), 1e-9)
            _T, solved, dC = co.stationary_pair(H, g, e, f)
            self.assertLess(np.linalg.norm(solved - C), 1e-8)
        self.assertAlmostEqual(co.ancilla_wall(0.0), 4.0, places=12)
        # At η² = 9/100, A + B√r² has A < 0 and B² r² − A² = 5121769327836519325239 / 10^20.
        z = Fraction(9, 100)
        a = 4 * z * z + 3 * z + 1
        d = 9 * z * z + 8 * z + 4
        r2 = 16 * z ** 3 + 17 * z * z + 6 * z + 1
        A = 4 * (a * a + r2) - (1 + z) * d * d
        gap = (8 * a) ** 2 * r2 - A * A
        self.assertLess(A, 0)
        self.assertEqual(gap, Fraction(5121769327836519325239, 10 ** 20))
        self.assertGreater(co.ancilla_wall(0.3), 4.0 * 1.09)
        # L∞ < 5(1+η²) because P is negative termwise and P² − (32a)² r² has every coefficient positive.
        self.assertTrue(_ancilla_five_bound_signs())
        for h in (0.0, 0.3, 0.57, 1.0, 3.0):
            self.assertLess(co.ancilla_wall(h), 5.0 * (1.0 + h * h))
        H, e, f = co.ancilla_family(0.57)
        got = co.overhead(H, 0.999, e, f, nu=1.0e8)["L"]
        self.assertAlmostEqual(got, co.ancilla_wall(0.57), delta=0.01)

    def test_relaxed_wall_alignment_obstruction(self) -> None:
        # 4k. All arithmetic for the false witness, including its readout, is exact.
        c, l = Fraction(4), Fraction(4, 7)
        top, bottom, cross = Fraction(181, 80), Fraction(11, 80), Fraction(1, 2)
        w = top + bottom
        tau = c + l - 2
        norm = (c-1)**2 + (l-1)**2
        slope = (norm + 2*w)/4
        eta = Fraction(3, 4)
        self.assertEqual(top*bottom - cross**2, Fraction(391, 6400))
        self.assertEqual(top/c**2 + bottom/l**2, ((1-1/c)**2 + (1-1/l)**2)/2)
        self.assertGreater(w, 1/eta**3)
        self.assertGreater((w-tau/6)*eta**3, 0)
        self.assertGreater(((w-tau/6)*eta**3)**2, Fraction(2, 3))
        k_real = Fraction(537, 1120)
        self.assertLess(k_real**2, 1/(c*l))
        self.assertEqual(top/c + bottom/l + 2*cross*k_real, tau/2)
        self.assertEqual(slope, Fraction(1713, 490))
        d_top, d_bottom = (c**2-1)/2 + top, (l**2-1)/2 + bottom
        readout = (400*d_top + 40*cross + d_bottom)/401
        self.assertEqual((readout/slope)**2 - 5*(1+eta**2),
                         Fraction(780228893461, 30198366052416))
        # The physical correction on this reducing block is X²/2.
        self.assertEqual((1-1/c) + (1-1/l), 0)
        self.assertNotEqual(top, (c-1)**2/2)
        # Reconstruct the same covariance at its realizable bandwidth.
        k = complex(k_real, math.sqrt(float(1/(c*l) - k_real**2)))
        K = np.array([[1/4, k], [k.conjugate(), 7/4]])
        H = np.array([[0, -4j*k/3], [4j*k.conjugate()/3, 0]])
        A = K + 1j*H
        covariance = np.diag([float(c), float(l)])
        np.testing.assert_allclose(A@covariance+covariance@A.conj().T, 2*np.eye(2), atol=1e-14)
        self.assertAlmostEqual((np.ptp(np.linalg.eigvalsh(H))/2)**2, 7/9)
        _, ports = np.linalg.eigh(np.eye(2)-K)
        u, v = ports[:, -1], ports[:, 0]
        got = co.overhead(H, 1-1e-11, (u+v)/math.sqrt(2), (u-v)/math.sqrt(2), nu=1e12)
        self.assertAlmostEqual(got["q_prime"], 225/49, places=8)
        self.assertAlmostEqual(got["L"], (196/75)**2, places=7)

    def test_wall_with_small_third_covariance_shift(self) -> None:
        # 4k. Each accepted box either violates the common-drift bandwidth
        # condition everywhere or gives a strict budget for every readout.
        eps = Fraction(1, 128)

        def certified(h, H, low, high):
            d = (1+H)*eps/(1-eps)
            r_low, r_high = max(0, low-2*d), min(1, high+2*d)
            c_max, l_min = 1/(1-high), Fraction(1)/(1+r_high)
            pair = (c_max-l_min)/(c_max+l_min)
            top = (c_max-1+eps)/(c_max+1-eps)
            bottom = (1+eps-l_min)/(1+eps+l_min)
            if 1-(high**2+r_high**2)/2-d**2 > H**2*max(pair**2, top**2+bottom**2):
                return True
            y_min, y_max = low/(1-low), c_max-1
            b_min = r_low/(1+r_low)
            tau = y_min*low + b_min*r_low
            trace = max(1/H**3, tau/4, tau/6 + Fraction(40, 49)/H**3)
            bound = 2 + 2*max(0, 2*y_max-b_min**2)/(y_min**2+b_min**2+2*trace)
            return bound**2 < 5*(1+h**2)

        pending = [(Fraction(1, 2), Fraction(3, 2), Fraction(5, 11), Fraction(13, 14), 0)]
        leaves = 0
        while pending:
            h, H, low, high, depth = pending.pop()
            if certified(h, H, low, high):
                leaves += 1
                continue
            self.assertLess(depth, 21)
            if H-h > high-low:
                mid = (h+H)/2
                pending.extend(((h, mid, low, high, depth+1), (mid, H, low, high, depth+1)))
            else:
                mid = (low+high)/2
                pending.extend(((h, H, low, mid, depth+1), (h, H, mid, high, depth+1)))
        self.assertEqual(leaves, 4258)

    def test_one_term_wall_alignment_certificate(self) -> None:
        try:
            import sympy as sp
        except ImportError:
            self.skipTest("SymPy required for the exact Lyapunov and minor certificates")

        eye = sp.eye(4)
        H = sp.Matrix([[0, 3, 0, 4], [3, 0, -4, 0], [0, -4, 0, 3], [4, 0, 3, 0]])/5
        K = sp.diag(0, 2, 1, 1)
        T = eye-K
        A = K + sp.I*H
        self.assertEqual(H**2, eye)
        self.assertEqual(sp.trace(H), 0)
        # Row-major vectorization of Y -> AY + YA^H. All entries are Gaussian rationals.
        lyapunov = sp.kronecker_product(A, eye) + sp.kronecker_product(eye, A.conjugate())
        inverse = lyapunov.inv()
        C = (inverse*(2*eye).reshape(16, 1)).reshape(4, 4)
        X = C-eye
        self.assertEqual(A*C+C*A.H, 2*eye)
        self.assertEqual(sp.trace(X), sp.Rational(338, 153))
        self.assertTrue(all((X**2-eye/128**2)[:k, :k].det() > 0 for k in range(1, 5)))

        norm = sp.trace(X**2)
        baseline = (C**2-eye)/2
        # Even with r=16/5 > sqrt(10), the order-zero margin is indefinite.
        self.assertLess((sp.Rational(16, 5)*norm*eye/4-baseline).det(), 0)
        resolvent = (eye+A).inv()
        forced = 2*resolvent*X*K*X*resolvent.H
        # With r=3 < sqrt(10), already the first forced term suffices.
        margin = (3*(norm+2*sp.trace(forced))*eye/4-baseline-forced).expand()
        self.assertEqual([int(100*margin[:k, :k].det()) for k in range(1, 5)],
                         [213, 1356, 9529, 8595])

        D = (inverse*(T*C+C*T).reshape(16, 1)).reshape(4, 4)
        q_prime = sp.trace(T*D)/2
        self.assertEqual(q_prime, sp.Rational(2349401, 944163))
        low, high = sp.Rational(28053, 10000), sp.Rational(28054, 10000)
        self.assertLess((low*q_prime*eye-D).det(), 0)
        for sign in (-1, 1):
            pencil = high*q_prime*eye + sign*D
            self.assertTrue(all(pencil[:k, :k].det() > 0 for k in range(1, 5)))
        u, v = np.eye(4)[:2]
        got = co.overhead(np.array(H, dtype=float), 1-1e-11, (u+v)/math.sqrt(2),
                          (u-v)/math.sqrt(2), nu=1e12)
        self.assertLess(float(low**2), got["L"])
        self.assertLess(got["L"], float(high**2))

    def test_wall_near_rank_two_with_two_dark_modes(self) -> None:
        from scipy.linalg import solve_continuous_lyapunov

        t, a = 17/19, 6/19
        T = np.array([[t, 0, a, 0], [0, -t, a, 0], [a, a, 0, 0], [0, 0, 0, 0]])
        H = np.zeros((4, 4), dtype=complex)
        # The first two entries generate covariance shifts t/(1-t), -t/(1+t)
        # before the soft spectral direction is coupled to coordinate four.
        H[0, 2] = 1j*a*(2-t)/t
        H[1, 2] = -1j*a*(2+t)/t
        H[2, 3] = (1+1j)/8
        H[0, 3] = 1/1024
        H += H.conj().T
        A = np.eye(4) - T + 1j*H
        C = solve_continuous_lyapunov(A, 2*np.eye(4))
        D = solve_continuous_lyapunov(A, T@C+C@T)
        shifts = np.linalg.svd(C-np.eye(4), compute_uv=False)
        self.assertGreater(shifts[-1], 1e-4)
        self.assertLess(shifts[2], 1/128)
        self.assertGreater(np.linalg.norm(C@D-D@C), 1)
        slopes, ports = np.linalg.eigh(T)
        np.testing.assert_allclose(slopes, [-1, 0, 0, 1], atol=1e-14)
        u, v = ports[:, -1], ports[:, 0]
        e, f = (u+v)/math.sqrt(2), (u-v)/math.sqrt(2)
        q_prime = np.trace(T@D).real/2
        eta = np.ptp(np.linalg.eigvalsh(H))/2
        self.assertTrue(0.5 < eta < 1.5)
        ratio = (np.linalg.eigvalsh(D)[-1]/q_prime)**2
        self.assertLess(ratio, 5*(1+eta**2))
        got = co.overhead(H, 1-1e-11, e, f, nu=1e12)
        self.assertAlmostEqual(got["L"], ratio, places=7)

    def test_positive_infinite_noise_wall_interval_certificate(self) -> None:
        # Theorems 4j and 4l. Lower the target matrix on each box and certify all
        # admissible traces of W by a quadratic on the entire half-line.
        def certified(box, factor, reciprocal_flux):
            (h, H), (b, B), (y, Y) = box
            if reciprocal_flux:
                # 4l proves eta * lambda_max(C) >= 1 + sqrt(5).
                product = H*(1+Y)
                if product < 1 or (product-1)**2 < 5:
                    return True
            r = _wall_root_upper(factor * (1 + h**2)) - Fraction(1, 1 << 16)
            if y > 1 and 2 + 4/y < r:
                return True
            if H * (Y + B) < 2 or H**2 * (Y + B)**2 < 4 * (1 + 2*y) * (1 - 2*B):
                return True
            if y > 1 and H**2 * Y * (Y + B)**2 < (1 + y)**2:
                return True

            second = min(Y, 1/y) if y else Y
            tau_upper = (Y**2 + second)/(1+y) + B
            tau = max(b**2/(1-b) + y**2/(1+y), 2/(2+H**2), 1/H**2)
            if tau > tau_upper:
                return True
            a = 2 / (1 + _wall_root_upper(1 + 4/tau))
            norm = max(y**2 + b**2, 2/H**2 + tau**2/2)
            trace = max(1/H**3, a**2/2, tau/4, tau/6 + Fraction(40, 49)/H**3)
            if 2 + 2*max(0, 2*Y - b**2)/(norm + 2*trace) < r:
                return True

            t = (r*(norm + 2*trace) + 2)/4
            top, bottom = (1+Y)**2, (1-b)**2
            if t <= top/2:
                return False
            moment = (y/(1+y))**2 + (b/(1-b))**2
            constant = (t-top/2)*(t-bottom/2) - trace*t + moment*((1+y)*(1-B))**2/4
            linear = (r-1)*t - r*(top+bottom)/4 - r*trace/2
            quadratic = r*(r-2)/4
            return constant > 0 and (linear >= 0 or 4*quadratic*constant > linear**2)

        for factor, low, high, reciprocal_flux, depth, leaves in (
            (Fraction(5), Fraction(3, 2), Fraction(15, 4), False, 24, 4082),
            (Fraction(21, 4), Fraction(1, 2), Fraction(3, 2), False, 30, 62293),
            (Fraction(5), Fraction(1, 2), Fraction(3, 2), True, 30, 67783),
        ):
            with self.subTest(factor=factor, low=low, high=high):
                count = _wall_cover(lambda box: certified(box, factor, reciprocal_flux), low, high, depth)
                self.assertEqual(count, leaves)

    def test_positive_zero_noise_wall_interval_certificate(self) -> None:
        # Theorem 4i. Rational enclosures on boxes (diameter, negative spectral
        # shift, positive spectral shift). cap is the *squared* shot budget.
        def certified(box):
            (h, H), (b, B), (y, Y) = box
            cap = 5 * (1 + h**2)
            if y > 1 and 4 * (1 + 1/y)**6 < cap:
                return True
            if H * (Y + B) < 2 or H**2 * (Y + B)**2 < 4 * (1 + 2*y) * (1 - 2*B):
                return True
            if y > 1 and H**2 * Y * (Y + B)**2 < (1 + y)**2:
                return True

            second = min(Y, 1/y) if y else Y
            tau_lower = max(b**2/(1-b) + y**2/(1+y), 2/(2+H**2), 1/H**2)
            a_lower = 2 / (1 + _wall_root_upper(1 + 4/tau_lower))
            norm_lower = y**2 + b**2
            twice_trace_lower = max(2/H**3, a_lower**2)
            mean = 1 + (Y + (1 - b/(1-b))*second - b**2/(1-b)) / 2
            c_lower, l_lower = 1 + y, 1 - B
            tau_upper = (Y**2 + second)/(1+y) + B
            width = 1 + Y - 1/(1+Y)

            low_trace = mean/c_lower * (
                2 + 2*max(0, (1+Y)**2 - 1 - norm_lower)/(norm_lower + twice_trace_lower)
            )
            high_trace = 2*mean*(width + tau_upper)/(norm_lower + c_lower*l_lower + 1)
            if max(low_trace, high_trace)**2 < cap:
                return True

            extreme_tau = B**2/(1-B) + Y**2/(1+Y)
            other_floor = (1-b)/(2-3*b)
            base = norm_lower + twice_trace_lower
            direct = 2*mean*max(
                (width + extreme_tau)/base,
                (width + tau_upper)/(base + other_floor*max(0, tau_upper-extreme_tau)),
            )
            return direct**2 < cap

        self.assertEqual(_wall_cover(certified, Fraction(1, 2), Fraction(15, 4), 24), 7207)

    def test_negative_wall_slope_interval_certificate(self) -> None:
        # Corollary 4h. Each accepted interval proves the strict inequality
        # for every diameter and minimum covariance eigenvalue in that box.
        def certified(h, H, u, v):
            y = max(0, 2 / H - v)
            tau = max(u**2 / (1 - u) + y**2 / (1 + y), 2 / (H**2 + 2))
            a = 2 / (1 + _wall_root_upper(1 + 4 / tau))
            e = u**2 + max(2 / H**3, a**2)
            mean = 1 - u**2 / (2 * (1 - u))
            weight = (1 + (1 - u / (1 - u))**2) / 4
            bound = v * (1 + 1 / (1 - v)) * (mean + _wall_root_upper(mean**2 + weight * e)) / e
            return bound**2 < 5 * (1 + h**2)

        pending = [(Fraction(1, 2), Fraction(15, 4), Fraction(0), Fraction(1, 2), 0)]
        leaves = 0
        while pending:
            h, H, u, v, depth = pending.pop()
            if certified(h, H, u, v):
                leaves += 1
                continue
            self.assertLess(depth, 12)
            if (H - h) * 2 >= (v - u) * 13:
                mid = (h + H) / 2
                pending.extend(((h, mid, u, v, depth + 1), (mid, H, u, v, depth + 1)))
            else:
                mid = (u + v) / 2
                pending.extend(((h, H, u, mid, depth + 1), (h, H, mid, v, depth + 1)))
        self.assertEqual(leaves, 299)

    def test_excess_power_wall_with_distinct_adjoint_covariance(self) -> None:
        from scipy.linalg import eigh, solve_continuous_lyapunov

        # Theorem 4g, η=4. This directed three-mode chain has different forward
        # and adjoint covariance spectra but the same excess total power.
        e = np.array([0.6, 0.0, 0.8])
        f = np.array([0.0, 1.0, 0.0])
        T = co.coupling_template(e, f)
        H = 4j * (np.triu(T, 1) - np.tril(T, -1))
        K = np.eye(3) - T
        A = K + 1j * H
        C = solve_continuous_lyapunov(A, 2 * np.eye(3))
        reverse = solve_continuous_lyapunov(A.conj().T, 2 * np.eye(3))
        D = solve_continuous_lyapunov(A, T @ C + C @ T)
        X = C - np.eye(3)
        tau = np.trace(X).real
        slope = np.trace(T @ D).real / 2
        self.assertAlmostEqual(tau, 39523 / 95000)
        self.assertAlmostEqual(slope, 7200801 / 28880000)
        self.assertAlmostEqual((np.linalg.det(reverse) - np.linalg.det(C)).real, -64512 / 5640625)
        self.assertAlmostEqual(np.trace(reverse).real - 3, tau)
        self.assertAlmostEqual(np.trace(X @ K @ X).real, tau)
        self.assertAlmostEqual(4 * slope, np.trace(X @ X + reverse @ X @ K @ X).real)

        eta = np.ptp(np.linalg.eigvalsh(H)) / 2
        self.assertAlmostEqual(eta, 4)
        a = 2 / (1 + math.sqrt(1 + 4 / tau))
        self.assertGreater(a, 0.3)
        self.assertGreater(slope, 1 / 576)
        self.assertGreaterEqual(a**2 * (1 + eta**2), 2 * (1 - a) - a**3 / (1 - a))
        mean = np.trace(T @ T @ C).real / 2
        for noise in (0, 1e12):
            roots = eigh(D, C + noise * np.eye(3), eigvals_only=True)
            ratio = (mean + noise) * max(abs(roots)) / slope
            got = co.overhead(H, 1 - 1e-10, e, f, nu=noise)
            self.assertAlmostEqual(ratio**2, got["L"], places=7)
            self.assertLess(ratio, 26 / 3)
            self.assertLess(ratio**2, 5 * (1 + eta**2))

    def test_small_diameter_wall_scalar_certificate(self) -> None:
        try:
            import sympy as sp
        except ImportError:
            self.skipTest("SymPy required for the polynomial certificate")

        x, v = sp.symbols("x v")
        for y, t, count in ((3 + v + x, 4 + v, 40), (3 + v, 4 + v + x, 42)):
            left = y * (y**2 + t**2) * (t + 1) - t * (y + 1)**2
            gap = left**2 - t**2 * (y + 1)**2 * (y**2 + y + 1) * (y**2 + t**2)
            for expression, terms in ((left, 14), (gap, count)):
                polynomial = sp.Poly(expression, x, v)
                self.assertEqual(len(polynomial.terms()), terms)
                self.assertEqual(min(polynomial.coeffs()), 1)
                self.assertGreater(polynomial.TC(), 0)

    def test_full_frequency_wall_identity_with_complex_dark_couplings(self) -> None:
        from scipy.integrate import quad_vec

        # Fixed five-mode, nonreciprocal instance. Reconstruct the full readout
        # space from the 2x2 port Schur complement, including dark input noise.
        port_h = np.array([[0.2, 0.3j], [-0.3j, -0.1]])
        dark_h = np.array([[0.5, 0.2j, 0.1], [-0.2j, -0.4, 0.3], [0.1, 0.3, 0.2]])
        coupling = np.array([[0.7, 0.2j, -0.1], [0.2 + 0.3j, 0.4, 0.1j]])
        H = np.block([[port_h, coupling], [coupling.conj().T, dark_h]])
        J = np.diag([1, -1])
        K = np.diag([0, 2, 1, 1, 1])

        def port_response(omega):
            dark_response = np.linalg.solve(
                (1 + 1j * omega) * np.eye(3) + 1j * dark_h, coupling.conj().T
            )
            schur = (1 + 1j * omega) * np.eye(2) - J + 1j * port_h + coupling @ dark_response
            U = np.linalg.solve(schur, np.eye(2))
            V = np.vstack([U, -1j * dark_response @ U])
            return U, V

        def integrand(omega):
            U, V = port_response(omega)
            shift = V @ J @ V.conj().T
            positive = V @ J @ (U + U.conj().T) @ J @ V.conj().T
            return np.stack((shift, positive)) / math.pi

        omega, xi = -0.75, 0.625
        U, V = port_response(omega)
        other_U, other_V = port_response(xi)
        kernel = (U.conj().T + other_U + 2 * U.conj().T @ J @ other_U) / (2 + 1j * (xi - omega))
        np.testing.assert_allclose(kernel, V.conj().T @ other_V, atol=1e-12)

        (X, P), error = quad_vec(integrand, -np.inf, np.inf, epsabs=1e-11, epsrel=1e-11)
        self.assertLess(error, 1e-8)
        C = np.eye(5) + X
        D = X + P
        Z = np.linalg.inv(C)
        A = K + 1j * H
        T = np.eye(5) - K
        np.testing.assert_allclose(A @ C + C @ A.conj().T, 2 * np.eye(5), atol=1e-10)
        np.testing.assert_allclose(A @ D + D @ A.conj().T, T @ C + C @ T, atol=1e-10)
        self.assertGreaterEqual(np.linalg.eigvalsh(P - X @ X / 2).min(), -1e-11)
        np.testing.assert_allclose(np.trace(P), np.trace(T @ D), atol=1e-10)
        np.testing.assert_allclose(np.trace(Z @ P @ Z), np.trace((np.eye(5)-Z) @ (np.eye(5)-Z)),
                                   atol=1e-10)

        u, v = np.eye(5)[:2]
        e, f = (u + v) / math.sqrt(2), (u - v) / math.sqrt(2)
        eta = np.ptp(np.linalg.eigvalsh(H)) / 2
        self.assertLess(0.5, eta)
        self.assertLess(eta, 1.5)
        trace_w = np.trace(P - X @ X / 2).real
        self.assertGreaterEqual(trace_w, np.trace(X).real/6 + math.sqrt(2/3)/eta**3)
        q_prime = np.trace(P).real / 2
        mean = (C[0, 0] + C[1, 1]).real / 2
        for noise in (0, 1.5, 1e12):
            eigenvalues = np.linalg.eigvals(np.linalg.solve(C + noise * np.eye(5), D))
            wall = ((mean + noise) * max(abs(eigenvalues)) / q_prime)**2
            got = co.overhead(H, 1 - 1e-10, e, f, nu=noise)
            self.assertAlmostEqual(got["L"], wall, places=8)
            self.assertLess(wall, 5*(1+eta**2))
        infinite_wall = (max(abs(np.linalg.eigvalsh(D))) / q_prime)**2
        self.assertAlmostEqual(got["L"], infinite_wall, places=7)

        # Compare the same-drift enclosures of 4k to the full-frequency integral.
        W = P - X @ X / 2
        identity = np.eye(5)
        centered = H - np.mean(np.linalg.eigvalsh(H)[[0, -1]]) * identity
        a = 2 + eta
        resolvent = np.linalg.solve(a*identity + K + 1j*centered, identity)
        cayley = identity - 2*a*resolvent
        forced = 2*a * resolvent @ X @ K @ X @ resolvent.conj().T
        np.testing.assert_allclose(W, forced + cayley@W@cayley.conj().T, atol=1e-10)
        third = np.linalg.svd(X, compute_uv=False)[2]
        self.assertGreaterEqual(np.linalg.eigvalsh(W)[-2], third**2/(2*(2+eta)))
        target = math.sqrt(5*(1+eta**2))*q_prime + 0.5
        values, vectors = np.linalg.eigh(C)
        lower, upper = values[[0, -1]]
        template = vectors.conj().T @ T @ vectors
        weights = vectors.conj().T @ W @ vectors
        # 4l pairs the two soft-direction moments of this same full response.
        soft_mass = abs(vectors.conj().T @ u)**2
        mean_c = soft_mass @ values
        var_c = soft_mass @ (values-mean_c)**2
        mean_z = soft_mass @ (1/values)
        var_z = soft_mass @ (1/values-mean_z)**2
        self.assertLessEqual(mean_z**2 + var_z, eta*math.sqrt(var_z) + 1e-11)
        reciprocal = 1/eta
        terms = (soft_mass @ ((upper-values)*(values-reciprocal)**2/values),
                 (mean_c-upper/2-reciprocal)**2, upper*reciprocal**2*(eta/2-mean_z),
                 var_c-reciprocal**2)
        self.assertGreaterEqual(min(terms), -1e-11)
        self.assertAlmostEqual(sum(terms), upper**2/4-upper/(2*eta)-reciprocal**2)
        self.assertGreaterEqual(eta*upper, 1+math.sqrt(5))

        defect = weights - np.diag((values-1)**2/2)
        off_template = template.copy()
        np.fill_diagonal(off_template, 0)
        t = 1-1/values
        energy_weights = np.add.outer(values, values)/np.multiply.outer(values, values)**2
        energy = np.sum(energy_weights * abs(defect)**2)
        self.assertAlmostEqual(energy, -np.sum(np.add.outer(t, t)*off_template*defect.T).real)
        self.assertAlmostEqual(np.trace(defect).real, (1j*np.trace(H@(C@W-W@C))).real)
        for i, value in enumerate(values):
            other = np.arange(len(values)) != i
            transfers = template[i, other]*weights[other, i]/(value-values[other])
            self.assertAlmostEqual(weights[i, i].real/value**2 - (1-1/value)**2/2,
                                   2*transfers.real.sum(), places=8)
        inv_root = (vectors / np.sqrt(target-values**2/2)) @ vectors.conj().T
        eigenvalue = np.linalg.eigvalsh(inv_root@W@inv_root)[-1]
        partial = np.zeros_like(W)
        moment = np.trace((identity-Z)@(identity-Z)).real/2
        denom = (target-upper**2/2)*(target-lower**2/2)
        rho = np.linalg.norm(cayley@cayley, ord=2)**2
        self.assertLess(rho, 1)
        factor = math.sqrt(5*(1+eta**2))
        physical_margin = factor*q_prime*identity-D
        for order in range(1, 5):
            partial = forced + cayley@partial@cayley.conj().T
            if order % 2 == 0:
                trace = np.trace(partial).real
                trace_error = trace*rho**(order//2)/(1-rho**(order//2))
                margin = factor*(np.trace(X@X).real+2*trace)*identity/4 - (C@C-identity)/2 - partial
                power = np.linalg.matrix_power(cayley, order)
                delta = power @ W @ power.conj().T
                source = power @ X @ K @ X @ power.conj().T
                np.testing.assert_allclose(A@delta+delta@A.conj().T, source, atol=1e-10)
                np.testing.assert_allclose(physical_margin-margin,
                                           factor*np.trace(delta)*identity/2-delta, atol=1e-10)
                difference = np.linalg.eigvalsh(physical_margin-margin)
                self.assertGreaterEqual(difference[0], -1e-10)
                self.assertLessEqual(difference[-1], factor*trace_error/2 + 1e-10)
            low = np.linalg.eigvalsh(inv_root@partial@inv_root)[-1]
            remainder = (target*(trace_w-np.trace(partial).real)
                         - (upper*lower)**2/2*(moment-np.trace(Z@partial@Z).real))
            self.assertLessEqual(low, eigenvalue + 1e-11)
            self.assertLessEqual(eigenvalue, low + remainder/denom + 1e-11)
        self.assertLess(low + remainder/denom, 1)

    def test_two_dark_wall_exceeds_every_soft_ancilla_wall(self) -> None:
        # Theorem 4e at t=2. This polynomial is for C' itself, before division by q'.
        coeffs = [116654054592, -290090235756, 29473813321, 40004536552, 2941480128]
        q_prime = Fraction(585725, 788768)
        points = [-1, Fraction(-1, 5), 0, Fraction(9, 4), Fraction(5, 2)]
        self.assertEqual([sum(c*x**k for k, c in enumerate(reversed(coeffs))) > 0 for x in points],
                         [True, False, True, False, True])
        self.assertGreater(Fraction(9, 4), 3 * q_prime)
        root = max(np.roots(coeffs).real)
        wall = (root / float(q_prime)) ** 2
        self.assertAlmostEqual(wall, 9.6868759069, places=8)

        coupling = np.array([[2, 0], [2, 2]])
        zero = np.zeros((2, 2))
        H = np.block([[zero, -1j * coupling], [1j * coupling.T, zero]])
        u, v = np.eye(4)[:2]
        got = co.overhead(H, 1 - 1e-10, (u + v) / math.sqrt(2),
                          (u - v) / math.sqrt(2), nu=1e12)
        self.assertAlmostEqual(got["q_prime"], float(q_prime), places=8)
        self.assertAlmostEqual(got["L"], wall, places=7)

    def test_two_dark_wall_lyapunov_and_budget_certificate(self) -> None:
        try:
            import sympy as sp
        except ImportError:
            self.skipTest("SymPy required for the polynomial certificate")

        t = sp.Symbol("t")
        z = t**2
        identity = sp.eye(4)
        T = sp.diag(1, -1, 0, 0)
        A = sp.Matrix([[0, 0, t, 0], [0, 2, t, t], [-t, -t, 1, 0], [0, -t, 0, 1]])
        a, b, c, d = 4, 5 + 3*z, 2 + 5*z, z*(2 + z)
        w = (2*d*(a*b*c - a*a*d - c*c)).expand()
        powers = [identity]
        for coefficient in (a, b, c):
            powers.append((coefficient*identity - A*powers[-1]).expand())
        powers.reverse()  # Coefficients of adj(sI+A), constant first.
        weights = sp.Matrix([[a*b-c, 0, -a*d, 0], [0, a*d, 0, -c*d],
                             [-a*d, 0, c*d, 0], [0, -c*d, 0, d*(b*c-a*d)]])

        def numerator(forcing):
            return sum((weights[j, k] * powers[j] * forcing * powers[k].T
                        for j in range(4) for k in range(4) if weights[j, k]),
                       sp.zeros(4)).expand()

        N = numerator(2*identity)
        E = numerator(T*N + N*T)
        self.assertEqual((A*N + N*A.T - 2*w*identity).expand(), sp.zeros(4))
        self.assertEqual((A*E + E*A.T - w*(T*N + N*T)).expand(), sp.zeros(4))
        slope = (E[0, 0] - E[1, 1]) / 2
        intensity = (N[0, 0] + N[1, 1]) / 2
        endpoint = E.subs(t, 2) / w.subs(t, 2)**2
        self.assertEqual((endpoint[0, 0] - endpoint[1, 1]) / 2, sp.Rational(585725, 788768))
        _, primitive = endpoint.charpoly().as_poly().clear_denoms(convert=True)
        self.assertEqual(primitive.primitive()[1].all_coeffs(),
                         [116654054592, -290090235756, 29473813321, 40004536552, 2941480128])
        for metric, scale, degree, minima in ((identity, 1, 18, (2056, 5336)),
                                               (N, intensity, 26, (97024, 228224))):
            for sign, expected_minimum in zip((-1, 1), minima):
                margin = (11*(1+2*z)*slope*metric + sign*5*(1+z)*scale*E).expand()
                minimum_by_order = []
                for k in range(1, 5):
                    minor = sp.Poly(margin[:k, :k].det(method="domain-ge"), t)
                    self.assertEqual(minor.degree(), degree*k)
                    minimum_by_order.append(min(minor.coeffs()))
                self.assertEqual(min(minimum_by_order), expected_minimum)

        # Compare the closed endpoint matrices with the engine from the stable side.
        u, v = np.eye(4)[:2]
        e, f = (u + v) / math.sqrt(2), (u - v) / math.sqrt(2)
        for strength, noise in ((0.5, 0), (1, 3), (2, 1e12)):
            weight = float(w.subs(t, strength))
            C = np.array(N.subs(t, strength), dtype=float) / weight
            D = np.array(E.subs(t, strength), dtype=float) / weight**2
            H = -1j * np.array(A.subs(t, strength) - identity + T, dtype=float)
            got = co.overhead(H, 1 - 1e-10, e, f, nu=noise)
            np.testing.assert_allclose(got["C"], C, atol=1e-8, rtol=1e-8)
            np.testing.assert_allclose(got["dC"], D, atol=1e-8, rtol=1e-8)
            # Whiten the endpoint pencil before taking its four real roots.
            lower = np.linalg.cholesky(C + noise*np.eye(4))
            left = np.linalg.solve(lower, D)
            pencil = np.linalg.solve(lower, left.T).T
            radius = max(abs(np.linalg.eigvalsh(pencil)))
            wall = ((C[0, 0] + C[1, 1] + 2*noise)*radius / (D[0, 0] - D[1, 1]))**2
            self.assertAlmostEqual(got["L"], wall, places=7)

    def test_ancilla_infinite_noise_exceeds_four_times_one_plus_eta_squared(self) -> None:
        # At g=9/10, h=3/10 the block derivative gives
        # ||C'||_op / q' = (15655 + sqrt(241518121)) / 14543,
        # and 25 (15655 + sqrt(K))^2 - 109 * 14543^2 > 0, so L(∞) > 4(1+h^2).
        A, K, B = 15655, 241518121, 14543
        constant = 25 * (A * A + K) - 109 * B * B
        self.assertLess(constant, 0)
        gap = (50 * A) ** 2 * K - (-constant) ** 2
        self.assertGreater(gap, 0)
        H, e, f = co.ancilla_family(0.3)
        _T, _C, dC = co.stationary_pair(H, 0.9, e, f)
        op = float(np.max(np.abs(np.linalg.eigvalsh(dC))))
        qp = float(np.real(np.vdot(e, dC @ f)))
        self.assertAlmostEqual(op / qp, (A + math.sqrt(K)) / B, places=9)
        self.assertGreater((op / qp) ** 2, 4.0 * (1.0 + 0.09))

    def test_ancilla_middle_factor_stays_inside_three_quarters(self) -> None:
        for g, h in ((0.2, 0.3), (0.9, 0.3), (0.99, 0.5005), (0.5, 2.0)):
            H, e, f = co.ancilla_family(h)
            T, C, dC = co.stationary_pair(H, g, e, f)
            Z = np.linalg.inv(C)
            M = Z @ (C + g * dC) @ Z
            M = 0.5 * (M + M.conj().T)
            got = np.linalg.eigvalsh(M)
            dev = (g ** 2) * h / ((2.0 - g) ** 2 + 4.0 * h * h)
            expect = np.array([1.0 - dev, 1.0, 1.0 + dev])
            self.assertLess(np.max(np.abs(np.sort(got) - expect)), 1e-8)
            self.assertGreater(float(got.min()), 0.75)
            self.assertLess(float(got.max()), 1.25)
            A = np.eye(3) - g * T + 1j * H
            P = Z - A.conj().T / 2
            right = 0.5 * (Z @ (Z + g * T) + (Z + g * T) @ Z)
            self.assertLess(np.linalg.norm(P @ M + M @ P.conj().T - right), 1e-8)
        # The AM-GM value is attained at h = (2-g)/2.
        g = 0.9
        h = 0.5 * (2.0 - g)
        H, e, f = co.ancilla_family(h)
        T, C, dC = co.stationary_pair(H, g, e, f)
        Z = np.linalg.inv(C)
        M = Z @ (C + g * dC) @ Z
        dev = float(np.max(np.abs(np.linalg.eigvalsh(0.5 * (M + M.conj().T)) - 1.0)))
        self.assertAlmostEqual(dev, g * g / (4.0 * (2.0 - g)), places=8)

    def test_middle_factor_exceeds_ancilla_cap_on_third_mode(self) -> None:
        g = Fraction(1, 5)
        s = g * g
        defect = 7 * s * (5 - s) * (3 * s + 10) / (s * s - 5 * s + 50) ** 2
        cap = g * g / (4 * (2 - g))
        self.assertEqual(defect, Fraction(1372525, 242206969))
        self.assertEqual(defect - cap, Fraction(4847531, 43597254420))
        self.assertGreater(defect, cap)

        e, f, w = np.eye(3)
        H = 1j * (np.outer(w, e) - np.outer(e, w))
        _, C, dC = co.stationary_pair(H, float(g), e, f)
        Zw = np.linalg.solve(C, w)
        observed = np.vdot(Zw, (C + float(g) * dC) @ Zw).real - 1
        self.assertAlmostEqual(observed, float(defect), places=12)
        self.assertGreater(observed, float(cap))

    def test_quarter_cap_601_over_1000_certificate(self) -> None:
        """Middle-factor defect cap, Theorem 6. Enclose every feasible (m, s, h), including cell endpoints."""
        k = Fraction(1000, 601)
        r = Fraction(669, 1000)
        self.assertLessEqual(Fraction(601, 1000), 4*r/(4 + r*r))

        def sqrt_upper(x: Fraction) -> Fraction:
            grid = 10**8
            return Fraction(math.isqrt(x.numerator * grid**2 // x.denominator) + 1, grid)

        for i in range(256):
            lo = 1 + (2*r - 1)*Fraction(i, 256)
            hi = 1 + (2*r - 1)*Fraction(i + 1, 256)
            s = r**2 + (hi - r)**2
            for _ in range(12):
                d = 2 - k * lo + s / 4
                if d < 0:
                    break
                # Find an upper bound for the second largest negative magnitude.
                low, high = Fraction(0), r
                root = sqrt_upper(d)
                for _ in range(18):
                    b = (low + high) / 2
                    if 2 * k * b > (1 + root - b / 2)**2:
                        high = b
                    else:
                        low = b
                s = min(s, r**2 + (hi - r) * high)

            radicand = s * (2 - k * lo + s / 4)
            if radicand < 0:
                continue
            width = sqrt_upper(radicand)
            v = (hi - 1)**2
            self.assertLess(s, 1 - v)
            vertex = -s / (1 - v - s)
            h = max(-s / 2 - width, min(vertex, -s / 2 + width))
            upper = 1 + (h*h - 2*h + v) / (2*(1-v)) - h*h / (2*s)
            self.assertLess(upper, k, msg=f"mass interval [{lo}, {hi}]")

    def test_middle_factor_defect_identity_and_ancilla_cap(self) -> None:
        rng = np.random.default_rng(7)

        def defects(H, e, f, g):
            T, C, dC = co.stationary_pair(H, g, e, f)
            Z = np.linalg.inv(C)
            M = Z @ (C + g * dC) @ Z
            ev, vec = np.linalg.eigh(0.5 * (M + M.conj().T))
            cap = g * g / (4.0 * (2.0 - g))
            for k in range(len(e)):
                v = vec[:, k]
                z = float(np.real(np.vdot(v, Z @ v)))
                t = float(np.real(np.vdot(v, T @ v)))
                imag = float(np.imag(np.vdot(Z @ v, H @ v)))
                den = 2.0 * z - 1.0 + g * t
                num = 1.0 - z - g * t - imag
                self.assertAlmostEqual(float(ev[k] - 1.0), num / den, places=8)
                self.assertLessEqual(abs(float(ev[k] - 1.0)), cap + 1e-8)

        for n in (2, 3, 4):
            for _ in range(8):
                h = float(10 ** rng.uniform(-1.0, 1.0))
                H = co.random_hamiltonian(n, h, rng)
                Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
                defects(H, Q[:, 0], Q[:, 1], float(rng.uniform(0.05, 0.97)))

    def test_universal_bound_and_its_two_lemmas_on_random_instances(self) -> None:
        rng = np.random.default_rng(3)
        for _ in range(150):
            n = int(rng.integers(2, 7))
            k0, c = rng.uniform(0.5, 2.0), rng.uniform(0.3, 3.0)
            h = rng.uniform(0.0, 4.0) * k0
            g = rng.uniform(-0.9, 0.9) * k0
            nu = rng.uniform(0.5, 5.0)
            H = co.random_hamiltonian(n, h, rng)
            Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            out = co.overhead(H, g, Q[:, 0], Q[:, 1], nu=nu, k0=k0, c=c)
            self.assertGreaterEqual(out["L"], 1.0 - 1e-9)
            self.assertLessEqual(out["L"], co.universal_upper(g, h, nu, k0=k0, c=c))
            self.assertGreaterEqual(out["q_prime"], co.q_prime_lower(g, h, k0=k0, c=c) * (1 - 1e-9))
            # ||C'||_F^2 <= beta^2 q' in units k0 = c = 1.
            frob = float(np.sum(np.abs(out["dC"]) ** 2)) * (k0 / c) ** 2
            self.assertLessEqual(frob, co.beta_squared(abs(g) / k0) * out["q_prime"] * (k0 / c) * (1 + 1e-9))
            # Spectrum of C between c k0 / (k0 + |g|) and c k0 / (k0 - |g|).
            ev = np.linalg.eigvalsh(out["C"])
            self.assertGreaterEqual(ev[0], c * k0 / (k0 + abs(g)) * (1 - 1e-9))
            self.assertLessEqual(ev[-1], c * k0 / (k0 - abs(g)) * (1 + 1e-9))

    def test_noise_ratio_endpoint_principle(self) -> None:
        # For a fixed instance, L(nu) never exceeds the larger of its nu -> 0 and nu -> infinity limits.
        rng = np.random.default_rng(4)
        for _ in range(40):
            n = int(rng.integers(2, 6))
            H = co.random_hamiltonian(n, rng.uniform(0.0, 3.0), rng)
            g = rng.uniform(-0.9, 0.9)
            Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            ends = max(co.overhead(H, g, Q[:, 0], Q[:, 1], nu=1e-9)["L"],
                       co.overhead(H, g, Q[:, 0], Q[:, 1], nu=1e9)["L"])
            for nu in (0.05, 0.5, 2.0, 30.0):
                self.assertLessEqual(co.overhead(H, g, Q[:, 0], Q[:, 1], nu=nu)["L"], ends * (1 + 1e-6))


    def test_only_the_spectral_window_can_beat_one_plus_eta_squared(self) -> None:
        # Outside 1/√s < λ < 2/√s, or once an eigenvalue drops to −1/√s, L is at most s.
        rng = np.random.default_rng(11)
        for _ in range(40):
            n = int(rng.integers(2, 7))
            eta = float(rng.uniform(0.2, 8.0))
            levels = np.sort(rng.uniform(-eta, eta, n))
            levels[0], levels[-1] = -eta, eta
            Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            spec = co.zero_coupling_spectrum(levels, Q[:, 0], Q[:, 1])
            if spec["forced"]:
                self.assertLessEqual(spec["L"], spec["s"] * (1 + 1e-8))
        # The detuned pair sits on the boundary λ = 1/√s, y = 2/s.
        edge = co.zero_coupling_spectrum([-2.0, 2.0], np.array([1, 0], complex), np.array([0, 1], complex))
        self.assertAlmostEqual(edge["lambda"] * math.sqrt(edge["s"]), 1.0, places=12)
        self.assertAlmostEqual(edge["y"] * edge["s"], 2.0, places=12)
        self.assertAlmostEqual(edge["c_P"], 0.0, places=12)
        # At the threshold the dangerous lean lowers L through order ε⁴, with coefficient −384.
        ratios = []
        for eps in (0.01, 0.005, 0.0025):
            levels, e, f = co.three_mode_family(2.0 * math.sqrt(2.0), eps, 0.0)
            spec = co.zero_coupling_spectrum(levels, e, f)
            self.assertLess(spec["L"], spec["s"])
            ratios.append((spec["L"] - spec["s"]) / eps ** 4)
        self.assertAlmostEqual(ratios[-1], -384.0, delta=0.05)
        # Past the threshold the same lean enters the window and the excess is real.
        # L exceeds s there; (c_P/y)^2 is larger, so the full-pair ratio stays under s.
        over = co.zero_coupling_spectrum(*co.three_mode_family(3.2, 0.07, 0.0))
        self.assertGreater(over["L"], over["s"])
        self.assertEqual(over["forced"], 0.0)
        self.assertGreater(over["lambda"], 1.0 / math.sqrt(over["s"]))
        self.assertGreater(over["mu_min"], -1.0 / math.sqrt(over["s"]))
        excess = over["L"] / over["s"] - 1.0
        common = (over["c_P"] / over["y"]) ** 2
        self.assertGreater(common, excess)
        # A wider lean at η = 2.9 lifts the floor and leaves L under s.
        split = co.zero_coupling_spectrum(*co.three_mode_family(2.9, 0.05, 0.0))
        self.assertGreater(split["mu_min"], -1.0 / math.sqrt(split["s"]))
        self.assertLess(split["L"], split["s"])
        # The signed pullback of g along v, on an explicit second port at η = 2√2,
        # sits above −1/3 by 144448/110084925. The matrix still has a root below −1/3.
        h = math.sqrt(2.0)
        eps = 0.02
        th = np.array([-h, 0.0, h])
        v = np.sqrt(np.array([(1 - eps) / 2, eps, (1 - eps) / 2], dtype=float))
        beta = 0.1
        ratio = v[1] / v[0]
        u = np.array([1.0, 1j * beta, -1.0 - 1j * beta * ratio], dtype=complex)
        u = u / np.linalg.norm(u)
        delta = (1 + h * h - th * th) + 2j * th
        gamma = (2.0 + 1j * th) / delta
        xi = v * gamma
        xi = xi / np.linalg.norm(xi)
        K = 1.0 / (1.0 + 1j * (th[:, None] - th[None, :]))
        T = np.outer(u, u.conj()) - np.outer(v, v.conj())
        X = 0.5 * ((T * K) + (T * K).conj().T)
        witness = float(np.real(np.vdot(xi, X @ xi)))
        mu = float(np.linalg.eigvalsh(X)[0])
        self.assertGreater(witness, -1.0 / 3.0)
        self.assertLess(mu, -1.0 / 3.0)
        self.assertAlmostEqual(witness + 1.0 / 3.0, 144448 / 110084925, places=10)
        z = X @ xi
        ray = float(np.real(np.vdot(z, X @ z) / np.vdot(z, z)))
        self.assertAlmostEqual(ray + 1.0 / 3.0, -1763167642622653 / 1999889231441811750, places=12)
        q2 = float(np.real(np.vdot(z, z)))
        q3 = float(np.real(np.vdot(z, X @ z)))
        num = np.array([[witness, q2], [q2, q3]])
        den = np.array([[1.0, witness], [witness, q2]])
        ev, evec = np.linalg.eigh(0.5 * (den + den.T))
        mask = ev > 1e-12
        scale = np.sqrt(ev[mask])
        basis = evec[:, mask]
        pencil = (basis.T @ num @ basis) / np.outer(scale, scale)
        self.assertLess(float(np.linalg.eigvalsh(0.5 * (pencil + pencil.T))[0]), -1.0 / 3.0)
        # On the middle ray the port-plane compression is above the floor and the
        # exterior coupling is what pulls the full eigenvalue back under it.
        levels, e, f = co.three_mode_family(2.0 * math.sqrt(2.0), 0.2, 0.0)
        w = np.asarray(levels, dtype=float)
        T = co.coupling_template(e, f)
        X = T / (1.0 + 0.5j * (w[:, None] - w[None, :]))
        X = 0.5 * (X + X.conj().T)
        floor = -1.0 / 3.0
        plane = np.array(
            [[np.vdot(e, X @ e), np.vdot(e, X @ f)], [np.vdot(f, X @ e), np.vdot(f, X @ f)]],
            dtype=complex,
        )
        plane = 0.5 * (plane + plane.conj().T)
        self.assertGreater(float(np.linalg.eigvalsh(plane)[0]), floor)
        self.assertLess(float(np.linalg.eigvalsh(X)[0]), floor)
        # Incoherent ports: u and v on disjoint levels. The pullback of g along v
        # stays under the floor through η = 2√2 (Theorem 10).
        h = math.sqrt(2.0)
        th = np.array([-h, 0.0, h])
        u = np.array([1.0, 0.0, 0.0], dtype=complex)
        v = np.array([0.0, math.sqrt(0.5), math.sqrt(0.5)], dtype=complex)
        alpha = 0.5 * math.atan(2.0 * h)
        ca, sa = math.cos(alpha), math.sin(alpha)
        gamma = np.empty(3, dtype=complex)
        for i, x in enumerate(th):
            aa = 1.0 + 1j * x
            gamma[i] = ((aa * ca + h * sa) / (aa * aa + h * h)) / ca
        self.assertGreaterEqual(float(np.min(np.abs(gamma) ** 2)), 1.0 / 3.0 - 1e-12)
        xi = v * gamma
        xi = xi / np.linalg.norm(xi)
        e = (u + v) / math.sqrt(2.0)
        f = (u - v) / math.sqrt(2.0)
        T = np.outer(e, f.conj()) + np.outer(f, e.conj())
        K = 1.0 / (1.0 + 1j * (th[:, None] - th[None, :]))
        X = 0.5 * ((T * K) + (T * K).conj().T)
        self.assertLessEqual(float(np.real(np.vdot(xi, X @ xi))), -1.0 / 3.0 + 1e-12)
        # Spread weights, not a vertex. Cauchy–Schwarz still keeps the pullback under the floor.
        spread = np.array([-h, -0.3, 0.4, h, 0.0])
        vw = np.sqrt(np.array([0.25, 0.25, 0.25, 0.25, 0.0]))
        uu = np.zeros(5, dtype=complex)
        uu[-1] = 1.0
        gg = np.empty(5, dtype=complex)
        for i, x in enumerate(spread):
            aa = 1.0 + 1j * x
            gg[i] = ((aa * ca + h * sa) / (aa * aa + h * h)) / ca
        xi = vw * gg
        xi = xi / np.linalg.norm(xi)
        ee = (uu + vw) / math.sqrt(2.0)
        ff = (uu - vw) / math.sqrt(2.0)
        Ts = np.outer(ee, ff.conj()) + np.outer(ff, ee.conj())
        Ks = 1.0 / (1.0 + 1j * (spread[:, None] - spread[None, :]))
        Xs = 0.5 * ((Ts * Ks) + (Ts * Ks).conj().T)
        self.assertLessEqual(float(np.real(np.vdot(xi, Xs @ xi))), -1.0 / 3.0 + 1e-12)
        self.assertLess(float(np.linalg.eigvalsh(Xs)[0]), -1.0 / 3.0)
        # At and below the threshold the same lean keeps the bottom eigenvalue
        # on or under the floor -1/sqrt(s). Above it, a small lean lifts the floor.
        for eta, eps, lifts in (
            (2.0, 0.3, False),
            (2.0 * math.sqrt(2.0), 0.2, False),
            (3.2, 0.05, True),
        ):
            spec = co.zero_coupling_spectrum(*co.three_mode_family(eta, eps, 0.0))
            floor = -1.0 / math.sqrt(spec["s"])
            if lifts:
                self.assertGreater(spec["mu_min"], floor)
            else:
                self.assertLessEqual(spec["mu_min"], floor + 1e-9)

    def test_threshold_floor_chain(self) -> None:
        # Algebraic overlap identities, the incoherent floor, the middle ray,
        # and the coherent pencil. theory/acquisition/coactivity-overhead-bound.md
        # Theorems 8–10.
        def overlaps(h, x):
            alpha = 0.5 * math.atan(2.0 * h)
            ca, sa = math.cos(alpha), math.sin(alpha)
            aa = 1.0 + 1j * x
            delta = aa * aa + h * h
            gamma = ((aa * ca + h * sa) / delta) / ca
            mu = ((h * ca - aa * sa) / delta) / sa
            return gamma, mu

        for h in (0.4, 0.8, 1.0, math.sqrt(2.0)):
            r = math.sqrt(1.0 + 4.0 * h * h)
            d = 0.5 * (1.0 + r)
            dm = 0.5 * (r - 1.0)
            a = 1.0 / r
            for x in np.linspace(-h, h, 9):
                gamma, mu = overlaps(h, x)
                capital = (1.0 + h * h - x * x) ** 2 + 4.0 * x * x
                gram = (h * h - x * x) * (1.0 - d * (h * h - x * x)) / (r * capital)
                signed = (h * h - x * x) * (2.0 - (h * h - x * x)) / (r * capital)
                self.assertAlmostEqual(abs(gamma) ** 2 - 0.5 * (1.0 + a), gram, places=12)
                self.assertAlmostEqual(abs(gamma) ** 2 - abs(mu) ** 2 - a, signed, places=12)
                self.assertGreaterEqual(abs(gamma) ** 2 + 1e-12, a)
        # Cutoff: z^3 + z = 1 is the root of η^6 + 16 η^2 - 64 = 0, and d h^2 = 1.
        z = 0.7
        for _ in range(40):
            z = z - (z ** 3 + z - 1.0) / (3.0 * z * z + 1.0)
        h = math.sqrt(z)
        eta0 = 2.0 * h
        self.assertAlmostEqual(eta0 ** 6 + 16.0 * eta0 ** 2 - 64.0, 0.0, places=12)
        r = math.sqrt(1.0 + 4.0 * h * h)
        self.assertAlmostEqual(0.5 * (1.0 + r) * h * h, 1.0, places=12)

        rng = np.random.default_rng(7)
        for n in (3, 4, 5):
            for _ in range(20):
                eta = float(rng.uniform(0.3, 2.0 * math.sqrt(2.0)))
                h = 0.5 * eta
                levels = np.concatenate(([-h], np.sort(rng.uniform(-h, h, n - 2)), [h]))
                assign = rng.integers(0, 2, n)
                if assign.min() == assign.max():
                    assign[0] = 0
                    assign[-1] = 1
                phase = rng.uniform(0.0, 2.0 * math.pi, n)
                u = np.zeros(n, dtype=complex)
                v = np.zeros(n, dtype=complex)
                u[assign == 0] = np.exp(1j * phase[assign == 0])
                v[assign == 1] = np.exp(1j * phase[assign == 1])
                u /= np.linalg.norm(u)
                v /= np.linalg.norm(v)
                gamma = np.array([overlaps(h, x)[0] for x in levels])
                xi = v * gamma
                xi /= np.linalg.norm(xi)
                e = (u + v) / math.sqrt(2.0)
                f = (u - v) / math.sqrt(2.0)
                template = np.outer(e, f.conj()) + np.outer(f, e.conj())
                kernel = 1.0 / (1.0 + 1j * (levels[:, None] - levels[None, :]))
                derivative = 0.5 * ((template * kernel) + (template * kernel).conj().T)
                floor = -1.0 / math.sqrt(1.0 + eta * eta)
                self.assertLessEqual(float(np.real(np.vdot(xi, derivative @ xi))), floor + 1e-9)
                self.assertLessEqual(float(np.linalg.eigvalsh(derivative)[0]), floor + 1e-9)

        def wave_norm(coeff: np.ndarray, sites: np.ndarray) -> float:
            acc = 0j
            for j in range(len(sites)):
                for ell in range(len(sites)):
                    acc += np.conj(coeff[j]) * coeff[ell] / (1.0 - 1j * (sites[ell] - sites[j]))
            return float(np.real(acc))

        for _ in range(15):
            eta = float(rng.uniform(0.4, 2.0 * math.sqrt(2.0)))
            h = 0.5 * eta
            sites = np.concatenate(([-h], np.sort(rng.uniform(-h, h, 2)), [h]))
            raw = rng.normal(size=(4, 2)) + 1j * rng.normal(size=(4, 2))
            frame, _ = np.linalg.qr(raw)
            eu, ev = frame[:, 0], frame[:, 1]
            u = (eu + ev) / math.sqrt(2.0)
            v = (eu - ev) / math.sqrt(2.0)
            gamma = np.array([overlaps(h, x)[0] for x in sites])
            xi = v * gamma
            template = np.outer(eu, ev.conj()) + np.outer(ev, eu.conj())
            kernel = 1.0 / (1.0 + 1j * (sites[:, None] - sites[None, :]))
            derivative = 0.5 * ((template * kernel) + (template * kernel).conj().T)
            floor = -1.0 / math.sqrt(1.0 + eta * eta)
            weights = np.abs(v) ** 2
            beta = np.conj(u) * v
            predicted = (
                wave_norm(beta * gamma, sites)
                - wave_norm(weights * gamma, sites)
                + (-floor) * float(np.real(np.vdot(xi, xi)))
            )
            actual = float(np.real(np.vdot(xi, (derivative - floor * np.eye(4)) @ xi)))
            self.assertAlmostEqual(predicted, actual, places=9)

        for eta, eps in ((1.7, 0.4), (2.0, 1.0), (2.5, 0.3), (2.0 * math.sqrt(2.0), 1.5)):
            spec = co.zero_coupling_spectrum(*co.three_mode_family(eta, eps, 0.0))
            self.assertLessEqual(spec["mu_min"], -1.0 / math.sqrt(spec["s"]) + 1e-9)
        past = co.zero_coupling_spectrum(*co.three_mode_family(3.2, 0.05, 0.0))
        self.assertGreater(past["mu_min"], -1.0 / math.sqrt(past["s"]))

        # Coherent witness: each pullback diagonal sits above the floor, the
        # cross term makes the pencil indefinite, and the matrix itself is under it.
        h = math.sqrt(2.0)
        th = np.array([-h, 0.0, h])
        vv = np.sqrt(np.array([(1.0 - 0.02) / 2.0, 0.02, (1.0 - 0.02) / 2.0]))
        beta = 0.1
        uu = np.array([1.0, 1j * beta, -1.0 - 1j * beta * vv[1] / vv[0]], dtype=complex)
        uu /= np.linalg.norm(uu)
        vv = vv.astype(complex)
        gamma = np.array([overlaps(h, x)[0] for x in th])
        mu = np.array([overlaps(h, x)[1] for x in th])
        columns = np.column_stack([vv * gamma, uu * mu])
        e = (uu + vv) / math.sqrt(2.0)
        f = (uu - vv) / math.sqrt(2.0)
        template = np.outer(e, f.conj()) + np.outer(f, e.conj())
        kernel = 1.0 / (1.0 + 1j * (th[:, None] - th[None, :]))
        derivative = 0.5 * ((template * kernel) + (template * kernel).conj().T)
        pencil = columns.conj().T @ (derivative + np.eye(3) / 3.0) @ columns
        pencil = 0.5 * (pencil + pencil.conj().T)
        self.assertGreater(float(np.real(pencil[0, 0])), 0.0)
        self.assertGreater(float(np.real(pencil[1, 1])), 0.0)
        self.assertLess(float(np.real(np.linalg.det(pencil))), 0.0)
        self.assertLess(float(np.linalg.eigvalsh(derivative)[0]), -1.0 / 3.0)
        # At h² = 2 the real part is 6/D(x), hence positive.
        for x in np.linspace(-h, h, 11):
            gamma_x, _mu_x = overlaps(h, x)
            capital = (1.0 + h * h - x * x) ** 2 + 4.0 * x * x
            self.assertAlmostEqual(float(np.real(gamma_x)), 6.0 / capital, places=12)
            self.assertGreater(float(np.real(gamma_x)), 0.0)
        # Theorem 11: symmetric middle mass, u on the endpoints only.
        for mass in (0.0, 0.2, 0.5, 0.8):
            sm = math.sqrt(max(0.0, (1.0 - mass * mass) / 2.0))
            vv = np.array([sm, mass, sm], dtype=complex)
            uu = np.array([-1.0, 0.0, 1.0]) / math.sqrt(2.0)
            cc = np.array([(2.0 + 1j * x) / ((1.0 + 1j * x) ** 2 + 2.0) for x in th])
            TT = np.outer(uu, uu.conj()) - np.outer(vv, vv.conj())
            KK = 1.0 / (1.0 + 1j * (th[:, None] - th[None, :]))
            XX = 0.5 * ((TT * KK) + (TT * KK).conj().T)
            pp = XX @ (vv * cc)
            got = float(np.real(np.vdot(pp, XX @ pp) + np.vdot(pp, pp) / 3.0))
            predicted = -4.0 * mass ** 2 * (
                20.0 * mass ** 6 + 12.0 * mass ** 4 + 19.0 * mass ** 2 + 3.0
            ) / 729.0
            self.assertAlmostEqual(got, predicted, places=12)
            self.assertLessEqual(got, 1e-15)
        # Theorem 12: P is nonnegative because its degree-(10, 6) Bernstein coefficients are.
        terms = {
            (4, 3): 20, (4, 2): 60, (4, 1): 60, (4, 0): 20,
            (3, 3): -130, (3, 2): -132, (3, 1): 10, (3, 0): 12,
            (2, 3): 226, (2, 2): -30, (2, 1): -21, (2, 0): 19,
            (1, 3): -122, (1, 2): 96, (1, 1): -55, (1, 0): 3,
            (0, 3): 6, (0, 2): 6, (0, 1): 6,
        }
        degree_q, degree_z = 10, 6
        worst = None
        for i in range(degree_q + 1):
            for j in range(degree_z + 1):
                coeff = 0.0
                for (k, ell), value in terms.items():
                    if k <= i and ell <= j:
                        coeff += (
                            value
                            * math.comb(i, k) / math.comb(degree_q, k)
                            * math.comb(j, ell) / math.comb(degree_z, ell)
                        )
                worst = coeff if worst is None else min(worst, coeff)
        self.assertGreaterEqual(worst, -1e-12)

    def test_sign_flip_does_not_force_a_ratio_above_the_bound(self) -> None:
        levels, e, f = co.three_mode_family(3.2, 0.07, 0.0)
        direct = co.zero_coupling_spectrum(levels, e, f)
        flipped = co.zero_coupling_spectrum(levels, e, -f)
        self.assertGreater(direct["L"], direct["s"])
        self.assertAlmostEqual(direct["L"], flipped["L"], places=9)
        self.assertEqual(direct["forced"], 0.0)
        self.assertEqual(flipped["forced"], 0.0)

    def test_off_center_symmetric_witness(self) -> None:
        # Theorem 13: P(q, 2v) has nonnegative Bernstein coefficients on the unit square.
        from math import comb
        terms = {
            (3, 4): 16, (2, 4): -32, (1, 4): 20, (0, 4): -4,
            (3, 3): -79, (2, 3): 245, (1, 3): -140, (0, 3): 28,
            (3, 2): 313, (2, 2): -551, (1, 2): 410, (0, 2): -64,
            (3, 1): -636, (2, 1): 648, (1, 1): -114, (0, 1): 156,
            (3, 0): 720, (2, 0): 432, (1, 0): 684, (0, 0): 108,
        }
        degree = 4
        worst = 0
        for iq in range(degree + 1):
            for iv in range(degree + 1):
                coeff = 0.0
                for (i, j), raw in terms.items():
                    if i > iq or j > iv:
                        continue
                    # z = 2v contributes 2^j, then Bernstein elevation.
                    coeff += raw * (2 ** j) * comb(iq, i) / comb(degree, i) * comb(iv, j) / comb(degree, j)
                worst = min(worst, coeff)
                self.assertGreaterEqual(coeff, -1e-9)
        self.assertGreaterEqual(worst, -1e-9)
        # The closed form matches a direct resolvent evaluation.
        q, s = 0.2, 0.5
        z = s * s
        poly = 0.0
        for (i, j), raw in terms.items():
            poly += raw * q ** i * z ** j
        quad = s ** 4 - 2 * s * s + 9
        predicted = -q * poly / (81 * quad * quad)
        alpha = math.sqrt((1 - q) / 2)
        beta = math.sqrt(q)
        g = alpha * beta
        xs = np.array([-math.sqrt(2), s, math.sqrt(2)])
        template = np.array(
            [[q / 2, -g, (q - 2) / 2], [-g, -q, -g], [(q - 2) / 2, -g, q / 2]],
            dtype=complex,
        )
        response = template / (1 + 1j * (xs[:, None] - xs[None, :]))
        def overlap(x):
            return (2 + 1j * x) / ((1 + 1j * x) ** 2 + 2)
        port = np.array([alpha, beta, alpha]) * np.array([overlap(x) for x in xs])
        image = response @ port
        got = float(np.real(np.vdot(image, response @ image) + np.vdot(image, image) / 3))
        self.assertAlmostEqual(got, predicted, places=12)
        self.assertLessEqual(predicted, 0.0)

    def test_cross_product_unequal_mass_witness(self) -> None:
        # Theorem 12b: three threshold levels, arbitrary endpoint imbalance s,
        # cross-product positive port u along v x n_1.
        # R(q, s) - 12/5 has nonnegative exact rational Bernstein coefficients in degree (6, 4).
        from fractions import Fraction
        from math import comb

        terms = {
            (4, 2): 72, (3, 2): -180, (2, 2): 162, (1, 2): -63, (0, 2): 9,
            (4, 1): 272, (3, 1): -660, (2, 1): 625, (1, 1): -291, (0, 1): 54,
            (4, 0): 160, (3, 0): -240, (2, 0): 194, (1, 0): -78, (0, 0): 18,
        }
        dq, ds = 6, 4
        worst = None
        for iq in range(dq + 1):
            for is_ in range(ds + 1):
                coeff = Fraction(-12, 5)
                for (kq, ks), val in terms.items():
                    if kq <= iq and ks <= is_:
                        coeff += (
                            Fraction(val)
                            * Fraction(comb(iq, kq), comb(dq, kq))
                            * Fraction(comb(is_, ks), comb(ds, ks))
                        )
                worst = coeff if worst is None else min(worst, coeff)
        self.assertEqual(worst, Fraction(0))

        # Direct resolvent spot-check across imbalanced (q, s) pairs.
        th = np.array([-math.sqrt(2.0), 0.0, math.sqrt(2.0)])
        cc = np.array([(2.0 + 1j * x) / ((1.0 + 1j * x) ** 2 + 2.0) for x in th])
        kk = 1.0 / (1.0 + 1j * (th[:, None] - th[None, :]))
        for q, s in ((0.0, 0.0), (0.0, 0.7), (0.25, 0.36), (0.6, 0.81), (0.85, 0.09)):
            t = math.sqrt(s)
            vm = math.sqrt(0.5 * (1.0 - q) * (1.0 - t))
            vp = math.sqrt(0.5 * (1.0 - q) * (1.0 + t))
            v0 = math.sqrt(q)
            vv = np.array([vm, v0, vp], dtype=complex)
            uu = np.array([-v0 * vm, 1.0 - q, -v0 * vp], dtype=complex) / math.sqrt(1.0 - q)
            tt = np.outer(uu, uu.conj()) - np.outer(vv, vv.conj())
            xx = 0.5 * ((tt * kk) + (tt * kk).conj().T)
            pp = xx @ (vv * cc)
            got = float(np.real(np.vdot(pp, xx @ pp) + np.vdot(pp, pp) / 3.0))
            r_val = sum(val * (q ** kq) * (s ** ks) for (kq, ks), val in terms.items())
            predicted = -4.0 * r_val / 729.0
            self.assertAlmostEqual(got, predicted, places=12)
            self.assertLessEqual(got, -16.0 / 1215.0 + 1e-12)


if __name__ == "__main__":
    unittest.main()
