"""Small reproducible example of the exact fixed-K coherent mixture (engine/coherent_bridge/finite_mixture.py).

Native-port parity preparation on a full-rank 3-cell ObeliskSystem: eight atoms alpha = a x, x in {+-1}^3,
read once through the three native ports in sequence (passive homodyne, zeta = 1/2). Prints:
  * the engine readout matrix M and perm(M) (Prop 2.3': a nonzero permanent certifies the cubic product
    witness E[y1 y2 y3] = chi perm(M); a zero permanent would NOT show that every readout is blind);
  * the exact posterior P(chi = +1) from the mixture, from direct enumeration, and from the independent
    Gaussian-reference decoder (Thm 2.1'), which must agree in this regime;
  * the decoder's verdict once declared process noise is added (inapplicable, which says nothing about
    any advantage).
This is an inference-correctness check. It is not a task benchmark and says nothing about hardware.

Run: PYTHONPATH=. .venv/bin/python engine/coherent_bridge/example_finite_mixture.py
"""
from __future__ import annotations

import math

import numpy as np

from engine.coherent_bridge.finite_mixture import (
    FiniteCoherentMixture,
    GaussianReferenceDecoder,
    logsumexp,
    native_readout_matrix,
    parity_cube_components,
    permanent3,
)
from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise
from engine.coherent_bridge.smooth_profiles import SmoothCell


def main() -> None:
    cells = [SmoothCell(a=0.90, b=0.20, theta=0.0), SmoothCell(a=0.88, b=0.25, theta=math.pi / 2.0),
             SmoothCell(a=0.68, b=0.30, theta=math.pi)]
    system = ObeliskSystem(axiom="finite mixture example axiom A", cells=cells, orders=(16, 12, 32))
    a, zeta = 1.3, 0.5
    weights, means, covs, labels = parity_cube_components(system, a)
    ports = [system.native_port(j) for j in range(3)]
    M = native_readout_matrix(system, ports, zeta, amplitude=a)
    print("readout matrix M (engine, native ports, zeta = 1/2):\n", np.round(M, 4))
    print(f"perm(M) = {permanent3(M):.4f}  (orthogonal cell ports would give amp^3 = {(math.sqrt(2 * (1 - zeta)) * a) ** 3:.4f})")

    mix = FiniteCoherentMixture(system, weights, means, covs, labels)
    dec = GaussianReferenceDecoder(system, weights, means, covs)
    rng = np.random.default_rng(4)
    x_true = np.array([1.0, -1.0, -1.0])
    ys = M @ x_true + math.sqrt(0.5) * rng.normal(size=3)
    for b, y in zip(ports, ys):
        mix.passive_observe(b, float(y), zeta)
        dec.passive_observe(b, float(y), zeta)

    ll = np.array([-float(np.sum((ys - M @ np.array(lab[0])) ** 2)) for lab in labels])
    direct = np.exp(ll - logsumexp(ll))
    res = dec.decode()
    p_mix = sum(w for w, lab in zip(mix.weights, labels) if lab[1] == 1)
    p_dir = sum(w for w, lab in zip(direct, labels) if lab[1] == 1)
    p_dec = sum(w for w, lab in zip(res["weights"], labels) if lab[1] == 1)
    print(f"true chi = +1; readings y = {np.round(ys, 4)}")
    print(f"P(chi=+1): mixture {p_mix:.12f}  direct enumeration {p_dir:.12f}  reference decoder {p_dec:.12f}")
    print(f"max |w_mix - w_direct| = {np.max(np.abs(mix.weights - direct)):.2e}; "
          f"max |w_mix - w_decoder| = {np.max(np.abs(mix.weights - res['weights'])):.2e}")
    print(f"log evidence: mixture {mix.log_evidence:.12f}  decoder-implied {res['log_evidence_mixture_implied']:.12f}")
    agg = mix.aggregate_moments()
    print(f"aggregate R consistency |sum pi_k R_k - (m m^H + C(P_bar))| = {agg['R_consistency_error']:.1e}; "
          f"min eig V_phys over components = {mix.min_vphys_eig():.3f}")

    noisy = GaussianReferenceDecoder(system, weights, means, covs)
    noisy.evolve(0.2, process_noise=ProcessNoise.distributed(0.05))
    verdict = noisy.decode()
    print(f"with declared process noise: applicable = {verdict['applicable']}; reasons = {verdict['reasons']}")


if __name__ == "__main__":
    main()
