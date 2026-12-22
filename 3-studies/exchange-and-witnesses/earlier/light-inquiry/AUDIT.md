# Can a graph price a lost distinction?

**Support must be justified.** The graph does not prescribe which labels exist. Under the binary comparison rule $x=\partial^\top s$, with all vertex assignments admitted, the largest class has size $2^b$, where $b=\dim(\mathrm{im}\,\partial^\top\cap\ker\partial)$. For the complete three-by-three graph, $b=0$ although the cycle rank is four. For unequal-label comparisons with three or more available values, the largest class has size ten on this graph. [Derivation and checks](../otherness/Otherness.html#nine). The following audit concerns the supplied physical model.

**Claim under review.** In the [last answer in the shared discussion](https://chatgpt.com/share/6b1c8a07-d3d0-83ea-bdd3-b97f8eb8c7d5), the largest reference-assisted free-energy decrease of a binary overlap reduction is $k_BT\beta_1(\Gamma)\ln 2$. **Verdict — conditional on a named input.** The represented overlap must have complete index $2^{\beta_1}$. In the finite binary character model this is equivalent to retaining at least one entire parity class. A graph by itself does not imply this. The statement concerns a defined change of state. It supplies no universal law for power, friction, longevity, or the cost of making the state.

## What each step needs

| Step | Finding | Conditions |
|---|---|---|
| Boundary → two observable algebras | Conditional | Same physical representation, actual inclusion, specified trace. Use the finite binary character model of [chapter 2](synthesis/02.md). |
| Inclusion → reduction | Passed | Finite-dimensional unital star algebras with a faithful trace. Take the trace-preserving conditional expectation $E$ onto $B$. |
| Reduction → entropy difference | Passed | $D(\rho\Vert E\rho)=S(E\rho)-S(\rho)$, supported logarithms, nats throughout. |
| Entropy difference → state free-energy difference | Passed | Positive temperature and the same Hamiltonian before and after, with $E(H)=H$. The joint Hamiltonian must be fixed by the amplified expectation when references are present. |
| Maximum over states → log index | Passed | [Gao, Junge and LaRacuente](https://arxiv.org/pdf/1909.01906v3#page=8), Theorem 3.1 applied at order one to each finite matrix amplification. Take the supremum over reference sizes. |
| Log index → binary cycle count | Conditional | Represented labels of equal vertex parity must fill some entire class. Otherwise use $\ln \max_y|C_y|$. |
| State difference → actual dissipation or writing cost | Failed as a general inference | The [controlled register](synthesis/03.md) has identical visible trajectory laws for different work costs. |
| A common cone → identical physical ontology | Out of scope for the theorem | Neither a propagation law nor the physical realization of a detector follows from an isomorphism of cones. |

### Is the Hamiltonian hypothesis dispensable?

There is an exact remainder for any self-adjoint $H\in R$,

$$
F(\rho)-F(E\rho)
=k_BT D(\rho\Vert E\rho)+\operatorname{Tr}\rho(H-EH).
$$

Trace orthogonality proves the formula. Vanishing of the correction for all states forces $H=EH$, since states separate self-adjoint elements. The worst absolute correction is exactly $\lVert H-EH\rVert_\infty$, attained on an extreme eigenspace. Thus the energy condition is necessary for the all-state equality and the possible error has a sharp size. For $Z$-dephasing and $H=\Delta X$ the two pure $X$ eigenstates give $k_BT\ln2\pm\Delta$. A sufficiently costly dephasing can even increase state free energy. With $T>0$, fixing a full-rank Gibbs state is equivalent to fixing its Hamiltonian up to the irrelevant scalar by functional calculus.

### The smallest relevant checks

A tree permits only singleton parity classes, with zero loss. A square with all sixteen edge labels has eight classes of two. Each complementary pair spans a two-dimensional block if every label occurs once. Pinching onto its diagonal has complete index two. If only the zero label is present the *same* square has index one. Presence of one entire pair suffices for two. At 300 K, using the [SI value of Boltzmann’s constant](https://physics.nist.gov/cgi-bin/cuu/Value?k), $k_BT\ln2\simeq2.871\times10^{-21}$ J. That is an upper endpoint. Zero is also attainable in every class.

The separate [categorical overlap worktree, Theorem 2](/Users/will/.codex/worktrees/categorical-overlap/obelisk-v6/research/categorical-overlap/overlap.md) reports an index-three tree with braided free-charge data. That paper-level result was not needed or independently certified here. Its trace conventions must be maintained. Mapping a categorical weight to a laboratory density and Hamiltonian is an additional physical construction. Likewise C12, C14 and C17 of [Obelisk's theory](../chatgpt-intake/THEORY.md) distinguish a determinant cone, the null response and the cited positive-energy sign. None fixes the gap in joules.

### A consequence for acquisition

For an additive Hamiltonian and ordinary trace, subtracting $F(\rho_A)+F(\rho_B)$ from $F(\rho_{AB})$ cancels the energy terms and gives $k_BT I(A;B)$ in nats. With an interaction term the difference also contains its mean energy. Compare [Bruschi et al., pp. 2–3](https://arxiv.org/pdf/1409.4647v2#page=2). For dephasing a useful exact example is the fair ensemble of opposite diagonal polarizations. The two states are individually pure, have a maximally mixed average, and are perfectly distinguished by a diagonal analyzer. Dephasing in horizontal/vertical sends each to that average. The missing bit can be priced as a loss of correlation with the classical preparation label. If one starts by discarding the label, the average state is unchanged. Accounting for the **joint record** reverses the inference about whether anything was lost.

## What was checked

* **External theorem.** Li Gao, Marius Junge and Nicholas LaRacuente, [*Relative entropy for von Neumann subalgebras*](https://doi.org/10.1142/S0129167X20500469), IJM 31 (2020), 2050046. Read [arXiv v3, 16 September 2019](https://arxiv.org/abs/1909.01906v3), §3, especially pp. 8–11, Theorem 3.1 and the finite-dimensional formula. The order constant defined by $\lambda x\le E(x)$ is $1/I_k$ at amplification $k$. Their finite-dimensional theorem proves the supremum equality. Normalizing a faithful trace rescales both densities and cancels out of the relative entropy. The use at each amplification is verified. No assumption of arbitrary infinite-dimensional equality. The source was read online, with no PDF retained.
* **Project sources.** Read the archived overlap proof and compared SHA-256 with the worktree at `14b1973c112c1087b546ce1b8d03a663d7267739`. Both copies of `overlap.md` gave `17d4404963ba209c96f9447e7e9d25e2b01ebaf410d0f6e726d59ce7288d17db`. Read the chart and boost in the intake worktree at `bcc0082ba77e69a513a7da940a16c0c6ee299566`. These are local sources. The proof in chapter 2 restates the binary argument. The original conversation’s archive attachments were not independently re-audited.
* **Provenance.** Review on 11 December 2026. The lead review is a self-review, with three separate synthesis agents cross-checking each other's proof chapters. These are paper proofs. No claim of publication priority or independent external peer review. The next discriminating check in a target representation is to enumerate the represented edge labels, test for a complete parity class, and verify $E(H)=H$ for a physically calibrated generator. Every allowed instrument outcome must separately preserve the visible algebra for the adaptive impossibility result.

## Reproduce the checks

Run the following from the inquiry folder. Python 3 with NumPy and SciPy runs the examples. The optional original CIE file is described in [the colour note](COLOR.md). Lean uses the existing Obelisk mathlib environment.

```sh
python3 checks/spectra.py
python3 checks/overlap.py
python3 checks/write.py
(cd ../chatgpt-intake && lake env lean -DwarningAsError=true ../light-inquiry/checks/Boundary.lean)
```

[Lean source](checks/Boundary.lean) and [axiom report](checks/lean.txt) cover equality of finite adaptive binary decision trees under branch closure, factorization through idempotent views, and the two real half-width inequalities. They do not encode matrix positivity, the entropy or index theorems, the probability integration step, or thermodynamic laws. [Overlap check](checks/overlap.py) and [output](checks/overlap.json) cover all 64 subgraphs of $K_{2,3}$, explicit one- and two-copy matrices and a finite rank-shell calculation through 128 copies. Graph counts and shell masses are exact. Entropy and matrix spectra are numerical. [Write check](checks/write.py) and [output](checks/write.json) use a matrix exponential with accumulated rewards, independently of the closed-form trajectory calculation.
