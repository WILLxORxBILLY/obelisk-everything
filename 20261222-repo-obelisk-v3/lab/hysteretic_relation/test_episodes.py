"""Check that a logged kick is applied once, before its first sensor reading."""

import unittest

import numpy as np

from engine.coherent_bridge.obelisk_system import ApexReference, ObeliskSystem
from engine.learned_map.constitutive_trainer import (
    ConstitutivePortTrainer,
    ConstitutiveTrainerConfig,
    multiscale_bulk_cells,
)
from engine.learned_map.port_trainer import FixedNativeFieldBasis
from lab.hysteretic_relation.comparison import (
    evaluate_information_policy,
    evaluate_probe_policy,
    fit_probe_comparison,
)
from lab.hysteretic_relation.episodes import RecordedProbe, constitutive_episode, fit_obelisk_arms
from lab.hysteretic_relation.reference import BoucWenReference
from lab.hysteretic_relation.source import Params, State


class ConstitutiveEpisodeTests(unittest.TestCase):
    def test_kicks_share_one_episode_without_replaying_hidden_conditioning(self):
        first = np.zeros((2, 4))
        second = np.ones((3, 4))
        second[1, 3] = np.nan
        episode = constitutive_episode((
            RecordedProbe(1, -1.0, first),
            RecordedProbe(0, 1.0, second),
        ))

        np.testing.assert_array_equal(episode.stream.observations, np.vstack((first, second)))
        np.testing.assert_array_equal(episode.stream.dts, np.full(5, 0.3))
        np.testing.assert_array_equal(episode.controls, [
            [0.0, -1.0],
            [0.0, 0.0],
            [1.0, 0.0],
            [0.0, 0.0],
            [0.0, 0.0],
        ])

    def test_active_and_frozen_entry_point_fits_and_replays(self):
        cells = multiscale_bulk_cells(4)
        system = ObeliskSystem(
            "A", cells, orders=(14, 10, 24), roughness_scale="none",
            reference=ApexReference(-2.0, "episode fit test", resolution=(0, 1), window=4, quadrature=(14, 12, 24)),
        )
        trainer = ConstitutivePortTrainer(
            FixedNativeFieldBasis.from_system(system), 4,
            ConstitutiveTrainerConfig(
                pairs=((0, 2),), port_basis="effect", validation_start="restart", noise_mode="drive_ports",
            ),
            n_drive_ports=2,
        )
        theta = trainer.init_theta(cells, initial_drive_cells=[cells[1], cells[3]])
        training = (
            (RecordedProbe(0, 1.0, np.array([[0.1, 0.0, 0.1, -0.1], [0.2, -0.1, 0.0, 0.1]])),),
            (RecordedProbe(1, -1.0, np.array([[-0.1, 0.2, -0.2, 0.0]])),),
        )
        validation = ((RecordedProbe(0, -1.0, np.zeros((1, 4))),),)
        arms = fit_obelisk_arms(trainer, theta, training, validation, maxiter=1)
        self.assertEqual(set(arms), {"OB", "OB_frozen"})
        for arm in arms.values():
            self.assertTrue(np.isfinite(arm["fit"]["val_nll"]))
            self.assertEqual(len(arm["training_replays"]), 2)
            for replay in arm["training_replays"]:
                self.assertLess(replay["nll_diff"], 1e-9)
                self.assertLess(replay["z_diff"], 1e-9)
                self.assertTrue(replay["audit"]["uses_apex_dynamics"])
                self.assertEqual(replay["audit"]["coherent_writes"], 1)

        reference = BoucWenReference(Params(), (State(h=-0.3), State(h=0.3)), noise_sd=0.1)
        comparison = fit_probe_comparison(
            trainer, theta, training, validation, seed=4, maxiter=1, reference_candidates=(reference,),
        )
        test = ((
            RecordedProbe(1, 1.0, np.array([[0.2, np.nan, -0.1, 0.0]])),
            RecordedProbe(0, -1.0, np.array([[0.1, 0.0, 0.3, -0.1]])),
        ),)
        scores = comparison.score(test)
        self.assertEqual(set(scores), {"OB", "OB_frozen", "LG", "NN", "BW_ref"})
        for result in scores.values():
            self.assertEqual(result["n_readings"], 7)
            self.assertEqual(result["episodes"][0]["readings_by_probe"], [3, 4])
            self.assertEqual(result["episodes"][0]["kicks_by_probe"], [1, 1])
            self.assertAlmostEqual(result["nll"], sum(result["episodes"][0]["nll_by_probe"]))
            self.assertTrue(np.isfinite(result["nll_per_reading"]))

        fixed_action = (0, 1.0)
        paired = evaluate_probe_policy(
            comparison,
            (State(h=-0.3), State(h=0.3)),
            Params(),
            (fixed_action,),
            lambda history: fixed_action,
            seeds=(5, 6),
            rest_tolerance=1e-6,
        )
        self.assertEqual(paired["kick_budget"], 1)
        self.assertEqual(paired["adaptive_actions"], [[fixed_action], [fixed_action]])
        for differences in paired["adaptive_minus_fixed_nll_by_episode"].values():
            self.assertEqual(differences, [0.0, 0.0])

        information = evaluate_information_policy(
            comparison, (State(h=-0.3), State(h=0.3)), Params(),
            budget=1, seeds=(5, 6), rest_tolerance=1e-6, policy_seed=5, samples_per_preparation=32,
        )
        for differences in information["adaptive_minus_fixed_nll_by_episode"].values():
            self.assertEqual(differences, [0.0, 0.0])
