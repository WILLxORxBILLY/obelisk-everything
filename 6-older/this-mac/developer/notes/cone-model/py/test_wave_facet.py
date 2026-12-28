"""Tests of the wave facet (FORMAL-MODEL.md section 6C). Run: python3 -E -s -m unittest -v test_wave_facet
Theorem checks only. The held-out comparison on Billy's data ran on 2026-11-07 under the ml-pipeline process
(see ../ml_pipeline/RESULTS-20261107.md). Test names carry the theorem numbers of an earlier draft of section 6C:
6C_1 is Theorem 6C.4, 6C_3 and 6C_4 are Theorem 6C.5, 6C_5 and 6C_6 are Theorems 6C.5 and 6C.6."""
import math
import random
import unittest
import wave_facet as wf


class Unitarity(unittest.TestCase):
    def test_6C_1_walk_is_unitary_for_random_parameters(self):
        rng = random.Random(2)
        for _ in range(100):
            th = [rng.uniform(-3, 3) for _ in range(6)]
            s = rng.uniform(0, 4)
            self.assertTrue(wf.is_unitary(wf.walk_unitary(th, s)))

    def test_6C_1_probability_is_conserved(self):
        rng = random.Random(5)
        for _ in range(100):
            q = [rng.random() for _ in range(8)]
            z = sum(q)
            q = [v / z for v in q]
            th = [rng.uniform(-3, 3) for _ in range(6)]
            self.assertAlmostEqual(sum(wf.predict(q, th, rng.uniform(0, 3))), 1.0, places=12)

    def test_axis_unitary_matches_matrix_exponential(self):
        """Closed form against exp(-i s H) computed by Taylor series with scaling and squaring."""
        J, h, s = 0.7, -0.4, 1.3
        H = [[h, J], [J, -h]]
        n = 64
        A = [[-1j * s * H[i][j] / n for j in range(2)] for i in range(2)]
        E = [[1, 0], [0, 1]]
        term = [[1, 0], [0, 1]]
        for k in range(1, 20):
            term = wf.matmul(term, A)
            term = [[v / k for v in row] for row in term]
            E = [[E[i][j] + term[i][j] for j in range(2)] for i in range(2)]
        for _ in range(6):
            E = wf.matmul(E, E)
        U = wf.axis_unitary(J, h, s)
        for i in range(2):
            for j in range(2):
                self.assertAlmostEqual(abs(E[i][j] - U[i][j]), 0.0, places=9)


class HypercubeWalk(unittest.TestCase):
    def test_6C_3_hamming_distribution(self):
        J, s = 1.0, 0.7
        q0 = [1.0] + [0.0] * 7
        pred = wf.predict(q0, [J, 0, J, 0, J, 0], s)
        by_k = [0.0] * 4
        for i, p in enumerate(pred):
            by_k[bin(i).count("1")] += p
        for a, b in zip(by_k, wf.hamming_distribution(J, s)):
            self.assertAlmostEqual(a, b, places=10)

    def test_6C_4_perfect_state_transfer_to_antipode(self):
        """Christandl, Datta, Ekert and Landahl 2004: unit couplings on the hypercube, s = pi/2 sends a vertex to its antipode."""
        q0 = [1.0] + [0.0] * 7
        pred = wf.predict(q0, [1, 0, 1, 0, 1, 0], math.pi / 2)
        self.assertAlmostEqual(pred[7], 1.0, places=12)
        self.assertAlmostEqual(sum(pred[:7]), 0.0, places=12)

    def test_6C_5_bias_alone_leaves_masses_fixed(self):
        """h shifts phase only: with J = 0 the Born rule returns the input masses."""
        rng = random.Random(9)
        q = [rng.random() for _ in range(8)]
        z = sum(q)
        q = [v / z for v in q]
        pred = wf.predict(q, [0, 0.8, 0, -0.3, 0, 1.1], 2.0)
        for a, b in zip(pred, q):
            self.assertAlmostEqual(a, b, places=12)

    def test_6C_6_remeasurement_erases_interference(self):
        """One unitary step of length pi/2 on the x axis moves all mass across. Two half-steps with a Born
        measurement and re-sqrt between them (stipulation 6C.2) leave a 50/50 mix instead. This is the price
        of testing against slice data, and the quantity a finer-grained record could recover."""
        q0 = [1.0] + [0.0] * 7
        one_step = wf.predict(q0, [1, 0, 0, 0, 0, 0], math.pi / 2)
        self.assertAlmostEqual(one_step[4], 1.0, places=12)
        half = wf.predict(q0, [1, 0, 0, 0, 0, 0], math.pi / 4)
        self.assertAlmostEqual(half[0], 0.5, places=12)
        self.assertAlmostEqual(half[4], 0.5, places=12)
        two_halves = wf.predict(half, [1, 0, 0, 0, 0, 0], math.pi / 4)
        self.assertAlmostEqual(two_halves[0], 0.5, places=12)
        self.assertAlmostEqual(two_halves[4], 0.5, places=12)


class ClassicalComparison(unittest.TestCase):
    def test_classical_product_is_row_stochastic(self):
        P = wf.classical_P([0.2, 0.3, 0.1, 0.7, 0.5, 0.5])
        for row in P:
            self.assertAlmostEqual(sum(v.real for v in row), 1.0, places=12)
            self.assertTrue(all(v.real >= 0 for v in row))


if __name__ == "__main__":
    unittest.main()
