"""Unit tests for the quantum ontology dictionary, r-mode moving frame, and byte-span index."""
from __future__ import annotations

import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.coherent_bridge.finite_mixture import FiniteCoherentMixture
    from engine.coherent_bridge.obelisk_system import ObeliskSystem
    from engine.coherent_bridge.quantum_ontology import (
        ByteSpanCorpusIndex,
        LowRankCoherentMixture,
        OntologyDictionary,
        OntologyIndices,
        choose_next_port,
        compare_two_round_ontology_policies,
        entropy_chain_decomposition,
        insert_ontology_distinction,
        observable_leakage,
        refine_frame_for_port,
    )
    from engine.coherent_bridge.smooth_profiles import SmoothCell, smooth_ring
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class QuantumOntologyTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cells = list(smooth_ring(0.86, 0.62, 3) + smooth_ring(0.62, 0.28, 6, offset=0.25))
        ref = ApexReference(
            apex_alpha=-2.0,
            provenance="Declared branching ontology fixture (fixed reference, not fitted)",
            resolution=(3, 6),
            cutoff=(0.45, 0.9),
            window=30,
        )
        cls.system = ObeliskSystem(
            "Declared branching ontology under apex reference A.",
            cells,
            roughness_scale="none",
            reference=ref,
        )
        keys = ("ECE:Power", "ECE:Control", "Psych:Social", "Psych:Clinical", "Bio:Molecular", "Bio:Immune")
        parents = {
            "ECE:Power": "ECE",
            "ECE:Control": "ECE",
            "Psych:Social": "Psych",
            "Psych:Clinical": "Psych",
            "Bio:Molecular": "Bio",
            "Bio:Immune": "Bio",
        }
        cls.indices = OntologyIndices(keys, parents=parents)
        f_dual = np.linalg.pinv(cls.system.S)
        prep = [cls.system.J @ f_dual[:, i] for i in range(cls.system.n_cells)]
        cls.initial_means = []
        cls.propagated_means = []
        d = cls.system.dim
        zero_p = np.zeros((2 * d, 2 * d))
        for p_idx in range(3):
            for s_idx, sign in enumerate((+1.0, -1.0)):
                c_cell = 3 + 2 * p_idx + s_idx
                v = (
                    1.6 * prep[p_idx]
                    + 1.1 * (prep[3 + 2 * p_idx] if sign > 0 else -prep[3 + 2 * p_idx])
                    + 0.6 * prep[c_cell]
                )
                cls.initial_means.append(v)
                cls.system.set_gaussian_state(v, zero_p)
                cls.system.evolve(0.12, H=cls.system.L, gamma=0.15)
                cls.propagated_means.append(cls.system.mean.copy())

    def test_dictionary_indices_separate_mutation_from_insertion(self) -> None:
        inds = self.indices
        self.assertIs(inds.keys(), inds)
        self.assertEqual(inds["ECE:Power"], "ECE:Power")
        has_tok, tok = inds.get_token("Psych:Social")
        self.assertTrue(has_tok)
        self.assertEqual(inds.token_key(tok), "Psych:Social")

        d1 = OntologyDictionary(inds, np.arange(1.0, 7.0))
        d2 = OntologyDictionary(inds, np.full(6, 2.0))
        self.assertTrue(d1.shares_tokens_with(d2))
        d1["ECE:Power"] = 10.0
        self.assertEqual(d1["ECE:Power"], 10.0)
        with self.assertRaises(KeyError):
            d1["Undeclared:Leaf"] = 5.0
        with self.assertRaises(KeyError):
            _ = d1["Undeclared:Leaf"]

        combined = d1.zip_with(d2, lambda a, b: a + b)
        self.assertTrue(combined.shares_tokens_with(d1))
        self.assertEqual(combined["ECE:Power"], 12.0)

        expanded = d1.insert("Bio:PCR", 4.5, parent="Bio")
        self.assertEqual(len(expanded), 7)
        self.assertEqual(len(d1), 6)
        self.assertEqual(expanded["Bio:PCR"], 4.5)
        self.assertEqual(expanded.indices.parent_of("Bio:PCR"), "Bio")
        trimmed = expanded.delete("Bio:PCR")
        self.assertEqual(trimmed.indices.as_tuple(), inds.as_tuple())

    def test_r_mode_moving_frame_matches_full_field_across_three_rounds_and_off_span_ports(self) -> None:
        d = self.system.dim
        zero_p = np.zeros((2 * d, 2 * d))
        priors = (
            np.full(6, 1.0 / 6.0),
            np.array([0.11, 0.11, 0.14, 0.14, 0.25, 0.25]),
        )
        p_coarse = (self.propagated_means[0] + self.propagated_means[1]) - (
            self.propagated_means[4] + self.propagated_means[5]
        )
        p_coarse = p_coarse / np.linalg.norm(p_coarse)
        p_offspan = self.system.native_port(4)  # unpropagated native port sits partly outside span(Q)
        p_sub = self.propagated_means[4] - self.propagated_means[5]
        p_sub = p_sub / np.linalg.norm(p_sub)
        rounds = (
            (p_coarse, 0.0, 0.45, -0.3),
            (p_offspan, 0.25, 0.55, 0.4),
            (p_sub, 0.0, 0.5, 0.15),
        )
        for weights in priors:
            full = FiniteCoherentMixture(
                self.system, weights, self.initial_means, [zero_p for _ in range(6)], labels=list(self.indices)
            )
            full.evolve(0.12, H=self.system.L, gamma=0.15)
            reduced = LowRankCoherentMixture.from_propagated_means(
                self.indices, self.propagated_means, weights
            )
            self.assertEqual(reduced.rank, 6)
            self.assertGreater(self.system.dim, reduced.rank)

            # Verify off-span port actually has coupling strength strictly < 1 before tapping
            off_pred = reduced.predict_port(p_offspan, 0.25, 0.55)
            self.assertLess(off_pred["coupling_strength"], 0.999)
            self.assertTrue(np.allclose(off_pred["var"], 0.5, atol=1e-10))

            joint_full = 0.0
            joint_red = 0.0
            for port, phase, zeta, y in rounds:
                f_pred = full.predict_passive(port, zeta, phase=phase)
                r_pred = reduced.predict_port(port, phase, zeta)
                self.assertLess(np.max(np.abs(f_pred["component_mean"] - r_pred["mean"])), 1e-8)
                self.assertLess(np.max(np.abs(f_pred["component_var"] - r_pred["var"])), 1e-8)
                f_obs = full.passive_observe(port, y, zeta, phase=phase)
                r_obs = reduced.condition_and_retain(port, y, phase, zeta)
                joint_full += f_obs["log_predictive"]
                joint_red += r_obs["log_density"]
                self.assertLessEqual(r_obs["rank"], 6)
                self.assertLess(np.max(np.abs(full.weights - reduced.weights)), 1e-8)
                for got, want in zip(reduced.embedded_means(), [c.mean for c in full._comps]):
                    self.assertLess(np.linalg.norm(got - want), 1e-7)
            self.assertAlmostEqual(joint_full, joint_red, places=8)

    def test_branching_ontology_resolves_adaptive_gain_at_matched_extraction(self) -> None:
        weights = np.array([0.11, 0.11, 0.14, 0.14, 0.25, 0.25])
        mix = LowRankCoherentMixture.from_propagated_means(self.indices, self.propagated_means, weights)

        def unit(v: np.ndarray) -> np.ndarray:
            return v / np.linalg.norm(v)

        p_coarse = unit(
            (self.propagated_means[0] + self.propagated_means[1])
            - (self.propagated_means[4] + self.propagated_means[5])
        )
        menu = {
            "pass": {"vector": p_coarse, "phase": 0.0, "zeta": 1.0},
            "coarse": {"vector": p_coarse, "phase": 0.0},
            "sub_ECE": {"vector": unit(self.propagated_means[0] - self.propagated_means[1]), "phase": 0.0},
            "sub_Psych": {"vector": unit(self.propagated_means[2] - self.propagated_means[3]), "phase": 0.0},
            "sub_Bio": {"vector": unit(self.propagated_means[4] - self.propagated_means[5]), "phase": 0.0},
        }
        cmp_res = compare_two_round_ontology_policies(
            mix, menu, zeta=0.5, points=141, coarse_points=71
        )
        self.assertGreater(cmp_res["unconstrained_gain"], 0.15)
        self.assertTrue(cmp_res["capped_benefit_resolved"])
        self.assertGreater(cmp_res["capped_gain"], 0.005)
        self.assertLessEqual(
            cmp_res["adaptive_at_cap"]["extracted"], cmp_res["extraction_cap"] + 1e-8
        )

        # Sampled Round-1 outcomes steer Round-2 into all three specialist subtrees
        pred1 = mix.predict_port(p_coarse, 0.0, 0.5)
        y_ece = 0.5 * float(pred1["mean"][0] + pred1["mean"][1])
        y_psych = 0.0
        y_bio = 0.5 * float(pred1["mean"][4] + pred1["mean"][5])
        r_ece = mix.copy()
        r_ece.condition_and_retain(p_coarse, y_ece, 0.0, 0.5)
        r_psych = mix.copy()
        r_psych.condition_and_retain(p_coarse, y_psych, 0.0, 0.5)
        r_bio = mix.copy()
        r_bio.condition_and_retain(p_coarse, y_bio, 0.0, 0.5)
        self.assertEqual(choose_next_port(r_ece, menu, zeta=0.5), "sub_ECE")
        self.assertEqual(choose_next_port(r_psych, menu, zeta=0.5), "sub_Psych")
        self.assertEqual(choose_next_port(r_bio, menu, zeta=0.5), "sub_Bio")

    def test_coherent_mixture_outperforms_hard_parent_tree_on_seam_sample(self) -> None:
        weights = np.full(6, 1.0 / 6.0)
        p_coarse = (self.propagated_means[0] + self.propagated_means[1]) - (
            self.propagated_means[4] + self.propagated_means[5]
        )
        p_coarse = p_coarse / np.linalg.norm(p_coarse)
        p_sub_ece = self.propagated_means[0] - self.propagated_means[1]
        p_sub_ece = p_sub_ece / np.linalg.norm(p_sub_ece)

        soft = LowRankCoherentMixture.from_propagated_means(self.indices, self.propagated_means, weights)
        hard = soft.copy()
        # Noisy boundary reading slightly favoring Psych while true state is ECE:Power (token 0)
        y_seam = 0.05
        soft.condition_and_retain(p_coarse, y_seam, 0.0, 0.5)
        hard.condition_and_retain(p_coarse, y_seam, 0.0, 0.5)
        chosen_parent = hard.hard_collapse_to_top_parent()
        self.assertEqual(chosen_parent, "Psych")
        # Round 2 observes strong ECE:Power signal; soft mixture recovers token 0 as argmax, hard tree cannot
        y2 = float(soft.predict_port(p_sub_ece, 0.0, 0.5)["mean"][0]) * 2.2
        soft.condition_and_retain(p_sub_ece, y2, 0.0, 0.5)
        hard.condition_and_retain(p_sub_ece, y2, 0.0, 0.5)
        self.assertEqual(int(np.argmax(soft.weights)), 0)
        self.assertGreater(soft.weights[0], 0.5)
        self.assertEqual(hard.weights[0], 0.0)
        chain = entropy_chain_decomposition(self.indices, soft.weights)
        self.assertAlmostEqual(
            chain["leaf_entropy"], chain["parent_entropy"] + chain["within_parent_entropy"], places=12
        )

    def test_observable_leakage_detects_missing_child_mode_and_refines(self) -> None:
        full_mix = LowRankCoherentMixture.from_propagated_means(
            self.indices, self.propagated_means, np.full(6, 1.0 / 6.0)
        )
        # Fold to the 3 parent centroid means only
        parent_means = [
            0.5 * (self.propagated_means[0] + self.propagated_means[1]),
            0.5 * (self.propagated_means[2] + self.propagated_means[3]),
            0.5 * (self.propagated_means[4] + self.propagated_means[5]),
        ]
        p_inds = OntologyIndices(("ECE", "Psych", "Bio"))
        coarse_mix = LowRankCoherentMixture.from_propagated_means(p_inds, parent_means, np.full(3, 1.0 / 3.0))
        self.assertEqual(coarse_mix.rank, 3)

        child_port = self.propagated_means[4] - self.propagated_means[5]
        child_port = child_port / np.linalg.norm(child_port)
        leak_before = observable_leakage(coarse_mix.frame, full_mix.frame, child_port)
        self.assertGreater(leak_before["occupied_leakage"], 0.2)
        refined_q, added = refine_frame_for_port(coarse_mix.frame, full_mix.frame, child_port)
        self.assertTrue(added)
        self.assertEqual(refined_q.shape[1], 4)
        leak_after = observable_leakage(refined_q, full_mix.frame, child_port)
        self.assertLess(leak_after["occupied_leakage"], 1e-10)

        # Structural cell insertion via ObeliskSystem.refine_cells
        d = self.system.dim
        self.system.set_gaussian_state(self.propagated_means[0], np.zeros((2 * d, 2 * d)))
        new_cell = SmoothCell(a=0.58, b=0.26, theta=1.15)
        sys2, inds2, rep = insert_ontology_distinction(
            self.system, self.indices, "Bio:PCR", new_cell, parent="Bio"
        )
        self.assertEqual(sys2.n_cells, self.system.n_cells + 1)
        self.assertEqual(len(inds2), len(self.indices) + 1)
        self.assertAlmostEqual(rep["retained_trace"] + rep["lost_trace"], rep["eta_before"], places=8)

    def test_byte_span_corpus_index_menu_order_and_blast_radius(self) -> None:
        docs = [
            ("d0", "Solar microgrid inverters stabilize voltage. Secondary simulation details follow here.", np.eye(6)[0]),
            ("d1", "Digital PID controllers damp converter oscillations. Hardware bench traces follow.", np.eye(6)[1]),
            ("d2", "Social cognition and theory-of-mind tasks in adults. Behavioral protocol details.", np.eye(6)[2]),
            ("d3", "Cytokine signaling in tumor immunology cohorts. Flow cytometry methods.", np.eye(6)[5]),
        ]
        normed = np.column_stack(self.propagated_means)
        normed = normed / np.linalg.norm(normed, axis=0, keepdims=True)
        coupling = np.abs(normed.conj().T @ normed)
        sites = np.array([[c.a, c.b, c.theta] for c in self.system.cells[3:9]])
        index = ByteSpanCorpusIndex.from_documents(self.indices, docs, coupling, sites_ab_theta=sites)
        menu_info = index.menu()
        self.assertEqual(menu_info["n_distinctions"], 6)
        post = OntologyDictionary(self.indices, np.array([0.05, 0.80, 0.05, 0.05, 0.02, 0.03]))
        ordered = index.order(post, top_k=2, max_tokens=40, headline_first=True)
        self.assertEqual(ordered["served"][0]["doc_id"], "d1")
        self.assertIn("Digital PID controllers", ordered["served"][0]["text"])
        self.assertLess(ordered["tokens_served"], ordered["total_corpus_tokens"])
        blast = index.blast_radius("ECE:Control", threshold=0.05)
        self.assertTrue(len(blast["same_parent_coupled"]) + len(blast["cross_parent_bridges"]) >= 1)
        routed = index.routed_order(
            post,
            doc_primary_tokens=np.array([0, 1, 2, 5]),
            lexical_scores=np.array([1.0, 3.0, 2.0, 4.0]),
            min_slot_mass=0.04,
            top_k=2,
            max_tokens=40,
        )
        self.assertEqual(routed["served"][0]["doc_id"], "d1")
        self.assertGreater(routed["candidates_skipped_pct"], 0.0)


if __name__ == "__main__":
    unittest.main()
