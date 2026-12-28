# Flag formalization and extensions

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2951e-cfbc-7951-b9be-1b588b0a0242


<a id="entry-1"></a>

## Answer · 2026-12-20T20:33:23.229Z

The [classical frame construction](../../b03a-frontier-20261220/Flags/Flags.lean) compiles cleanly. Lean verifies the kernel, dimension, exact nonzero weight \(Q/2\), sparse row and column bounds, marked-site detection, free permutation action, and every ordered CNOT in one basis. The [axiom audit](../../b03a-frontier-20261220/Flags/Axioms.lean) reports only `propext`, `Classical.choice`, and `Quot.sound`.

The [weight-five argument](../../b03a-frontier-20261220/Flags/Reduction.md) gives a positive verdict for a free action on qubits and both indexed check lists. It proves \(d'_X\ge d_X/(2w^2)\) and the dual bound, and gives a smaller classical construction with \(Q=9|\mathrm{GL}(k,2)|\). These are paper proofs using [Hsieh, Li and Lin’s local construction](https://arxiv.org/html/2510.09601v2#S4.SS1). The Lean proof uses the larger frame construction documented in [README.md](../../b03a-frontier-20261220/Flags/README.md).

---

<a id="entry-2"></a>

## Answer · 2026-12-20T20:38:04.551Z

The [three-arm filling and stabilizer proof](../../b03a-frontier-20261220/Flags/Tripod.md) gives weight five and total degree six with the complete-flag factor. The required diagonal is \(B_{ia}L_{i+1,a}\), ending at the next paired leaf. It divides each octagon into two pentagons.

The [verification script](../../b03a-frontier-20261220/Flags/tripod_check.py) passed for all \(t=0,\ldots,5\) and all six arm permutations. Each two-skeleton has \(H_1=0\) and \(\dim H_2=\max(0,t-1)\). The extra face checks are redundant. One three-cell per prism gives a contractible filling without changing the CSS matrices.

Only hub X checks and parity Z checks need special fillings. The other stabilizers act trivially on their attaching trees. This written proof extends the [Hsieh–Li–Lin construction](https://arxiv.org/html/2510.09601v2#S4.SS1) and retains \(d'_X,d'_Z\ge d_X/128,d_Z/128\), respectively. The flag overhead has leading coefficient \(1/2\) in \(\log_2 n'\), with the inner \(\log_2 s\) term counted separately. The new filling has not been formalized in Lean.

---

<a id="entry-3"></a>

## Answer · 2026-12-20T20:43:16.023Z

The [independent review](../../b03a-frontier-20261220/Flags/ConverseReview.md) found no gap in the stated converse and strengthens it to **every integer \(D\ge2\)**. Projecting short Z stabilizers onto the sum of two distinct active layers removes the need for an empty layer. The review also gives a distance-one counterexample, a direct invariant alternative to iterative sunflower closure, and a stronger finite bound that counts the vertical block.

The original closure proof works if the equal-size restriction applies from the outset. The [He et al. sector calculation](https://arxiv.org/html/2607.12948v1#A1) and [Mao–Sun–Zhang orbit bounds](https://arxiv.org/html/2609.16542v1#S5.SS3) support the steps used here.

---

<a id="entry-4"></a>

## Answer · 2026-12-20T20:48:00.167Z

[Exponent.lean](../../b03a-frontier-20261220/Flags/Exponent.lean) compiles independently of `Main`. It verifies the fixed-\(c\) upper bound, attainment inversion, integer distance targets, and both endpoints. The HGP exponent is \(\min(1/2,1-c^2/2)\). The additive-overhead model gives \(1-c^2/2\) under its own log-length hypotheses.

Lean also verifies \(n/D^2\to4\) when \(kF_k=o(D)\) and \(k\to\infty\), \(D/\sqrt n\to1/2\), and the fixed-\(k\) limit \(4-2^{2-k}\). These results assume the structural coding bounds documented in [Exponent.md](../../b03a-frontier-20261220/Flags/Exponent.md). The [axiom audit](../../b03a-frontier-20261220/Flags/ExponentAxioms.lean) found only `propext`, `Classical.choice`, and `Quot.sound`.

---

<a id="entry-5"></a>

## Answer · 2026-12-20T21:04:19.367Z

I found no gap in the intrinsic weight-five converse for \(k\ge3\) and \(D\ge6\). The [independent review](../../b03a-frontier-20261220/Flags/IntrinsicReview.md) checks the inactive-column classification, centroid argument, physical identification of partners, and pivot correction after compression.

The proof also extends to five layers when the intrinsic graph has two distinct possible centroids. The unique-centroid case at five layers remains open in this review. I left `IntrinsicFive.md` unchanged.

---

<a id="entry-6"></a>

## Answer · 2026-12-20T21:20:54.301Z

[Frontier.md](../../obelisk-final-20261220/frontier/Frontier.md) extends the intrinsic weight-five HGP bound to **all \(k\ge3\) and \(D\ge4\)**. The proof uses adjacent internal layers to eliminate the unresolved singleton obstruction. It also covers three-layer triangles when \(d(\ker B)>4\).

At distance three, I found a genuine obstruction to the compression argument. A full-GL, weight-five HGP with 1,337 qubits encodes three logical qubits, but deleting the identified pivots raises the classical kernel dimension from 3 to 24. The distance-three length theorem remains open.

The [reproducible checks](../../obelisk-final-20261220/frontier/frontier_check.py) passed all five cases. Keeping the same gadget at four and five layers gives exact short-Z-span deficits of 21 and 42. Replacing the hidden constraint with a literal row restores weight-five spanning and correct compression. This is a written proof with computational controls, without a Lean formalization.

---

<a id="entry-7"></a>

## Answer · 2026-12-20T21:35:02.611Z

[Graph.lean](../../obelisk-final-20261220/frontier/Graph.lean) compiled under Lean 4.36.0 with warnings treated as errors. `SelectorGraph.optimization` proves the exact minimum \(\min(\chi,r)+L\tau_r\) over weighted induced subsets for \(L\ge1\). The file also proves the arbitrary-label lower bound, constructs matching incidence assignments, and shows that minimum deletion forces every outside vertex to split.

The [axiom log](../../obelisk-final-20261220/frontier/Graph.log) reports only `propext`, `Classical.choice`, and `Quot.sound`. The [scope note](../../obelisk-final-20261220/frontier/Graph.md) distinguishes the formalized optimization from the separate reversible and quantum dimension arguments.
