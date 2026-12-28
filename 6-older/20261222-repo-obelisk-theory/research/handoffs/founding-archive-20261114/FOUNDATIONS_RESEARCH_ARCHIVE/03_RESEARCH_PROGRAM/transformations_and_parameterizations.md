# Transformations and parameterizations

The conversation’s useful transformations are changes of representation that make a comparison legal. They are not feature-engineering tricks for their own sake.

**Frames.** A state \(\psi_i\) and a translator \(U_{ij}\) must be transformed together. A parameterization that rotates one and not the other manufactures holonomy. The first diagnostic is to apply a random local frame and watch \(\mathcal C_{ijk}\). If it moves, the estimator is not gauge-invariant and cannot be used for H8.

**Scale.** \(K_\ell\) smooths points into a density. \(\ell\) is a parameter with a unit, not a knob. Report the forecast as a function of \(\ell\). A result that exists at one kernel width and vanishes at the neighboring widths is a smoothing artifact. Renormalization, in the chat’s later phrasing, is the question of which observables are stable across a range of \(\ell\).

**Filtration.** Persistent homology depends on how a network becomes a complex. The chat’s own warning: sensitivity to representation. Pre-register the filtration. Run one alternative. Publish both.

**Alignment before similarity.** Cosine similarity is legal on vectors that share axes: the same counties, the same horizon, the same units. It is not legal on a raw hydrodynamic field versus a raw embedding. CKA is the chat’s suggestion when the spaces differ. A divergence is the suggestion when the objects are probabilities. Stacking weights are fit only on forecasts that were already out of sample.

**Closures.** \(J=-D\nabla\rho+\chi\rho\nabla U\) is a parameterization of the flux. \(D\), \(\chi\), and the potential \(U\) need definitions in the data. Diffusion versus taxis is identifiable only if the design varies the potential and the density separately. The chat does not claim the 2025 paper solved identification for every term.

**Bond dimension and latent size.** A matrix-product state has a bond dimension. A DySIB-style encoder has a latent dimension. Both are complexity parameters and belong inside the prediction-plus-complexity objective the Wolfram turn writes down. Grow them until the held-out score stops improving, then stop.

**Time.** Every parameter above is estimated on a past window. The window is part of the parameterization. A fit that peeks is a different model, and the chat’s criticism of historical reconstruction is exactly this point.
