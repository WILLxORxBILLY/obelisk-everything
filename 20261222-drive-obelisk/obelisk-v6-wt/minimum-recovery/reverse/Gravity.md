# How much gravity can binary exchange test?

[Lean proof](Gravity.lean) · [Check log](gravity.log) · [Algebra](BinarySign.md)

## The nearest historical precedents

| Starting point | What was obtained | Added structure |
|---|---|---|
| C. F. von Weizsäcker's binary quantum alternatives, reconstructed by [Holger Lyre, sections 2 and 3](https://arxiv.org/pdf/quant-ph/0309183#page=4) | A spinor description of spacetime and a proposed frame for gravity | Complex quantum theory, symmetry and identification of a spin frame with spacetime data |
| [Martin Kober, 2009, pp. 12–13](https://arxiv.org/pdf/0905.3828#page=12) | A gravitational frame constructed using spinor fields. Equation 66 is a spatially integrated linear approximation | Translation gauge description, spinor field equations and approximations. His [later proposal](https://arxiv.org/abs/1809.02469) adds many-alternative states and interactions |
| [Thomas Görnitz, 2010, pp. 9 and 18](https://arxiv.org/pdf/1008.4558#page=18) | A relation between Einstein and stress tensors in a homogeneous cosmology | Energy–wavelength postulate, thermodynamics, cosmological geometry and extension of proportionality to local changes |
| [Roh Suan Tung and Ted Jacobson, 1995](https://arxiv.org/abs/gr-qc/9502037) | General relativity from a spinorial action | Spinor one-forms, covariant differentiation and a choice of action |
| [Ted Jacobson, 1995](https://arxiv.org/abs/gr-qc/9504004) | Einstein's equation as a local equilibrium condition | Local causal horizons, area entropy, heat flux, Unruh temperature and the Clausius relation |
| [Zheng-Cheng Gu and Xiao-Gang Wen](https://arxiv.org/abs/0907.1203) | Gapless helicity-two modes in a quantum spin model. The controlled example has cubic dispersion | A particular interacting many-body Hamiltonian |
| [Daniel Carney and collaborators, 2025](https://arxiv.org/abs/2502.17575) | Newton's law in microscopic entropic models | Qubits or oscillators with specified couplings and thermal dynamics |

These are distinct targets. I found no derivation of full nonlinear general relativity from just two anticommuting involutions. This is a scoped literature finding. It establishes no priority claim.

## A test using the actual Obelisk directions

The earlier [NullVacuum proof](../../../obelisk-v6/core/ObeliskV6/Bridges/NullVacuum.lean#L95) uses six axial rays and three rational rays in the coordinate planes. Here the question is whether we can use the preparations already involved in the entropy proofs. Work over real coefficients and use the complex Hermitian chart with Y = iXZ. The determinant of tI + xX + yY + zZ is t² − x² − y² − z². Thus every unit direction v supplies a null vector k = (1,v).

Use the six signed axes and the following unit directions.

    s = (2,1,−2)/3        n = (1,2,2)/3         u = (2,−2,1)/3

Let H be a real symmetric spacetime form. A reading means H(k,k). Suppose the first eight readings vanish, using the axes, s and n. Then [remaining](Gravity.lean#L56) gives exactly

    H(k,k) = H₀₀(t²−x²−y²−z²) + 2 H₁₂(xy+xz−yz).

The ninth direction u is blind to the second term. The six signed axial readings force every H₀ᵢ to vanish. Under this condition the sum of the three readings of any orthonormal spatial frame is 3H₀₀ plus the spatial trace. Thus any second orthonormal frame contributes at most two independent constraints.

Exchange only the last preparation by X conjugation. This takes u to (2,2,−1)/3. The ninth reading becomes **8 H₁₂ / 9**. The explicit [counterexample](Gravity.lean#L93) sets H₁₂ = H₁₃ = 1 and H₂₃ = −1 with all other independent entries zero. Both frames miss it. The changed test sees it.

The nine changed readings determine any symmetric form modulo a multiple of the Lorentz metric, by applying the kernel result to the difference of two forms. Nine is minimal among scalar evaluations on fixed null directions. Symmetric forms in four dimensions have ten parameters and the metric spans a one-dimensional invisible subspace. This lower bound is a dimension argument. The Lean file proves the specific kernel and witness.

## What this gives the gravity program

For the [conformally flat calculation](../../../obelisk-v6/ObeliskV6/Analysis/NonlinearEquilibrium.lean#L88), take one positive f, one Hessian F and one stress tensor T at the point. Put H = F − 4πG f T. Assume on the nine changed rays the repository's pointwise Clausius law with entropy density 1/(4Gℏ), cut area f⁻² and stationary second variation −2F(k,k)/f³. Then [finite_clausius](Gravity.lean#L132) proves

    F(k,k) = 4πG f T(k,k)    for every null k.

Under the geometric identification g = η/f² and R(k,k) = 2F(k,k)/f this gives the null projection of Einstein's equation. The theorem takes the stated area variations as input. For the literal area f⁻², requiring stationarity along all the probes at once forces df = 0 at that point. Applying it at general points requires a separate construction of the cuts. The theorem does not establish their existence.

The exchange changes which components can be tested. It provides no local heat law, value of G, spacetime scale, or gravitational source. Null contractions also leave the metric term undetermined. The repository's [scale analysis](../../../obelisk-v6/ObeliskV6/Analysis/Information/ScaleAndArea.lean) explains why normalizing the states discards absolute scale. Testing the gravitational equation requires access to directional focusing and stress in addition to the cell algebra.

## Reproduction

From this directory, with the preceding study builds present, run **bash check.sh Inverse Rigidity Algebra Gravity**. The check used Lean 4.36.0 against the built v6 checkout b52ee00427ee9f7ac1e694f1b616ac3aac4450c8. The local source is separate from that checkout.
