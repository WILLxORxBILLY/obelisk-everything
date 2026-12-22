"""Checks of the parts of canon/state.md that can be checked.

canon/state.md contains no derived theorem and no corollary. What is checked here:

* state 3.4 with measurement 2.4: the gap is a function of configuration.
* The clauses of state 2.3, 3.2, 3.3 and 4.3 that say something can happen or need not
  happen. Each is shown by a witness.

The witnesses are toy models declared in this file for these checks only. They are not
realizations of Obelisk, and nothing about any realization follows from them. A witness
shows only that a clause is consistent. The deterministic witnesses are also proved in
math/lean/Obelisk/State.lean.

Run from the repository root:

    PYTHONPATH=math/py /usr/bin/python3 -m unittest discover -s math/py/canon -v
"""

import itertools
import unittest
from fractions import Fraction as F

from obelisk_canon import measurement_model as mm

# A toy complete state is a pair (cfg, trace) of bits. Its configuration is the first bit.
STATES = [(c, m) for c in (0, 1) for m in (0, 1)]


def cfg(x):
    return x[0]


def step_with_history(x):
    c, m = x
    return (c ^ m, m)


def step_without_history(x):
    c, m = x
    return (1 - c, m)


def toy_drawing_rule(configuration):
    """A drawing rule declared for this test: configuration 0 draws C, configuration 1 draws
    the unit cylinder. Canon specifies no drawing rule (measurement 3.1)."""
    return mm.CONE if configuration == 0 else mm.ENVELOPE


def gap(x):
    return mm.gap_over_pi(toy_drawing_rule(cfg(x)))


class TestDeterministicWitnesses(unittest.TestCase):

    def test_3_2_same_configuration_different_trace_and_different_future(self):
        x, y = (0, 0), (0, 1)
        self.assertEqual(cfg(x), cfg(y))
        self.assertNotEqual(x[1], y[1])
        self.assertNotEqual(cfg(step_with_history(x)), cfg(step_with_history(y)))

    def test_3_2_trace_is_not_recoverable_from_configuration(self):
        # No function of the configuration returns the trace: two states share a
        # configuration and differ in trace.
        by_cfg = {}
        for x in STATES:
            by_cfg.setdefault(cfg(x), set()).add(x[1])
        self.assertTrue(all(len(traces) == 2 for traces in by_cfg.values()))

    def test_2_3_configuration_is_not_sufficient_for_what_follows(self):
        nexts = {}
        for x in STATES:
            nexts.setdefault(cfg(x), set()).add(cfg(step_with_history(x)))
        self.assertTrue(any(len(v) > 1 for v in nexts.values()))

    def test_4_3_complete_state_is_sufficient(self):
        # In the toy model the next complete state is a function of the present one, so
        # nothing earlier adds anything. Checked by following every two-step history.
        for x0 in STATES:
            x1 = step_with_history(x0)
            for y0 in STATES:
                y1 = step_with_history(y0)
                if x1 == y1:
                    self.assertEqual(step_with_history(x1), step_with_history(y1))

    def test_3_3_history_dependence_is_not_required(self):
        nexts = {}
        for x in STATES:
            nexts.setdefault(cfg(x), set()).add(cfg(step_without_history(x)))
        self.assertTrue(all(len(v) == 1 for v in nexts.values()))


class TestGapTakesConfigurationOnly(unittest.TestCase):
    """state 3.4; measurement 2.4, 3.4, 7.5."""

    def test_equal_configuration_gives_equal_gap(self):
        for x in STATES:
            for y in STATES:
                if cfg(x) == cfg(y):
                    self.assertEqual(gap(x), gap(y))

    def test_trace_reaches_a_later_gap_through_the_transition(self):
        x, y = (0, 0), (0, 1)
        self.assertEqual(gap(x), gap(y))                                   # now: the same
        self.assertNotEqual(gap(step_with_history(x)), gap(step_with_history(y)))  # later: not

    def test_the_two_toy_gaps(self):
        self.assertEqual(gap((0, 0)), 0)                 # S = C
        self.assertEqual(gap((1, 0)), F(2, 3))           # S = unit cylinder: G = 2π/3


class TestStochasticWitness(unittest.TestCase):
    """state 2.3 and 4.3 with a declared transition kernel.

    Toy kernel: the trace bit m never changes. The next configuration is 1 with probability
    3/4 when m = 1 and with probability 1/4 when m = 0, whatever the present configuration.
    The initial complete state is uniform.
    """

    P_ONE = {0: F(1, 4), 1: F(3, 4)}

    def kernel(self, x, y):
        (_, m), (c2, m2) = x, y
        if m2 != m:
            return F(0)
        return self.P_ONE[m] if c2 == 1 else 1 - self.P_ONE[m]

    def paths(self, length):
        """All paths of complete states with their probabilities."""
        out = {}
        for path in itertools.product(STATES, repeat=length):
            p = F(1, len(STATES))
            for a, b in zip(path, path[1:]):
                p *= self.kernel(a, b)
            if p:
                out[path] = p
        return out

    def test_kernel_rows_are_probability_laws(self):
        for x in STATES:
            self.assertEqual(sum(self.kernel(x, y) for y in STATES), 1)

    def test_4_3_given_the_complete_state_earlier_history_adds_nothing(self):
        paths = self.paths(3)
        for x1 in STATES:
            for x2 in STATES:
                laws = set()
                for x0 in STATES:
                    joint = paths.get((x0, x1, x2), F(0))
                    given = sum(p for path, p in paths.items() if path[:2] == (x0, x1))
                    if given:
                        laws.add(joint / given)
                self.assertLessEqual(len(laws), 1)           # the same for every x0
                if laws:
                    self.assertEqual(laws.pop(), self.kernel(x1, x2))

    def test_2_3_given_only_the_configuration_earlier_history_does_add_something(self):
        # The initial configuration is independent of the trace bit, so the first transition
        # is not informative. Compare the configurations at moments 1, 2, 3 of a 4-moment
        # path: P(c3 = 1 | c2 = 1, c1) depends on c1.
        paths = self.paths(4)

        def prob(event):
            return sum(p for path, p in paths.items() if event([cfg(x) for x in path][1:]))

        after_1_1 = prob(lambda c: c == [1, 1, 1]) / prob(lambda c: c[:2] == [1, 1])
        after_0_1 = prob(lambda c: c == [0, 1, 1]) / prob(lambda c: c[:2] == [0, 1])
        self.assertEqual(after_1_1, F(7, 10))
        self.assertEqual(after_0_1, F(1, 2))
        self.assertNotEqual(after_1_1, after_0_1)


if __name__ == "__main__":
    unittest.main()
