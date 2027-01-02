"""Finite exact examples and rejection cases, not a general theorem prover."""

import unittest
from dataclasses import FrozenInstanceError
from fractions import Fraction as Q

from model import (
    Adoption,
    Invocation,
    Participant,
    cone_gap_factor,
    entailed,
    normalized_growth,
    permitted,
    report,
)


def population(scores: list[Q]) -> Adoption:
    return Adoption(
        tuple(Participant(str(i), a, Q(1), frozenset(), "g") for i, a in enumerate(scores)),
        frozenset(),
    )


class ThreeLayerChecks(unittest.TestCase):
    def test_s3_bounded_update_does_not_preserve_readout_compatibility(self) -> None:
        before = population([Q(1), Q(1), Q(0)])
        after = population([Q(1), Q(0), Q(0)])

        def invocation(data: Adoption) -> Invocation:
            return Invocation(
                "A",
                frozenset(p.identity for p in data.participants if p.adoption and p.adoption > 0),
            )

        # Both records satisfy score bounds and the same Tenet bridge. The
        # median stops being a compatible system readout after this update.
        self.assertTrue(invocation(before).l1 and invocation(after).l1)
        self.assertEqual(
            report(invocation(before), before.scalar("median"), Q(0)).state, "measured"
        )
        self.assertEqual(after.scalar("median"), Q(0))
        with self.assertRaisesRegex(ValueError, "incompatible"):
            report(invocation(after), after.scalar("median"), Q(0))
        self.assertEqual(
            [p.identity for p in before.participants], [p.identity for p in after.participants]
        )

    def test_s4_no_contact_observes_zero_without_identifying_latent_control(self) -> None:
        inv = Invocation("A", frozenset({"r"}))
        a, tau, q = Q(1, 3), Q(1, 2), Q(2)
        observations = []
        for control in (Q(-1), Q(0), Q(1)):
            contact = Q(0)
            qdot = -tau * a * contact * control * q
            n = -qdot / (tau * a * q)
            observations.append(n)
            self.assertEqual(report(inv, a, n).value, Q(0))
        self.assertEqual(observations, [Q(0)] * 3)
        self.assertEqual(report(inv, a, None).state, "unsigned")

    def test_missing_is_not_zero(self) -> None:
        operative = Invocation("A", frozenset({"r"}))
        absent = report(None, Q(0), Q(0))
        inactive = report(Invocation("A", frozenset()), Q(0), Q(0))
        unsigned = report(operative, Q(1, 2), None)
        zero = report(operative, Q(1, 2), Q(0))
        self.assertEqual(
            [absent.state, inactive.state, unsigned.state, zero.state],
            ["absent", "inoperative", "unsigned", "measured"],
        )
        self.assertEqual(
            [x.value for x in [absent, inactive, unsigned, zero]], [None, None, None, Q(0)]
        )
        self.assertEqual(inactive.axiom, "A")
        self.assertEqual(zero.reasons, ("l3_zero",))
        with self.assertRaises(FrozenInstanceError):
            setattr(operative, "axiom", "B")

    def test_exact_chain_bounds_and_signs(self) -> None:
        inv = Invocation("A", frozenset({"r"}))
        for i in range(1, 11):
            for j in range(-10, 11):
                a, d = Q(i, 10), Q(j, 10)
                v = report(inv, a, d).value
                assert v is not None
                self.assertEqual(v, a * d)
                self.assertTrue(-1 <= v <= 1)
                if a > 0:
                    self.assertEqual((v > 0, v < 0), (d > 0, d < 0))
        lower = report(inv, Q(9, 10), Q(-1, 2)).value
        upper = report(inv, Q(1, 2), Q(-1, 2)).value
        assert lower is not None and upper is not None
        self.assertLess(lower, upper)
        with self.assertRaises(ValueError):
            report(inv, Q(2), Q(0))

    def test_scalar_family_is_not_one_selected_mean(self) -> None:
        d = population([Q(0), Q(0), Q(1)])
        self.assertEqual(d.scalar("mean"), Q(1, 3))
        self.assertEqual(d.scalar("median"), Q(0))
        self.assertNotEqual(d.scalar("mean"), d.scalar("median"))
        self.assertIsNone(Adoption((), frozenset()).scalar("mean"))
        missing = Adoption((Participant("x", None, Q(1), frozenset(), "g"),), frozenset())
        self.assertIsNone(missing.scalar("mean"))

    def test_operative_boundary_is_not_a_statistic_or_missingness(self) -> None:
        active = Invocation("A", frozenset({"r"}))
        inactive = Invocation("A", frozenset())
        scores = population([Q(1), Q(0), Q(0)])
        with self.assertRaisesRegex(ValueError, "incompatible"):
            report(active, scores.scalar("median"), Q(1))
        with self.assertRaisesRegex(ValueError, "incompatible"):
            report(active, Q(0), None)
        with self.assertRaisesRegex(ValueError, "incompatible"):
            report(inactive, Q(1, 3), Q(0))
        self.assertEqual(report(active, None, Q(0)).state, "unsigned")
        self.assertEqual(report(inactive, Q(0), None).state, "inoperative")
        # A positive compatible non-mean example: max, with zero-score participants.
        self.assertEqual(report(active, Q(1), Q(0)).value, 0)
        # No fixed positive minimum is installed.
        for power in (1, 10, 100):
            a = Q(1, 10**power)
            self.assertEqual(report(active, a, Q(-1)).value, -a)

    def test_mean_loses_distribution(self) -> None:
        flat, split = population([Q(1, 2)] * 4), population([Q(0), Q(0), Q(1), Q(1)])
        self.assertEqual(flat.scalar("mean"), split.scalar("mean"))
        variance_flat = (
            sum((p.adoption - Q(1, 2)) ** 2 for p in flat.participants if p.adoption is not None)
            / 4
        )
        variance_split = (
            sum((p.adoption - Q(1, 2)) ** 2 for p in split.participants if p.adoption is not None)
            / 4
        )
        self.assertEqual((variance_flat, variance_split), (0, Q(1, 4)))

    def test_joint_and_network_information(self) -> None:
        first = [frozenset({"p", "q"}), frozenset()]
        second = [frozenset({"p"}), frozenset({"q"})]
        self.assertEqual(
            [sum(b in a for a in first) for b in ["p", "q"]],
            [sum(b in a for a in second) for b in ["p", "q"]],
        )
        self.assertNotEqual(
            sum({"p", "q"} <= a for a in first), sum({"p", "q"} <= a for a in second)
        )
        # Same histogram, cycle network; two placements have different agreeing edges.
        edges = [(0, 1), (1, 2), (2, 3), (3, 0)]
        x, y = [0, 0, 1, 1], [0, 1, 0, 1]
        self.assertEqual(sorted(x), sorted(y))
        self.assertEqual([sum(a[i] == a[j] for i, j in edges) for a in [x, y]], [2, 0])

    def test_nonrejection_not_entailment_or_joint(self) -> None:
        worlds, p, n = frozenset({0, 1}), frozenset({0}), frozenset({1})
        self.assertTrue(permitted(p) and permitted(n))
        self.assertFalse(entailed(p, worlds))
        self.assertFalse(permitted(p & n))

        def coarse(region: frozenset[int]) -> frozenset[int]:
            return frozenset({0}) if region else frozenset()

        self.assertNotEqual(coarse(p & n), coarse(p) & coarse(n))

    def test_normalized_gap_is_auxiliary_bridge(self) -> None:
        for rate in [Q(-100), Q(-1), Q(0), Q(1), Q(100)]:
            value = normalized_growth(rate, Q(1))
            self.assertTrue(-1 < value < 1)
            self.assertEqual((value > 0, value < 0), (rate < 0, rate > 0))
        self.assertEqual(cone_gap_factor(Q(1)), 7)
        self.assertLess(cone_gap_factor(Q(1, 2)), cone_gap_factor(Q(1)))
        with self.assertRaises(ValueError):
            cone_gap_factor(Q(0))
        with self.assertRaises(ValueError):
            normalized_growth(Q(1), Q(0))

    def test_all_receptor_bridge_zero_obstruction(self) -> None:
        # Exhaustive finite2 illustration of the separately proved conditional bridge.
        for i in range(5):
            for j in range(5):
                d = population([Q(i, 4), Q(j, 4)])
                operative = i > 0 or j > 0
                value = d.scalar("mean")
                assert value is not None
                self.assertEqual(operative, value > 0)


if __name__ == "__main__":
    unittest.main(verbosity=2)
