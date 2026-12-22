"""Independent finite oracles for context equivalence and gate realizations."""

import unittest
from collections import deque
from fractions import Fraction
from itertools import combinations, product

from obelisk_local.memory import memory, memory_copies, memory_cut, memory_gates


def direct_word(obs, actions, x, y):
    seen = set()
    todo = deque([(x, y, [])])
    while todo:
        x, y, word = todo.popleft()
        if obs[x] != obs[y]:
            return word
        if (x, y) not in seen:
            seen.add((x, y))
            for j, row in enumerate(actions):
                todo.append((row[x], row[y], word + [j]))
    return None


class ContextTests(unittest.TestCase):
    def test_all_three_state_two_action_machines(self):
        # Up to relabelling, the only nontrivial readout has one exceptional state.
        obs = [0, 0, 1]
        rows = [list(t) for t in product(range(3), repeat=3)]
        for a, b in product(rows, repeat=2):
            expected = direct_word(obs, [a, b], 0, 1)
            r = memory({"observations": obs, "actions": [a, b], "pair": [0, 1]})
            self.assertEqual(r["witness"]["word"], expected)
            self.assertEqual(r["minimum_states"], 2 if expected is None else 3)
            classes = r["classes"]
            for row, q in zip([a, b], r["quotient_actions"]):
                for x in range(3):
                    self.assertEqual(classes[row[x]], q[classes[x]])

    def test_delayed_split_and_identity(self):
        data = {"observations": [0, 0, 0, 0, 1], "actions": [[1, 2, 3, 4, 4], [0, 1, 2, 3, 4]]}
        r = memory({**data, "pair": [0, 1]})
        self.assertEqual(r["class_counts_by_depth"], [2, 3, 4, 5])
        self.assertEqual(r["extra_bits_given_observation"], 2)
        self.assertEqual(r["witness"]["word"], [0, 0, 0])
        self.assertEqual(memory(data)["witness"]["word"], [0])
        self.assertEqual(memory({**data, "pair": [0, 4]})["witness"]["word"], [])
        self.assertEqual(memory({**data, "actions": []})["minimum_states"], 2)
        self.assertEqual(memory({"observations": [1, True, "1"], "actions": []})["minimum_states"], 3)

    def test_v6_rail_counts(self):
        # Reconstruct the two-rail consolidation certificate in engine/dynamics/consolidation.py.
        marks = [(1, 0), (0, 0), (0, 1), (1, 1)]
        states = list(product(range(4), repeat=2))
        obs = [str(tuple(a + b for a, b in zip(marks[x], marks[y]))) for x, y in states]
        braid = [states.index(((2 * x - y) % 4, x)) for x, y in states]
        for row, expected in [(braid, 13), ([braid[i] for i in braid], 9), (list(range(16)), 9)]:
            self.assertEqual(memory({"observations": obs, "actions": [row]})["minimum_states"], expected)

    def test_cut_all_binary_questions(self):
        for action in product(range(4), repeat=4):
            actions = [list(action)]
            for x, y in combinations(range(4), 2):
                r = memory_cut({"states": 4, "actions": actions, "pair": [x, y]})
                hiding = []
                for obs in product([False, True], repeat=4):
                    if len(set(obs)) > 1 and direct_word(obs, actions, x, y) is None:
                        hiding.append(obs)
                self.assertEqual(r["nonconstant_hiding_questions"], str(len(hiding)))
                self.assertEqual(r["every_nonconstant_question_separates"], not hiding)
                if hiding:
                    self.assertIn(tuple(r["hiding_question"]), hiding)

    def test_cut_prime_cycle(self):
        r = memory_cut({"states": 5, "actions": [[1, 2, 3, 4, 0]], "pair": [0, 1]})
        self.assertEqual(r["minimum_universal_depth"], 3)
        self.assertEqual(r["component_counts_by_depth"], [4, 3, 2, 1])

    def test_copies_against_all_smaller_extensions(self):
        for p in range(1, 7):
            for d in range(1, 11):
                r = memory_copies({"p": p, "d": d})
                one = r["one_copy"]
                seq = [one]
                for _ in range(p + d - 1):
                    seq.append(r["table"][seq[-1]][one])
                self.assertNotEqual(seq[p - 1], seq[-1])
                self.assertEqual([seq[p - 1], seq[-1]], r["states_at_p_and_p_plus_d"])
                for n in range(1, r["minimum_states"]):
                    for transition in product(range(n), repeat=n):
                        # Relabel one-copy state to zero.
                        seq = [0]
                        for _ in range(p + d - 1):
                            seq.append(transition[seq[-1]])
                        self.assertEqual(seq[p - 1], seq[-1])

    def test_reject_bad_domains(self):
        cases = [
            (memory, {"observations": [], "actions": []}),
            (memory, {"observations": ["x" * 65], "actions": []}),
            (memory, {"observations": [1.0], "actions": []}),
            (memory, {"observations": [0] * 257, "actions": []}),
            (memory, {"observations": [0], "actions": [[False]]}),
            (memory, {"observations": [0, 1], "actions": [[0, -1]]}),
            (memory, {"observations": [0], "actions": [[0]] * 17}),
            (memory, {"observations": [0], "actions": [[0]], "pair": [0, 1]}),
            (memory_cut, {"states": 2, "pair": [0, 0], "actions": []}),
            (memory_copies, {"p": False, "d": 1}),
            (memory_copies, {"p": 1, "d": 0}),
            (memory_copies, {"p": 2**53, "d": 1}),
        ]
        for fn, payload in cases:
            with self.assertRaises(ValueError):
                fn(payload)


class GateTests(unittest.TestCase):
    def test_exact_boundary_and_roundoff_neighbours(self):
        # (a,b)=(5/6,5/8) gives 36/25 + 64/25 = 4.
        for a, expected in [
            ("5/6", 3),
            ("500000000001/600000000000", 4),
            ("499999999999/600000000000", 3),
            (1, 4),
        ]:
            r = memory_gates({"a": a, "b": "5/8", "contrast": "1/2"})
            self.assertEqual(r["minimum_states"], expected)
            if a == "5/6":
                self.assertEqual(r["margin_above_four"], "0")

    def test_tables_and_word(self):
        for a, b in product(["1/100", "1/2", "5/6", "5/8", "3/4", "1"], repeat=2):
            r = memory_gates({"a": a, "b": b, "contrast": "1/2", "word": "UV"})
            model = r["model"]
            vertices = model["vertices"]
            self.assertEqual(len(vertices), r["minimum_states"])
            a, b = (float(Fraction(v)) for v in (a, b))
            for key, points in [
                ("U", [(a * x, -a * z) for x, z in vertices]),
                ("V", [(b * z, b * x) for x, z in vertices]),
                ("preparations", [(0.5, 0), (0, 0.5), (-0.5, 0), (0, -0.5)]),
            ]:
                columns = list(zip(*model[key]))
                self.assertEqual(len(columns), len(points))
                for col, target in zip(columns, points):
                    weights = [float(Fraction(v)) for v in col]
                    self.assertAlmostEqual(sum(weights), 1.0)
                    self.assertGreaterEqual(min(weights), -1e-14)
                    for k in (0, 1):
                        self.assertAlmostEqual(sum(w * v[k] for w, v in zip(weights, vertices)), target[k])
            self.assertAlmostEqual(float(Fraction(r["final_means"][0][1])), a * b / 2)
            self.assertAlmostEqual(float(Fraction(r["final_means"][1][0])), -a * b / 2)

    def test_invalid_gates(self):
        for bad in (
            {"a": 0},
            {"a": "1/0"},
            {"b": "1e999"},
            {"b": "0.5"},
            {"a": True},
            {"b": "1/" + "1" * 500},
            {"a": "2"},
            {"contrast": "0"},
            {"contrast": "2/3"},
            {"word": "U" * 17},
            {"word": "X"},
        ):
            with self.assertRaises(ValueError):
                memory_gates({"a": "1/2", "b": 1, "contrast": "1/2", **bad})
