"""The endpoint residual is the witness form at η = 2√2."""
import unittest

import numpy as np
from numpy.polynomial.laguerre import laggauss


class EndpointResidual(unittest.TestCase):
    def test_endpoint_residual_matches_the_witness_form(self) -> None:
        h = np.sqrt(2.0)
        kappa = (3.0 - 1.0) / (2.0 * h)
        nodes, weights = laggauss(40)
        mode = np.cos(h * nodes) + kappa * np.sin(h * nodes)
        rng = np.random.default_rng(7)
        for width in (2, 3, 5):
            levels = np.sort(rng.uniform(-h, h, width))
            frame = rng.normal(size=(width, 2)) + 1j * rng.normal(size=(width, 2))
            orthogonal, _ = np.linalg.qr(frame)
            positive, negative = orthogonal[:, 0], orthogonal[:, 1]
            overlap = (2.0 + 1j * levels) / ((1.0 + 1j * levels) ** 2 + 2.0)
            coupling = np.outer(positive, positive.conj()) - np.outer(negative, negative.conj())
            response = coupling / (1.0 + 1j * (levels[:, None] - levels[None, :]))
            response = 0.5 * (response + response.conj().T)
            pullback = overlap * negative
            image = response @ pullback
            form = np.vdot(image, (response + np.eye(width) / 3.0) @ image).real
            mass = np.vdot(pullback, pullback).real
            shifted = (response + (2.0 / 3.0) * np.eye(width)) @ pullback
            generator = np.eye(width) - coupling
            spectrum, basis = np.linalg.eigh(0.5 * (generator + generator.conj().T))
            root = (basis * np.sqrt(np.clip(spectrum.real, 0.0, None))) @ basis.conj().T
            energy = 0.0
            for time, weight, sample in zip(nodes, weights, mode):
                vector = (
                    np.sqrt(2.0) * root @ (np.exp(1j * time * levels) * shifted)
                    - (4.0 / 9.0) * sample * negative
                )
                energy += weight * np.vdot(vector, vector).real
            target = 16.0 / 81.0 - (8.0 / 27.0) * mass - 2.0 * form
            self.assertAlmostEqual(energy, target, places=6)
            resolvent = np.eye(width) - response
            moment = [1.0]
            vector = pullback
            for _ in range(4):
                moment.append(2.0 * np.vdot(pullback, vector).real)
                vector = resolvent @ vector
            gap = (
                moment[4]
                - (10.0 / 3.0) * moment[3]
                + (11.0 / 3.0) * moment[2]
                - (4.0 / 3.0) * moment[1]
            )
            self.assertAlmostEqual(gap, -2.0 * form, places=8)
