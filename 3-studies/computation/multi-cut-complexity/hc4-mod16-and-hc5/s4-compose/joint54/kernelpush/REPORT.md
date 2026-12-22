# The common coefficient kernel on S₄

[Interactive map](Map.html) · [Verification](verification.log) · [Rank-five certificates](proof.json) · [Rank-six selectors](dichotomy.json) · [Lean](Probe.lean)

**Result.** Under the inherited reductions, all ten five-spaces left by the [previous calculation](../rawkernel/REPORT.md) fail, taking that sample to 216 of 216. The new tests also exclude 30,784 of the 201,376 coordinate five-spaces, and nine additional six-spaces that passed the earlier four-dimensional rank-28 test. Each space exclusion covers every ordered basis for the corresponding raw rank. These are three separate sets. **No pattern ID is globally eliminated.** Unrestricted multiplicative complexity at least 32 is still open.

I use the [five](../../joint83/five/RESULT.md) and [six](../../joint83/six/RESULT.md) conditional expansions, [normalized prefixes](../../joint48/ledger48.json) and [corrected rank-six selector construction](../recursive/correction2709/REPORT.md). These are premises for the application. Nothing in the new dimensions assumes disjoint cones, bounded fan-out or lack of cancellation. All moment calculations are in the binary field.

## Five raw directions, no guessed gate basis

On a five-space let S send an affine raw input x (33 coefficients, constant included) to the 32 conditional first readings on the raw cells. Write Q(x,y) for the cell column for the product. Put

    K₄ = {x | Sx is constant on the cells}
    P(v) = (⟨m,v⟩ for all 26 cubic-or-lower monomials m)
    D = ker((PS)ᵀ),    d = dim D.

K₄ is computed by testing S against the 31 monomials through degree four, since their orthogonal complement consists of constants. This needs moments through order five. P has six-dimensional kernel, all affine cell functions. Both assertions follow by dimensions and parity of every monomial of degree below five.

**The rank ceiling.** For every y, the matrix whose columns are PS and P Q(x,y) for x running through K₄ has rank at most 22.

To prove it, use the same 28-column bank Y=(p,a,b,1)V and lift X for the 33 affine inputs, S=YX. The constant input lifts to the constant coefficient of the p block. Y contains every raw affine function because the triangular inverse uses only the operand span and the earlier pair products already in V+span(a,b). In particular ker P lies in im Y. Let s=32−rank Y. Then

    dim ker Y = s−4,     dim P(im Y) = 26−s.

Fix y. For x in K₄ subtract from Xx the lift e of its constant cell column using just the last block's constant coefficient. Then Xx−e belongs to ker Y. In the second-moment expression at fixed y the term from e is a constant times L_y, already in V. Hence Q(x,y) modulo im Y is a linear function of Xx−e. Its contribution beyond P(im Y) has dimension at most s−4, proving 26−s+s−4=22. This also explains why a zero kernel on the first input map alone would give an incomplete test.

[Probe.budget and cutoff](Probe.lean) give the finite-dimensional bound and [Ranks.lean](Ranks.lean) checks the supplied independent-column products and kernel pairings. One contraction is sufficient to refute a space if it reaches rank 23. The search does not claim a universal maximizing y.

**Two coupled copies.** On D, the map A_y sends f to the functional x ↦ ⟨f,Q(x,y)⟩ on K₄. The subspace F of D corresponding to the whole bank annihilator has dimension s. Every A_y sends F into the SAME subspace, the image of the dual of x ↦ Xx−e restricted to K₄. This subspace has dimension at most s−4, independently of y. Consequently any t by t matrix of these maps has rank at most t(d−4), by applying it on F to the power t first and allowing full rank on a complement. The coefficient map is shared across the copies. The block test requires no extra gates or actual copies of a circuit.

For the coordinate span {0,1,6,8,15}, d=14. The four directions in [blocks.json](blocks.json) give block rank at least 22 against ceiling 20, excluding its orbit of 384 spaces. The search found no scalar rejection in that orbit. No claim of scalar impossibility is needed. [Block.lean](Block.lean) checks a right inverse for 22 rows, the required nullspace witnesses, and dimensions on the cubic side.

### Corrected coverage

| Calculation | Excluded | Still open in the set |
|---|---:|---:|
| Five-space sample, PS alone | 187 | 29 |
| Same sample after one contraction | 216 | 0 |
| Coordinate five-spaces after one contraction | 30,400 | 170,976 |
| Coordinate five-spaces after two coupled copies | 30,784 | 170,592 |

The coordinate directions are the 32 edges of the four-cube. Translation and permutation of its four axes act by 384 permutations preserving the sixteen incident stars. Enumeration gave 604 distinct orbits. There were 93 scalar exclusions and one extra block exclusion at representative level. The 216 input spaces were supplied by the earlier seed-870 sample. [Independent orbit check](auditcoord.log) · [Direct certificate check](audit.log)

An earlier coordinate run incorrectly used parity of the binary expansion of a count. That result is withdrawn. The corrected [coordinate code](coordinate.py) uses count modulo two. The checker [auditcoord.py](auditcoord.py) recomputes every representative's relevant first and second moments by direct evaluation on 8,481 parity points and verifies the disjoint orbit coverage. The separate sample and rank-six calculations used that direct cubature. The corrected certificate files replace the invalid coordinate outputs.

## Six raw directions, one mass for all words

Let f range over cubic-or-lower cell functions with E[f]=E[fz]=0. Write Q_f=E[fzzᵀ]. Define the support of a set of functions as the union of their nonzero cells. For every compatible rank-six embedding, at least one of the following is necessary.

1. The support of the words with rank Q_f ≤26 contains at least 18 cells.
2. There is a four-dimensional subspace whose fifteen nonzero words each have weight at least 28 and rank Q_f ≤28.

This condition is intrinsic. Invertible relabeling preserves supports, weights and linear combinations. Raw changes act by congruence on the moment forms.

**Proof using the finite selector calculation.** Retain all seven mass columns. For each of the 30 table representatives use the inherited independent eleven tests U in W perpendicular, with W generated by VV, aᵢV and aᵢaⱼV. The corrections from the three independent affine indicators can be compressed *before choosing* any raw embedding. For the true conditional mass p use the single map

    M(p) : U → 𝔽₂⁷,    f ↦ (⟨f,pv⟩) for v in the operand basis V.

Its affine base is p=abc. Unknown constants in the indicators add products ab, ac, bc and lower terms. These disappear upon pairing against f times V. The remaining changes are generated by the 18 columns from aᵢ wⱼ. Even if some choices cannot be attained by gates, allowing them all is safe for exclusions. Eliminate repetitions among the resulting 77-bit maps by linear reduction. This gives 107,784 maps summed across representatives. For every map its kernel has dimension at least four.

The inherited expansion forces a word in this kernel to annihilate the target first readings and to have rank Q_f ≤12+rank B_f. The central 18 by 18 form B_f has three off-diagonal blocks from the pairings of f against aᵢ times quadratic operand products. The same six nonconstant linear slots account for the 12. W kills every raw quadratic, so these words are raw cubics. The prior calculation bounds rank B_f by 16 on the eleven tests. All 4,096 table transports were checked again.

| Common maps | Certificate |
|---:|---|
| 105,966 | One kernel word of middle rank ≤14 already covers 18 cells |
| 1,566 | Two kernel words of middle rank ≤14 jointly cover 18 cells |
| 252 | Four independent words with all fifteen nonzero sums of weight ≥28 and middle rank ≤16 |

All 252 exceptions are in representative 1386. In the separate 18-bit enumeration, 16,128 choices give only middle rank 16 on the nonzero kernel. They compress to the 252 maps. Their three folded banks all have rank 32. This is a counterexample to strengthening that algebraic step to always give a rank-26 word. It is only a bank witness. The existence of a compatible DAG is unproved. [Explicit choices](escape.log) · [Map proof](dichotomy.py) · [Second check](check6.py)

**Target application.** The generator tried 120 mixed coordinate and dense bases, skipping cubic kernels above dimension twelve before enumerating their words. The stored 67 challengers are exactly those retained by the generator that passed the earlier rank-28 quartet screen. Rows 2,7,12,15,20,25,28,36,54 fail both new conditions. Each has cubic kernel dimension nine. The lower-rank words cover just 16 cells. Direct elimination on all 511 nonzero words in each case and checking all independent heavy quartets confirms failure of the second condition. The other 58 pass this relaxation. [Data](challengers.json) · [Nine exclusions](nine.log). The earlier 257 cases were already excluded and are not counted again.

## Obelisk recovery and limitations

On sample 11 take the four dual cubic words selected by the independent-column certificate. Their 16 combinations have identical zero first record but 16 different continuation labels under the four K₄ readings at y=4096. At least four new binary probes are needed to recover this label. The four displayed probes attain it. [Local receipt](local.json) records the words, probe directions and exact compiler result. This is an information price on an explicit finite domain. It does not imply four extra AND gates. The cost-sensitive step here is the upper bound on the image of the shared coefficient kernel.

The abstract rank budget and cutoff, packed matrix checks, dual products, selected vanishing identities and packed bit sums are kernel-checked. [Six.lean](Six.lean) checks the supplied zero pairings, four independent null directions for each distinct low middle matrix used, and the packed counts for supplied submasks. The native expected receipts replay the rank columns, parity lanes and weight-submask inclusions. The selection of arrays, enumeration, transfer from gates, block argument, interpretation of packed lanes and target six-space rejections remain written or executable. There is no end-to-end Lean proof of the unrestricted claim. The arithmetic and selection scripts read inherited data without modifying it.

Run `bash replay.sh` here for prior hashes, native receipts, selectors and verification logs. The full option regenerates the main data and rechecks standalone files in sequence. The lengthy stages were executed individually. No builds were run. The next obstruction should retain the joint action of the y-dependent matrices on one coefficient subspace, especially for the 170,592 coordinate spaces still open. The two-copy certificate shows why a scalar search can miss a useful obstruction.
