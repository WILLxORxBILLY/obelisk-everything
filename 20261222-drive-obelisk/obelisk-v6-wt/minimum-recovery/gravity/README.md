# Gravity through orthogonality

[Read the paper](../../output/pdf/Obelisk-Gravity-Orthogonality.pdf). Pages 1-3 give a local gravitational compass. Pages 4-5 apply the optical calculation to the Obelisk packet problem.

## Claim and assumptions

Consider an event in a smooth four-dimensional spacetime with a known Lorentzian inner product at the event. Use initially parallel infinitesimal geodesic separations, marked spatial frames, known relative boosts, proper time and exact second derivatives of cosines at zero. The dimension of the space of algebraic curvature tensors is 20. Four observer velocities can give at most 17 independent angular readings. The five listed velocities give 19. A single relative volume acceleration completes reconstruction. The bound counts distinct central velocities and scalar linear readings in this experiment. It does not count physical particles, address noise or higher time derivatives, or assert a minimum for other measurement protocols.

For light, the affine normalization is fixed by unit launch frequency. Obelisk's packet application assumes a Schwarzschild exterior and the calibration 2M/r = E/(6q). The inverse problem leaves the metric dynamics and the physical selection of that calibration open. The complexity result concerns a family of encoded source records. Its sequence criterion is an equivalence and leaves P versus NP open.

## Verification

From this directory run the following commands. The Python checks use SymPy 1.14.0. The Lean build requires a built Obelisk v6 checkout with its Lake dependencies, including Obelisk.Recovery. The verified revision and Lean version are the first two lines of check.log. The checkout and toolchains are external to this archive.

```sh
python3 verify.py
python3 certificate.py
bash check.sh /absolute/path/to/obelisk-v6
```

- verify.py constructs the curvature matrix in bivector order 01, 02, 03, 23, 31, 12. It verifies the timelike and mixed ranks, determinant and all 20 row deletions. It differentiates the Schwarzschild metric before taking the equatorial frame, checks normalized cosine derivatives and enumerates the smallest binary example. The imported null-screen check in gravity-recovery/check.py prints its own shear convention. That convention has the opposite sign from the two cosine derivatives.
- certificate.py regenerates Compass.lean from the explicit frame list and inverse. Lean verifies the injectivity of that particular real linear map. The geometric interpretation of the matrix and the general four-velocity lower bound are proved on paper.
- Optical.lean proves the screen inversion, ambiguity, spherical scaling, possible readings and the abstract eventual-agreement theorem for an exhaustible test family closed under finite calculus. The correspondence with time-bounded algorithms and the reduction on tripartite input lists are given in the paper.
- check.sh compiles 14 modules into a new temporary directory. The logs record the axiom reports and exact arithmetic checks. The PDF contains links to the background literature. No claim of priority is made.
