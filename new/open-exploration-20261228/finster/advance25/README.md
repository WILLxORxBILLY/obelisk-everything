# 25 · What changes when the ten words stop sufficing?

[Interactive atlas](atlas/Selection.html) · [Replay and hashes](Replay.md) · [Parent 24](../frontier24/README.md) · [Proof of the new budget law](birth/README.md) · [Global price proof](global/README.md) · [Native composition](Reuse.md)

## 1. What is forced under the stated hypotheses

**The extra budget selects a majority rule.** Start at the ten equally weighted words W, with $T=9/80$ and $S=1/80$. Allow any admissible matrix population. As the budget increases by $\delta>0$, the minimum action under the mean trace constraint is
$$
 \boxed{J(9/80+\delta)=1/80-\delta/36+
           \tfrac{128725}{781488}\delta^2+o(\delta^2).}
$$
The first-order test ties 32 possible new sites. The next term forces a choice of three out of five axes and one preferred sign on each. The new mass is asymptotic to $10\delta/9$. Of that mass, each of the four sites matching all three signs receives a limiting share $121/1072$. Each of the twelve matching two gets $49/1072$. **Every actual minimizer has its entire support in 26 shrinking neighborhoods** after alignment, ten old and sixteen new. No stray points are possible near the other sixteen sign sites for sufficiently small excess. Twenty-six atoms suffice to reproduce the optimal expansion and fewer cannot. Exact atomicity for a fixed positive excess in the unrestricted problem remains open.

**Insisting on full symmetry costs extra.** [163](symmetry/README.md) proves that the unique invariant optimum is exactly the mixture of W and the uniform 32 corners for a whole right-hand interval. Its leading action penalty is $25625\delta^2/1562976$. The interval has no explicit width yet.

![Selected limiting sites](atlas/169.png)

**The price problem gives a different answer.** At every
$$
 23/200\le\kappa\le 7/50+2/(5\cdot2^{35})
$$
the unique optimizer of $S+\kappa T$ is W up to common unitary, with price $(1+9\kappa)/80$. We removed all 5,671 remaining exceptions at the left endpoint, with a complete directed comparison on 269,745 unordered shape pairs. Thus the first global W multiplier lies in $[7/172,23/200)$. At that first multiplier a second optimizer exists with strictly higher T by [142](../closure23/phase/README.md). The sharp **budget** response at $1/36$ and the first **global price** transition cannot coincide.

**Sharing has a measurable cost.** For the 80 equivalent optimal perturbations, retain one uniform choice across two conditional draws and the right derivative of S in the new mass is $-1/40$. Independently resample that choice per draw and the derivative becomes $+193/21440$. The entire one-draw law is identical. Only the second experiment is the independent product of the uniform mixture. A fixed common choice also gives a valid product and achieves the optimal second-order coefficient. [Exact calculation](Reuse.md).

## 2. What is supplied

Use a freely chosen Borel probability on Hermitian four by four matrices with at most two eigenvalues of either strict sign. C1 fixes integrable mean trace one. C2 fixes the mean matrix to $I/4$. For the four eigenvalue moduli $r_i$ of the product of two independent samples, including multiplicities, $T=E(\sum r_i)^2$ and $S=E\sum r_i^2-T/4$. Budget means $T\le B$. The three different prescribed moment conditions in [159](birth/README.md) give three strictly different second-order costs.

This is the finite-dimensional setting of [Finster, *Causal Variational Principles on Measure Spaces*, §2.1](https://arxiv.org/pdf/0811.2666v7#page=17) with $f=4$, spin dimension two, and each original matrix divided by four. Both original functionals scale by 256. The original positive price parameter $\nu$ of Theorem 2.2 corresponds to $1/\kappa$, and the bound in Theorem 2.3 to $256B$. See [primary-source audit 152](../frontier24/primary/README.md) for the fixed-space qualification and distinctions from other formulations. The functional, complex representation, measures, chosen budget and sampling law are inputs. The five axes and their signs use the [comparison and Clifford dictionary](../structure/planes/README.md). No native rule selects these inputs, a physical observer, a random source or a next event.

The December 21 [independent positive-mixture theorem](../../beal/Proof.md) supplies an exact source law to a **specified** decoder in 161. The [quarter-turn stability theorem](../../beal/predictive/README.md) requires stationary frequency, flow and minimum hold assumptions. The [explicit conditional transfer](../frontier24/beal/README.md) applies when its hypotheses hold. Marginal agreement does not imply the common-law product, as the sign change above demonstrates.

## 3. Minimum repairs and tests

| Report | New result | Proof boundary |
|---|---|---|
| [155](global/README.md) | Global comparison at 23/200, all three stability charges retained | Written reduction and directed cell certificates extending 149 and 153. |
| [156](slope/README.md) and [156a](slope/Localization.md) | Exact slope, all 42 contacts, strict linear displacement cost for arbitrary split perturbations | Two rational cone and matrix readers, compression proof, scalar Lean controls. |
| [157](harmonic/README.md) | All degrees of the Gegenbauer kernel are positive exactly under two operator bounds. Complete tensor nullspace and new marked-moment tests | General analytic proof. Only the verified low-degree price inequalities are invoked at the crossing. |
| [158](selector/README.md) | Exact F18 count support is asymptotic to m even allowing unbounded counts, with bounded mean positive deficit. Eventual exact uniform-seed divisibility | General arithmetic proof plus independent finite controls. The all-m additive term remains open. |
| [159](birth/README.md) | Three exact curvatures, including C2 with variable and fixed trace | Arbitrary measures reduced to one positive-part inequality, 1,573,488 integer signs, matching rational paths. |
| [160](birth/Support.md) | No invisible outliers under C1, sharp support cap to second order, all near-budget secants | Written first-variation and uniform limit argument. |
| [161](quantized/README.md) | For h fresh two-pair F18 readings, a sharp excess cost imposed by the missing residue and the exact depth criterion | Applies to deterministic matrix assignments from these records. Both positive and negative examples have actual rational iid prices. |
| [162](Reuse.md) | Resampling price, minimal reference orbit, two nonlinear gates, exact native memory across all turn subgroups | Written proof and 51 individually reversed native judgments. |
| [163](symmetry/README.md) | Exact symmetric 42-atom optimum on an interval, with a positive second-order symmetry penalty | Written uniform cloud estimate and exact group and price controls. |

## 4. What remains

The decisive missing statement is the global inequality $S+(7/172)T\ge47/2752$ or a cheaper actual population. Both W and D attain this number. The local budget theorem controls a neighborhood of W and cannot rule out distant laws. The upper extension through $3/20$ in the [peer proposal](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md) is also outside the present directed proof. We have no derivation of an obligation to progress. For example, the fully reusable native profile in [162](Composition.obl) admits repeated applications of one involutive turn, returning exactly to the same state with every distinction still available.

[169 · Selection](atlas/169.png) · [170 · Multiplier](atlas/170.png) · [171 · Spectra](atlas/171.png) · [172 · Coverage](atlas/172.png) · [173 · Hinge](atlas/173.png) · [174 · Budget](atlas/174.png) · [175 · F18](atlas/175.png) · [176 · Joint positivity](atlas/176.png) · [177 · Frame transport](atlas/177.png) · [178 · Future states](atlas/178.png) · [179 · Symmetry](atlas/179.png) · [Count support and seeds](selector/Plate.png)
