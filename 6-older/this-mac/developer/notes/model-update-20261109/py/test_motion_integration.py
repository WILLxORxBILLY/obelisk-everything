"""Checks for MOTION-INTEGRATION.md: Markov chains, the gradient/circulation split, eigenvectors (the compass as
eigenbasis, clusters as slow eigenvectors, rotation as the phase of the lean's correlation), finite-speed noise
(nearest-neighbour, persistent heading, Brownian only as a limit), and the deterministic limit of the noisy field
law. Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B -m unittest test_motion_integration -v
Settings differ from the declared runs of FIELD-SIMULATION-PLAN.md."""
import cmath
import math
import random
import unittest

from field_law import ThresholdField
from field_law_stochastic import StochasticThresholdField
from motion import (chi2_upper, coherence_bound, continuous_ring_kernel, detailed_balance_violation,
                    entropy_production, hodge_split, lean, lean_correlation_exact, lean_correlation_series,
                    markov_order_G2, net_ring_current, persistent_walk_line, ring_chain, sample_chain,
                    sample_persistent_ring, stationary)

STEP = 2 * math.pi / 24          # one lattice cell of the compass, in radians


def sigmoid(x):
    return 1 / (1 + math.exp(-x)) if x > -700 else 0.0


# ================================================================== Markov chains: gradient and circulation
class MarkovGradientCirculation(unittest.TestCase):

    def test_MI1_every_chain_splits_into_a_reversible_gradient_part_and_a_circulating_part(self):
        """P = S + A, S = (P + P*)/2 reversible w.r.t. pi, A = (P - P*)/2 antisymmetric under pi; both keep pi;
        the stationary current is 2 pi_x A_xy; A = 0 exactly when detailed balance holds."""
        rng = random.Random(51)
        n = 8
        P = []
        for i in range(n):
            w = [rng.random() if (abs(i - j) % n in (0, 1, n - 1) or rng.random() < 0.2) else 0.0 for j in range(n)]
            t = sum(w)
            P.append([v / t for v in w])
        pi = stationary(P)
        S, A = hodge_split(P, pi)
        for i in range(n):
            self.assertAlmostEqual(sum(S[i]), 1.0, places=12)
            self.assertAlmostEqual(sum(A[i]), 0.0, places=12)
            for j in range(n):
                self.assertGreaterEqual(S[i][j], 0.0)
                self.assertAlmostEqual(pi[i] * S[i][j], pi[j] * S[j][i], places=12)
                self.assertAlmostEqual(pi[i] * A[i][j], -pi[j] * A[j][i], places=12)
                self.assertAlmostEqual(pi[i] * P[i][j] - pi[j] * P[j][i], 2 * pi[i] * A[i][j], places=12)
        for j in range(n):
            self.assertAlmostEqual(sum(pi[i] * S[i][j] for i in range(n)), pi[j], places=10)
            self.assertAlmostEqual(sum(pi[i] * A[i][j] for i in range(n)), 0.0, places=10)
        R = ring_chain(n, 0.25, 0.25)                    # a reversible chain has no circulating part
        _, A0 = hodge_split(R, stationary(R))
        self.assertLess(max(abs(v) for row in A0 for v in row), 1e-14)

    def test_MI2_relative_entropy_to_the_resting_state_never_rises_even_with_circulation(self):
        P = ring_chain(24, 0.3, 0.1)
        pi = stationary(P)
        p = [1.0] + [0.0] * 23
        prev = math.inf
        for _ in range(200):
            kl = sum(x * math.log(x / y) for x, y in zip(p, pi) if x > 0)
            self.assertLessEqual(kl, prev + 1e-12)
            prev = kl
            p = [sum(p[i] * P[i][j] for i in range(24)) for j in range(24)]


# ================================================================== eigenvectors
class Eigenvectors(unittest.TestCase):

    def test_MI3_the_compass_harmonics_are_the_eigenvectors_and_rotation_needs_circulation(self):
        for n in (4, 24):
            for (pl, pb) in ((0.3, 0.1), (0.2, 0.2), (0.1, 0.3)):
                P = ring_chain(n, pl, pb)
                for k in range(n):
                    v = [cmath.exp(2j * math.pi * k * j / n) for j in range(n)]
                    Pv = [sum(P[i][j] * v[j] for j in range(n)) for i in range(n)]
                    lam = (1 - pl - pb) + pl * cmath.exp(-2j * math.pi * k / n) + pb * cmath.exp(2j * math.pi * k / n)
                    for i in range(n):
                        self.assertAlmostEqual(Pv[i], lam * v[i], places=12)
                lam1 = (1 - pl - pb) + pl * cmath.exp(-2j * math.pi / n) + pb * cmath.exp(2j * math.pi / n)
                if pl == pb:
                    self.assertAlmostEqual(lam1.imag, 0.0, places=14)
                else:
                    self.assertEqual(lam1.imag < 0, pl > pb)      # loop order turns the lean to lower angle

    def test_MI4_coherence_bound_four_parts_against_twenty_four_cells_and_where_it_does_not_bind(self):
        for n in (4, 24):
            for r in (1.5, 3.0, 100.0):
                phi = 2 * math.pi / n
                re = -(r + 1.0) * (1 - math.cos(phi))
                im = -(r - 1.0) * math.sin(phi)
                self.assertAlmostEqual(abs(im) / abs(re), coherence_bound(n, n * math.log(r)), places=12)
        self.assertLessEqual(coherence_bound(4, 1e9), 1.0 + 1e-12)       # four parts: at most 1 rad per e-fold
        self.assertGreater(coherence_bound(24, 1e9), 7.59)               # 24 cells: up to 7.6 rad per e-fold
        # a full turn at the 24-cell ceiling keeps e^{-2 pi / 7.6} of the lean; at the 4-part ceiling e^{-2 pi}
        self.assertAlmostEqual(math.exp(-2 * math.pi / coherence_bound(24, 1e9)), 0.437, places=3)
        self.assertLess(math.exp(-2 * math.pi / coherence_bound(4, 1e9)), 0.002)
        # one deterministic cell per moment has |lambda_1| = 1: no decay at all. The bound is for jump
        # processes with finite affinity; a deterministic step has none, so the zero-noise field law is exempt.
        lam1 = sum(ring_chain(24, 1.0, 0.0)[0][j] * cmath.exp(2j * math.pi * j / 24) for j in range(24))
        self.assertAlmostEqual(abs(lam1), 1.0, places=14)

    def test_MI4b_in_discrete_moments_the_bound_does_not_bind_even_with_finite_driving(self):
        """Four parts, one step per moment, forward 0.95 and back 0.05 (both possible, so the driving is finite):
        a quarter turn per moment, decay by 0.9 per moment, 14.9 rad per e-fold, against the continuous-time
        ceiling of 0.90 for the same driving."""
        p, q = 0.95, 0.05
        P = ring_chain(4, p, q)
        lam1 = sum(P[0][j] * cmath.exp(2j * math.pi * j / 4) for j in range(4))
        self.assertAlmostEqual(lam1, -1j * (p - q), places=14)
        ratio = abs(cmath.phase(lam1)) / -math.log(abs(lam1))
        self.assertAlmostEqual(ratio, (math.pi / 2) / -math.log(0.9), places=12)
        self.assertGreater(ratio, 14.9)
        self.assertLess(coherence_bound(4, 4 * math.log(p / q)), 0.91)

    def test_MI5_clusters_are_the_sign_pattern_of_the_slowest_eigenvector(self):
        """Reversible chain with two wells (outer, inner): the second eigenvector changes sign exactly twice, at the
        barriers near output and input. Metastable sets from slow eigenvectors (PCCA+)."""
        n = 24
        U = [-2.0 * math.cos(2 * 2 * math.pi * j / n) for j in range(n)]
        P = [[0.0] * n for _ in range(n)]
        for j in range(n):
            for d in (-1, 1):
                k = (j + d) % n
                P[j][k] = 0.25 * min(1.0, math.exp(-(U[k] - U[j])))
            P[j][j] = 1 - sum(P[j])
        pi = stationary(P)
        sq = [math.sqrt(x) for x in pi]
        M = [[sq[i] * P[i][j] / sq[j] for j in range(n)] for i in range(n)]
        rng = random.Random(3)
        v = [rng.random() - 0.5 for _ in range(n)]
        for _ in range(20000):
            dot = sum(a * b for a, b in zip(v, sq))
            v = [a - dot * b for a, b in zip(v, sq)]
            w = [sum(M[i][j] * v[j] for j in range(n)) for i in range(n)]
            nrm = math.sqrt(sum(a * a for a in w))
            v = [a / nrm for a in w]
        f = [v[i] / sq[i] for i in range(n)]
        changes = [j for j in range(n) if (f[j] > 0) != (f[(j + 1) % n] > 0)]
        self.assertEqual(len(changes), 2)
        degs = sorted(15 * c + 7.5 for c in changes)
        self.assertLess(abs(degs[0] - 90), 16)
        self.assertLess(abs(degs[1] - 270), 16)


# ================================================================== motion at finite speed
class FiniteSpeedMotion(unittest.TestCase):

    def test_MI6_nearest_neighbour_noise_keeps_a_strict_cone_and_diffuses_inside_it(self):
        L, c = 1001, 500
        p = [0.0] * L
        p[c] = 1.0
        for t in range(1, 201):
            q = [0.0] * L
            for x in range(1, L - 1):
                if p[x]:
                    q[x] += 0.5 * p[x]
                    q[x - 1] += 0.25 * p[x]
                    q[x + 1] += 0.25 * p[x]
            p = q
            self.assertEqual(sum(p[x] for x in range(L) if abs(x - c) > t), 0.0)
            self.assertAlmostEqual(sum(p[x] * (x - c) ** 2 for x in range(L)), 0.5 * t, places=9)

    def test_MI7_continuous_time_jumps_leak_out_of_any_cone(self):
        """A continuous-time chain (and its Brownian limit) reaches every cell at once: exp(tL) > 0 everywhere."""
        k = continuous_ring_kernel(24, 0.3, 0.2, t=1.0)
        self.assertAlmostEqual(sum(k), 1.0, places=12)
        self.assertTrue(all(x > 0 for x in k))
        self.assertGreater(k[12], 0.0)                      # the far side, 12 cells away, after 0.5 expected jumps
        # exact check: displacement = Poisson(0.2) back-steps minus Poisson(0.3) loop-steps (Skellam), wrapped
        pois = lambda m, mu: math.exp(-mu) * mu ** m / math.factorial(m)
        sk = [0.0] * 24
        for nl in range(60):
            for nb in range(60):
                sk[(nb - nl) % 24] += pois(nl, 0.3) * pois(nb, 0.2)
        for j in range(24):
            self.assertAlmostEqual(k[j], sk[j], places=14)
        self.assertAlmostEqual(1 - k[0] - k[1] - k[23], 0.0441, places=4)   # 4.4% beyond one cell at t = 1

    def test_MI8_persistent_heading_keeps_the_cone_is_ballistic_then_diffusive_and_carries_direction(self):
        r = 0.05
        rho = 1 - 2 * r
        out = persistent_walk_line(400, r, r)
        for t, dist in enumerate(out):
            self.assertAlmostEqual(sum(dist.values()), 1.0, places=12)
            self.assertTrue(all(abs(x) <= t for (x, _h) in dist))
            var = sum(p * x * x for (x, _h), p in dist.items())
            exact = t * (1 + rho) / (1 - rho) - 2 * rho * (1 - rho ** t) / (1 - rho) ** 2
            self.assertAlmostEqual(var, exact, places=8)
        var = lambda t: sum(p * x * x for (x, _h), p in out[t].items())
        self.assertGreater(var(5) / 25, 0.8)                                # ballistic at first
        self.assertAlmostEqual(var(400) / 400, (1 - r) / r, delta=0.6)      # then diffusive, D = (1 - r)/r
        # unequal flip rates: a net drift (pi_+ - pi_-) per moment, exactly
        rp, rm = 0.02, 0.08
        out = persistent_walk_line(100, rp, rm)
        drift = (rm - rp) / (rp + rm)
        for t in (1, 10, 100):
            self.assertAlmostEqual(sum(p * x for (x, _h), p in out[t].items()), drift * t, places=10)

    def test_MI9_position_alone_is_not_markov_heading_is_part_of_the_state(self):
        rng = random.Random(9)
        seq = sample_persistent_ring(3000, 24, 0.1, rng)
        G2, df = markov_order_G2(seq, 24)
        self.assertGreater(G2, chi2_upper(df))
        P = ring_chain(24, 0.5, 0.5)                      # same one-step steps, no heading memory
        seq0 = sample_chain(P, 0, 3000, random.Random(10))
        G2b, dfb = markov_order_G2(seq0, 24)
        self.assertLess(G2b, chi2_upper(dfb))

    def test_MI10_the_phase_walk_decohered_is_the_persistent_walk(self):
        """Family P's coin with its heading read every moment is the Goldstein-Kac walk with r = sin^2(theta0)
        (Gaveau, Jacobson, Kac and Schulman 1984). Kept coherent, it stays ballistic; decohered, it diffuses."""
        th, T, X = 0.2, 400, 900
        c, s = math.cos(th), math.sin(th)
        # coherent: amplitudes on a line, start (1, i)/sqrt2
        R = [0j] * (2 * X + 1)
        Lf = [0j] * (2 * X + 1)
        R[X], Lf[X] = 2 ** -0.5, 1j * 2 ** -0.5
        var_u = {}
        for t in range(1, T + 1):
            Rn, Ln = [0j] * (2 * X + 1), [0j] * (2 * X + 1)
            for x in range(1, 2 * X):
                r_, l_ = R[x], Lf[x]
                if r_ or l_:
                    Rn[x + 1] += c * r_ - 1j * s * l_
                    Ln[x - 1] += -1j * s * r_ + c * l_
            R, Lf = Rn, Ln
            if t in (100, 200, 400):
                var_u[t] = sum((abs(R[x]) ** 2 + abs(Lf[x]) ** 2) * (x - X) ** 2 for x in range(2 * X + 1))
        # decohered: probabilities only, from the equal mixture of the two headings at 0
        pR = {0: 0.5}
        pL = {0: 0.5}
        for t in range(T):
            nR, nL = {}, {}
            for x, p in pR.items():
                nR[x + 1] = nR.get(x + 1, 0) + c * c * p
                nL[x - 1] = nL.get(x - 1, 0) + s * s * p
            for x, p in pL.items():
                nR[x + 1] = nR.get(x + 1, 0) + s * s * p
                nL[x - 1] = nL.get(x - 1, 0) + c * c * p
            pR, pL = nR, nL
        gk = persistent_walk_line(T, s * s, s * s)[T]
        for x in set(pR) | set(pL):
            self.assertAlmostEqual(pR.get(x, 0.0), gk.get((x, 1), 0.0), places=12)
            self.assertAlmostEqual(pL.get(x, 0.0), gk.get((x, -1), 0.0), places=12)
        var_d = sum(p * x * x for (x, _h), p in gk.items())
        for t in (100, 200, 400):
            self.assertGreater(var_u[t] / t ** 2, 0.5)          # coherent: ballistic at every scale
        self.assertLess(var_d / T ** 2, 0.1)                    # decohered: diffusive at long scales


# ================================================================== the field as a Markov chain
def glauber_chain(n, wf, wb, beta=2.0, G=0.3, theta=0.9):
    """Two-state cells, random-sequential heat-bath update (Glauber 1963), h_i = wf a_{i+1} + wb a_{i-1} + G."""
    S = 1 << n
    P = [[0.0] * S for _ in range(S)]
    for x in range(S):
        for i in range(n):
            h = wf * ((x >> ((i + 1) % n)) & 1) + wb * ((x >> ((i - 1) % n)) & 1) + G
            p1 = sigmoid(beta * (h - theta))
            P[x][x | (1 << i)] += p1 / n
            P[x][x & ~(1 << i)] += (1 - p1) / n
    return P


def refractory_chain(n, wf, wb, beta=2.0, G=0.3, theta=0.9, q_rec=0.5):
    """Three-state excitable cells (0 rest, 1 lit, 2 refractory): rest -> lit with sigma(beta (h - theta)),
    h counting lit neighbours; lit -> refractory always; refractory -> rest with q_rec. Random-sequential."""
    S = 3 ** n
    digits = lambda x: [(x // 3 ** i) % 3 for i in range(n)]
    P = [[0.0] * S for _ in range(S)]
    for x in range(S):
        d = digits(x)
        for i in range(n):
            if d[i] == 0:
                h = wf * (d[(i + 1) % n] == 1) + wb * (d[(i - 1) % n] == 1) + G
                p1 = sigmoid(beta * (h - theta))
                P[x][x + 3 ** i] += p1 / n
                P[x][x] += (1 - p1) / n
            elif d[i] == 1:
                P[x][x + 3 ** i] += 1 / n
            else:
                P[x][x - 2 * 3 ** i] += q_rec / n
                P[x][x] += (1 - q_rec) / n
    return P, digits


def spatial_flow(P, pi, lit, n):
    """E[lit_j(now) lit_{j-1}(next)] - E[lit_j(now) lit_{j+1}(next)], averaged over j: positive in loop order."""
    f = 0.0
    for x in range(len(P)):
        lx = lit(x)
        for y, p in enumerate(P[x]):
            if p:
                ly = lit(y)
                f += pi[x] * p * sum(lx[j] * (ly[(j - 1) % n] - ly[(j + 1) % n]) for j in range(n)) / n
    return f


class FieldAsMarkovChain(unittest.TestCase):

    def test_MI11_rotation_invariance_makes_the_compass_harmonics_label_every_eigenvector(self):
        n = 6
        P = glauber_chain(n, 1.5, 0.5)
        rot = lambda x: ((x << 1) | (x >> (n - 1))) & ((1 << n) - 1)
        for x in range(1 << n):
            for y in range(1 << n):
                self.assertAlmostEqual(P[rot(x)][rot(y)], P[x][y], places=14)   # equal up to summation order

    def test_MI12_symmetric_coupling_is_a_gradient_system_and_chiral_coupling_circulates_in_loop_order(self):
        n = 6
        bits = lambda x: [(x >> j) & 1 for j in range(n)]
        for wf, wb in ((1.0, 1.0), (1.5, 0.5), (0.5, 1.5)):
            P = glauber_chain(n, wf, wb)
            pi = stationary(P)
            viol, ep = detailed_balance_violation(P, pi), entropy_production(P, pi)
            flow = spatial_flow(P, pi, bits, n)
            C1 = lean_correlation_exact(P, pi, [lean(bits(x), n) for x in range(1 << n)])
            if wf == wb:
                self.assertLess(viol, 1e-12)
                self.assertLess(ep, 1e-12)
                self.assertAlmostEqual(flow, 0.0, places=12)
                self.assertAlmostEqual(C1.imag, 0.0, places=12)
                # detailed balance w.r.t. the Hopfield energy E = -w sum a_i a_{i+1} - (G - theta) sum a_i
                E = [-wf * sum(b[j] * b[(j + 1) % n] for j in range(n)) - (0.3 - 0.9) * sum(b) for b in map(bits, range(1 << n))]
                Z = sum(math.exp(-2.0 * e) for e in E)
                for x in range(1 << n):
                    self.assertAlmostEqual(pi[x], math.exp(-2.0 * E[x]) / Z, places=12)
            else:
                self.assertGreater(viol, 1e-6)
                self.assertGreater(ep, 1e-6)
                self.assertEqual(flow > 0, wf > wb)
                self.assertEqual(cmath.phase(C1) < 0, wf > wb)

    def test_MI12b_the_same_holds_when_every_cell_updates_at_once_as_in_the_field_law(self):
        """Synchronous update (all cells each moment). Symmetric coupling: detailed balance with
        pi(x) ~ e^{beta (G - theta) sum x} prod_i (1 + e^{beta (h_i(x) - theta)}) (Peretto 1984). Chiral: broken,
        flowing in loop order."""
        n, beta, G, theta = 6, 2.0, 0.3, 0.9
        S = 1 << n
        bits = lambda x: [(x >> j) & 1 for j in range(n)]
        for wf, wb in ((1.0, 1.0), (1.5, 0.5)):
            h = lambda b, i: wf * b[(i + 1) % n] + wb * b[(i - 1) % n] + G
            P = [[0.0] * S for _ in range(S)]
            for x in range(S):
                b = bits(x)
                p = [sigmoid(beta * (h(b, i) - theta)) for i in range(n)]
                for y in range(S):
                    c = bits(y)
                    v = 1.0
                    for i in range(n):
                        v *= p[i] if c[i] else 1 - p[i]
                    P[x][y] = v
            pi = stationary(P)
            flow = spatial_flow(P, pi, bits, n)
            if wf == wb:
                w = [math.exp(beta * (G - theta) * sum(bits(x))) *
                     math.prod(1 + math.exp(beta * (h(bits(x), i) - theta)) for i in range(n)) for x in range(S)]
                Z = sum(w)
                for x in range(S):
                    self.assertAlmostEqual(pi[x], w[x] / Z, places=12)
                self.assertLess(detailed_balance_violation(P, pi), 1e-12)
                self.assertAlmostEqual(flow, 0.0, places=12)
            else:
                self.assertGreater(detailed_balance_violation(P, pi), 1e-6)
                self.assertGreater(flow, 1e-4)

    def test_MI13_excitability_breaks_detailed_balance_without_giving_a_direction(self):
        n = 5
        for wf, wb in ((1.0, 1.0), (1.5, 0.5)):
            P, digits = refractory_chain(n, wf, wb)
            pi = stationary(P)
            lit = lambda x: [int(v == 1) for v in digits(x)]
            self.assertGreater(detailed_balance_violation(P, pi), 1e-4)
            self.assertEqual(entropy_production(P, pi), math.inf)        # lit -> refractory has no reverse
            flow = spatial_flow(P, pi, lit, n)
            C1 = lean_correlation_exact(P, pi, [lean(lit(x), n) for x in range(len(P))])
            if wf == wb:
                self.assertAlmostEqual(flow, 0.0, places=12)
                self.assertAlmostEqual(C1.imag, 0.0, places=12)
            else:
                self.assertGreater(flow, 1e-4)
                self.assertLess(cmath.phase(C1), 0.0)


# ================================================================== the noisy field law and its zero-noise limit
class NoisyFieldLaw(unittest.TestCase):

    KW = dict(chi=0.5, load=0.0, trigger=(4, 7, 2.0))
    T = 120

    def run_field(self, cls, **kw):
        f = cls(**{**self.KW, **kw})
        for _ in range(self.T):
            f.step()
        return f

    def test_MI14_no_noise_is_the_field_law_exactly(self):
        a = self.run_field(ThresholdField)
        b = self.run_field(StochasticThresholdField, beta=None)
        self.assertEqual(a.history, b.history)
        self.assertGreater(sum(map(sum, a.history["M"])), 0)

    def test_MI15_large_beta_reproduces_the_field_law_with_a_proved_error_bound(self):
        """Until the first disagreement the two runs coincide, so every decision has the deterministic margin m,
        and disagrees with probability sigma(-beta |m|) <= exp(-beta |m|). Union bound: P(any) <= sum exp(-beta|m|)."""
        det = self.run_field(StochasticThresholdField, beta=None)
        m = det.min_margin
        self.assertGreater(m, 0.0)
        decisions = self.T * 2 * 24
        beta = (math.log(decisions) + 40) / m
        for seed in range(5):
            st = self.run_field(StochasticThresholdField, beta=beta, seed=seed)
            self.assertLess(st.flip_bound, 1e-15)
            self.assertEqual(st.history, det.history)

    def test_MI16_finite_beta_is_genuinely_noisy_and_ignites_without_a_trigger(self):
        det = self.run_field(StochasticThresholdField, beta=None)
        st = self.run_field(StochasticThresholdField, beta=4.0, seed=1)
        self.assertNotEqual(st.history, det.history)
        quiet = self.run_field(StochasticThresholdField, beta=4.0, seed=2, trigger=None)
        self.assertGreater(sum(map(sum, quiet.history["M"])), 0)

    def test_MI17_the_lean_correlation_reads_the_loop_direction_from_a_noisy_record(self):
        """Estimator for data: rotation per moment = arg C(1) of the activation lean. Declared before running:
        chiral within half a cell of one cell per moment in loop order; undirected within a quarter cell of 0."""
        res = {}
        for chi in (0.5, 0.0):
            leans = []
            for seed in range(20):
                f = StochasticThresholdField(chi=chi, load=0.0, trigger=None, beta=6.0, seed=100 + seed)
                for _ in range(400):
                    f.step()
                leans.extend(lean(row) for row in f.history["M"])
                leans.append(0j)                             # separator: no lag pair crosses runs
            res[chi] = cmath.phase(lean_correlation_series(leans))
        self.assertLess(abs(res[0.5] + STEP), 0.5 * STEP)
        self.assertLess(abs(res[0.0]), 0.25 * STEP)


class QuadrantMirror(unittest.TestCase):
    """For NOISY-FIELD-SIMULATION-PLAN-2: R(j) = -1 - j maps the declared quadrants onto themselves (outer to outer,
    output to input, inner to inner), and the undirected law commutes with it. So a trigger drawn uniformly from the
    outer cells makes the undirected law's direction calls exactly symmetric."""

    def test_MI18_the_declared_quadrants_are_mirror_symmetric_about_the_half_cell(self):
        from field_law import QUADRANTS
        R = lambda j: (-1 - j) % 24
        self.assertEqual(sorted(map(R, QUADRANTS["outer"])), sorted(QUADRANTS["outer"]))
        self.assertEqual(sorted(map(R, QUADRANTS["output"])), sorted(QUADRANTS["input"]))
        self.assertEqual(sorted(map(R, QUADRANTS["inner"])), sorted(QUADRANTS["inner"]))
        self.assertEqual(sorted(map(R, QUADRANTS["outer"])), sorted({R(j) for j in QUADRANTS["outer"]}))

    def test_MI19_the_undirected_law_commutes_with_the_mirror(self):
        R = lambda j: (-1 - j) % 24
        for load in (0.0, 0.3):
            for t in (21, 22, 23):
                a = ThresholdField(chi=0.0, load=load, trigger=(10, t, 2.0))
                b = ThresholdField(chi=0.0, load=load, trigger=(10, R(t), 2.0))
                for _ in range(150):
                    a.step()
                    b.step()
                for X in ("M", "K"):
                    for s in range(151):
                        self.assertEqual(a.history[X][s], [b.history[X][s][R(j)] for j in range(24)])
                self.assertGreater(sum(map(sum, a.history["M"])), 0)
        d = ThresholdField(chi=0.5, load=0.0, trigger=(10, 23, 2.0))       # the directed law does not commute
        e = ThresholdField(chi=0.5, load=0.0, trigger=(10, 0, 2.0))
        for _ in range(60):
            d.step()
            e.step()
        self.assertNotEqual(d.history["M"], [[row[R(j)] for j in range(24)] for row in e.history["M"]])


if __name__ == "__main__":
    unittest.main()
