# 04 · The ten words minimize the bounded action

[Interactive atlas and cell inspector](results/Finster.html) · [Coverage figure](results/coverage.png) · [Frontier](atlas/02-frontier.png) · [Full replay](proof/check.log) · [Reproduction](Replay.md)

Starting from [3259233](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3259233e29a166cc068d8f142115e262e0e11d33), I obtain an independent computer-assisted proof of the [claim at af428fa8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/ELEVEN.md). The proof retains the exact kernel from that source. The [counterexample to the archived root estimate](../bulk/README.md) still stands. The new proof bypasses that estimate completely.

## Statement

Let $\mu$ be a Borel probability on Hermitian operators on $\mathbb C^4$ with at most two strictly positive and two strictly negative eigenvalues and integrable trace of mean one. For the four root moduli $r_i$ of the product of independently drawn operators, count algebraic multiplicity and define
$$
 T=\mathbb E(\textstyle\sum r_i)^2,\qquad
 S=\mathbb E\left[\textstyle\sum r_i^2-(\sum r_i)^2/4\right].
$$
Then
$$
 \boxed{S+T/8\ \ge\ 17/640.}
$$
At $T\le9/80$ the minimum of S is $1/80$. Both equality problems have the same unique solution up to common unitary conjugation. Put weight $1/10$ on each of $(I\pm\sqrt2\Gamma_i)/4$ for five pairwise anticommuting Hermitian involutions. This is the signed five-axis frame obtained from the [Obelisk words](../frames/README.md).

The original action, its multiplier and the size constraint are inputs. The primitive relations identify the geometry used in the equality statement. They supply neither a dynamical selection rule nor the objective.

## How the remaining comparison closes

1. [Report 01](domain/README.md) gives the exact shape projection, the determinant boundary, multiplicities and the compact residual after the two earlier estimates. A closed-box intersection criterion reduces the grid to 734 possible shapes. I deliberately cover the whole grid again, using the contact estimate only when **both** shapes lie strictly inside its domain. This checks mixed pairs. The [small-split theorem](../band/README.md) remains valid with its stronger local stability constant.
2. [Report 02](analytic/README.md) replaces the root solver with an affine chord in the determinant and a multiplier on the largest paired product. An [exact example](analytic/example.log) shows why simply combining the chord and the unconstrained vertex fails. The affine chord is valid for either slope. Its coarser equal-magnitudes majorant needs a slope sign. The report corrects an earlier overstatement of that sign. The verifier explicitly checks $288P+176gs>0$ on each computed box.
3. [Report 03](proof/README.md) proves the remainder, curvature and interpolation bounds behind the [verifier](proof/replay.cpp). Every nondelegated admissible pair has normalized slack $L_{1/8}-K\ge 2^{-35}$. The [local proof](../cells/README.md) covers all orientations, signs and weights on delegated boxes. The global minimum slack is zero.
4. The [ledger](proof/ledger/) covers every one of the 269,745 unordered base pairs. A full replay in reversed pole order visited 12,081,937 computed leaves, 667,516 exclusions and 34,837 delegations. It regenerated 241,370,330 weight-interval tests at the computed leaves and reproduced each recorded minimum. The weakest bound was $\mathtt{0x1.01c0ad1cp{-}35}$, about $2.9303\cdot10^{-11}$, in base pair 267404. These are **lower bounds on boxes**, not measured distances to equality. The [independent check](independent/README.md) reconstructs all 31,427 coefficient entries and checks selected worst cases with rational arithmetic. A second partition of the costliest pair, 267467, [passed separately](proof/alternate/joined.log).
5. The [equal-shape analysis](atlas/slack/README.md) has a different purpose. It exhibits actual quadratic and linear approaches to equality on continuous slices, verified by exact polynomial inequalities. The [sampled paths](atlas/slack/index.html) illustrate them.

The verification combines written arguments, exact certificates and a full directed binary64 traversal. Lean checks the [domain](domain/Maps.lean), [penalty](analytic/Chord.lean), [interpolation](proof/Chords.lean) and [previous scalar steps](../lean/README.md). No claim of an end-to-end Lean formalization is made.

## Why this gives the theorem for arbitrary measures

Use the [exact angular and radial Gram certificates](../kernel/README.md) and [measure proof](../geometry/README.md). For physical trace $t>0$ put $N=\|4x/t-I\|_{HS}$ and write $x=tN A/4$. Thus $w=2/N$. Set $Q=(w-1/\sqrt2)^2+4\xi^2+d^2$. Apply the comparison to the positive-trace part truncated by $t\ge1/R$, $\|x\|_{HS}\le R$, without renormalization. The other pairs have nonnegative cost. After scaling, integrating the kernel leaves a constant feature and a squared spectral feature plus nonnegative squares. Monotone convergence on the retained terms gives
$$
 S+T/8\ge \frac{17}{640}\left(\int t_+^2\,d\mu\right)^2+
 \frac{10^{-6}}{256}\left(\int_{t>0}t^2N^2Q\,d\mu\right)^2 .
$$
Only these nonnegative terms pass to the limit. No global integrability assumption on all kernel entries is needed. Jensen gives $\int t_+^2\ge1$. Equality forces trace one almost surely and $Q=0$, hence the word spectrum. The [fixed-spectrum proof](../geometry/README.md) then forces antipodal atoms and mutually anticommuting distinct axes. There are at most five axes by the Clifford relation in dimension four. Equality in the mass sum of squares requires all ten atoms with equal weights. The two irreducible orientations of five generators give the same signed set after a sign change and a unitary. Conversely the ten words give exactly $(S,T)=(1/80,9/80)$, as checked by the [pair tables](../range/check.py). Finally $17/640-(9/80)/8=1/80$.

## Stability, neighboring optima and limits

The [two-sided transfer](../interval/README.md) has now met its hypothesis with $m=2^{-35}$. Outside the contact neighborhood the perturbation costs at most $1024|\epsilon|$. Inside, the verified radius is $10^{-6}$. Consequently the words are uniquely optimal throughout
$$
 [1/8-2^{-45},1/8+2^{-45}]\ \subseteq\ I_W\ \subseteq\ [1/36,1/6].
$$
For finite S and T the strengthened bound is
$$
 S+T/8-17/640\ge 2^{-45}|T-9/80|
 +\frac{10^{-6}}{256}\left(\int_{t>0} t^2N^2Q\,d\mu\right)^2.
$$
The half-width is conservative. At each endpoint the spectrum is forced by the unchanged spectral feature. The word orbit proof still applies.

The ten words minimize S under the inequality budget **exactly at** $B=9/80$. They are infeasible below and a small cube admixture improves S above. [The unrestricted frontier](../range/README.md) remains $9/80-5B/4$ on $[1/15,3/40]$ with no feasible lower budget. Its projection-phase implication now gives global optimality of P from the positive root of $44144k^2+10072k-3841$ (about 0.202186435) through $5/4$. The 30 signed Pauli projections win from $5/4$ onward.

[Report 05](results/Neighbors.md) determines the exact interval $[1/36,1/6]$ and all inequality budgets on the joint **52-atom** set of the words, their rank-two projections and the sign cube. [Report 06](results/Six.md) solves the multiplier switch on all **60 signed two-radius Pauli atoms** and computes the least excess $1377/54080$ for independent pointwise resampling under the exact two-pair F18 law. The same random transport applied to an entire frame preserves both costs.

The global endpoints of $I_W$ and the remaining unrestricted budget frontier are open. The atlas separates these gaps from the proved segments and realized curves. No change is made to the [December 21 exact-attainment result or the general support problem](../../beal/Memory.md).
