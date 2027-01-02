# Non-Abelian Fusion and Global Descent

[All-length braid argument](BRAIDS.md) · [Shared charges and joint preparation](DESCENT.md) · [Signed reference](REFERENCE.md) · [Claim ledger](SOURCES.md) · [Exact checks](replay.log) · [Offline explorer](atlas.html) · [Vector plate](plate.pdf) · [Reproducible ZIP](fusion.zip)

## Theorem W for Master

**[Any one moving equation may be omitted](BRIDGE.md).** In the formal Euler model of U fix a legal path, active start and leading coefficient one. At nine, any six of the seven moving second-order equations determine the unique series. The missing equation, both origin equations and every moving third-order equation follow. [Complete](Complete.lean) proves this in every arity. The first rise and last fall give distinct pivots. One survives any single omission. This concerns whole equations, distinct from V's five first-order comparisons. [Try the two pivots](roots.html#pivots) or see plate 07 in [the paper](nine.pdf).

**[Sharp converse](IntervalData.lean).** Omit a block of $r$ consecutive moving equations, keeping only the other moving equations. The free data are exactly an arbitrary formal series in the $r-1$ internal ratios. One omission leaves only the constant. Two neighbors leave an arbitrary univariate series, even after fixing the constant. At nine [independent matrices](test_interval.py) verify 9702 exact basis vectors through degree three. [Explore the free ratios](roots.html#block) in the reduced formal system.

**[The bracket is proved](Bracket.lean).** The [Euler](EulerWeyl.lean) and [mixed](Mixed.lean) commutators act on vectors. [Readout](Readout.lean) matches the actual series and keeps the constant defect for arbitrary strings. The normalized bracket holds exactly when all adjacent products agree, equivalently when a seeded normalized solution exists. Without the active start the all-vacuum string passes. [Try the exception](roots.html#bracket). [Bracket.obl](Bracket.obl) computes the six comparisons on the active-end slice. All five-test subsets suffice and all four-test subsets fail. Retaining only the jumps loses information under future toggles.

**[The actual comb line](CombLine.lean)** now uses these convergent series on the Fibonacci fiber. At nine the 21 coordinates converge for maximum coarse ratio below $1/73$. Lean checks rotation, local positivity and [injective derivative](Tangent.lean) at zero for nonzero normalization. The analytic identification with the unscaled equations, connection gauge, continuation, harmonic metric and compact geometry remain paper interfaces. [Proof boundary](REFEREE.md) · [Sources and checks](SOURCES.md).

## Recovering the fusion paths for Master

**[Theorem V](FORCE.md)** recovers the entire allowed alphabet from the two null equations, given a nonzero leading monomial with regular ratio series and the active output degree. Complex exponents are allowed. [Indices](Indices.lean) checks the local elimination. Even discarding the constant failures on arbitrary binary strings cannot save adjacent vacua. [Obstruction](Obstruction.lean) extracts the exact first-order test from the coefficient operators. Any five of six neighboring comparisons suffice at nine. Any four miss a counterexample. Every illegal string pays a sharp maximum first-order residual of $2/25$. This concerns the specified equations, without a physical leakage interpretation.

## Five comparisons and one comb for Master

**[Theorem U](FORCE.md)** derives the pair powers $1/5,2/5$ and the level-two differential law from five local leading-term comparisons. It assumes a homogeneous pairwise monic second-order scalar law, the Fibonacci alternatives and deletion of vacuum. Every proper subset of the comparisons misses a rational counterexample. At fixed real ratio $r>1$ the least possible maximum normalized error is
$$
 \frac{|r(r-1)(r-2)|}{3r^3+4r^2+14r-3}.
$$
Over complex coefficients a single affine equation describes the closed residual image. This gives a sharp test for five unequal tolerances and a quantitative inverse bound given relative separation. This is a comparison bound. It does not measure gate leakage. [Try the omissions](roots.html#force) or see the sixth plate in [the paper](nine.pdf). The [native program](Indicial.obl) operates on the five exact verdicts. The [rational witnesses](law.py) supply them externally.

**[Closure](Closure.lean) and [Radial](Radial.lean)** prove unique simultaneous repair at every order given the triangular bracket, and vanishing of the missing shifted solutions. [Weyl](Weyl.lean) checks the two expanded normal-symbol identities for any finite number of spectators. W gives a direct action proof on the coefficient arrays. A reverse pivot recovers the level-three relation. [Direct continuation](EXCHANGE.md) obtains the braid matrices of the conjugate Fibonacci block in a single gauge, including changes of output, proves nonvanishing and computes the raw boundary jets through eleven marks. The earlier Yang–Lee construction remains an independent route.

**[One comb](HARMONIC.md)** determines the full input braid representation from joint prefix inertia and the first half-turn. On the compact cover one harmonic rotation of order 22 then suffices at rank 21. The resulting polarization uses general compact Kähler harmonic theory. This gives a second route to the individual Hodge input of O. The original global comparison of S and correction of T apply at nine. The 21 comb lines have 38 admissible flips. Exactly 18 independent parity comparisons repair the partial sign record before imposing distant commutation.

The all-length index in N under the represented common inclusion remains **six**. The new work removes two specialized existence inputs from a paper route to that calculation. The pointwise analytic identification, continuation, compact geometry, harmonic metrics and parts of N still require mathematical arguments outside Lean. See [the exact proof boundary](REFEREE.md). No native braid gate or physical realization follows.

## Global period construction for Master

**[Theorem S](YANG-AUDIT.md)** constructs the line from the primary column of the Virasoro model $M(2,5)$. With the output fixed, the pure continuation, root extension and exact jet counts use analytic conformal blocks independently of Hodge existence. The moving-sphere comparison identifies the result with the polarized highest line using O's external geometric input. At every smooth nine-point configuration the cumulative derivative ranks are **1, 7, 17, 21**. The formal proof of the symbol bound starts at the two linear and two quadratic families of principal equations in [Ward](Ward.lean).

**[Theorem T](SEWING.md)** restores the Hodge subspaces everywhere. On a fixed sector with k entirely vacuum components, read its part of grade-through-j from primary jets through order j+k. The uncorrected rule works at every order exactly when every component bears an original mark. There are seven nine-point jet profiles. Some require fifth derivatives for a third-grade direction. [Explore the sectors](roots.html#primary) or see the vector plate in [the print edition](nine.pdf). The same note gives the explicit connection gauge, a coefficient algorithm and the first connected term correcting R. The [native fixture](Primary.obl) runs the support test only.

**[Scalar evaluation](PIVOT.md)** computes the regular coefficients directly from the level-two null equation, with a proven error bound. At the smooth point with all six roots equal to one tenth, the evaluator encloses each of the 21 ratios in the leading-coefficient-one basis to width below $10^{-13}$ using rational arithmetic. [Pivot](Pivot.lean) covers nonresonance, the peak test, triangular uniqueness and majorant inequalities. Run [pivot.py](pivot.py) for an independent comparison with Gram contraction and 62,328 differential-equation checks.

**[Nested charts](COVER-TREES.md)** now cover every point of the compact ratio closure in Lean. They include independent linear gauge coordinates for all active edges, simultaneous fifth-root unit comparisons and a finite subcover by graph neighborhoods up to local arrows. See [the insertion formulas](BLOWUP.md). The split homeomorphisms still need to be assembled as an analytic groupoid and identified with the moduli stack. The Virasoro construction, harmonic comparison, bundle realization and N's global geometric implications still include paper steps. No end-to-end Lean certificate is claimed. The conclusion of N under common inclusion remains six.

## Earlier compactification and period-line update

**[Theorem R](PERIOD.md).** The highest line of the oriented Fibonacci variation determines its full flag. On a dense open one can test just the ranks and signs of its successive derivative spans. [Cyclic](Cyclic.lean) checks generation from the rank-two derivatives at the comb. The paper proof also shows that the first n minus two adjacent crossing squares already have full complex projective Zariski closure. Any fixed polynomial equation on a proposed period germ therefore obstructs global continuation. This gives no analytic density or exact synthesis claim.

**[Global root presentation](SCREENS.md).** Lean constructs the compact ratio closure, a covering system of divisor equations, the complete unit cocycle at their simultaneous zeros and the root groupoid with a local homeomorphism through every arrow. [Triple](Triple.lean) gives the actual three-pair coordinates, equations and automorphism parameters on the open locus of N. The newer induction above handles deeper nesting. Marking gerbes and global geometric continuation still require formalization.

**[Polarization](POLAR.md).** The actual conjugate comb operators force the invariant form up to scale. [Germ](Germ.lean) gives a varying, equivariant polarized horizontal flag near the comb. [Defect](Defect.lean) shows that the third crossing squared breaks its projective quadric arbitrarily close to the nine-point origin. This local flag cannot serve as the global Hodge input to O. [MetricExtension](METRIC.md) supplies a sharper scalar bound and the one-variable extension from concrete local jet and comparison data. Constructing the correct equivariant highest line or the geometric polarized subquotient is still open in Lean.

**[Replay the quadratic obstruction](roots.html#obstruction).** The 21-channel orbit spans all 231 quadratic products at each of three independent reductions. Omitting the final loop leaves only 91 on this starting orbit. The [native record](Jet.obl) tests the normalized change under the middle-coordinate variation. The diagram conclusion of N remains six under actual common inclusion, at paper status. See the [formal boundary](REFEREE.md#remaining-interfaces).

## Nine constituents · all-length update

**[Theorem N](NINE.md) gives 6 and excludes 11** at fixed vacuum for arbitrary signed nine-strand lifts of the prescribed cell incidences **under actual common inclusion**. No requirement of endpoint pair transport. Without inclusion there is no such refinement index. Together with [K](RECTANGLE.md) this gives $L F_L/F_{L-1}$ for all $L≥2$ for the original two-τ upper, single-τ lower grid with that inclusion. The nine-point geometric argument is specific to the missing three-column case.

[Typeset proof and plate](nine.pdf) · [Geometric argument O](THICKENING.md) · [Original-length bound and checks](NINE-CHECKS.md) · [Interactive nine-strand verifier](nine.html) · [Native fixture](Nine.obl) · [Reproducible package](fusion.zip)

The proof uses a negative disk bundle for the conjugate Hodge variation. At nine the ranks are 1,6,10,4. A curvature maximum principle bounds the last Higgs map. Adding four disk directions to the six base directions permits an equivariant contraction. The common-cell twists with the row twist and separately with the three column twists have simultaneous fixed points. On the three-pair fixed locus the restricted period map exhausts the negative index of the all-active sector. N §2 identifies the entire row hyperplane preimage on this locus. Thus the index proof is independent of the separate cable identification in N §4 and of the six-strand gate theorem.

**[Audit and Theorem P](AUDIT.md).** The revised O reconstructs the grading from individual variations and ribbon data. O §6 independently checks curvature by local jets, controls escape in the disk and normalizes the equivariant radial inverse. N §4 tracks all three normal windings. Finite subgroups of the pure projective image for six through nine labels are classified by stable trees and full-support subspaces of their rotations. Under inclusion the row and column specializations exist separately. They never share a point. [Boundary.obl](Boundary.obl) and the [receipt](Boundary.receipt.json) implement all 16 choices on the comparison record.

**[Independent agent review and formal proof boundary](REFEREE.md).** Three agents attacked the pre-audit arguments. The revision clarifies the reduced fixed-node stack, gives an independent proof of local faithfulness, checks the open stratum covering and tracks full normal character vectors. The full supporting rotation group is exactly the pointwise stabilizer of the fixed locus, even when the original subgroup is cyclic. No reviewer found a counterexample under the stated hypotheses.

**Certification update for Master.** Keep six under the same inclusion hypothesis as a research theorem. The overall proof remains conditional in Lean. O §1 now isolates two routes to the compact polarizable variation. [Local geometry](LOCAL.md) supplies the graph argument on a root chart and a proof of small-time smooth dependence. [Chern](Chern.lean) checks a second curvature derivation by differentiating the metric. [Flow](Flow.lean) and [Transport](Transport.lean) construct the continuous time-one deformation from local field data and properness. [Realization](Realization.lean), [Assembly](Assembly.lean) and [NineLink](NineLink.lean) carry the fixed-point argument through finite realization and the missing coefficient to the commutant calculation under the stated chart, row and support hypotheses. See [the remaining interfaces](REFEREE.md#remaining-interfaces) before citing any part as machine-checked.

**[Theorem Q](GLOBAL.md) and the new root pass.** Under the individual compact variation and geometric identifications of O §1, the first Higgs differential is an isomorphism for every n at least four. The determinant proof uses integral fifth powers on the moving four-point spheres. Each fixed edge contributes exactly one from its conormal or from the first lower piece. [Skeleton](Skeleton.lean) reaches all named trivalent points from one comb. [Horizon](Horizon.lean) rules out any remaining zero using two free complex coordinates on a minimal stratum. Q extends the differential calculation. O and P retain their six-through-nine scope. Grade four appears at ten.

**[Hodge reduction](VARIATION.md).** The alternative route now starts from a flat comparison on a dense open. The final extension under compactness and shrinking circle oscillation is checked by [Removable](Removable.lean) via the zeroth Laurent coefficient. MetricExtension now checks estimates from jet data. The actual open polarized variation and those geometric jets remain paper inputs. [Fibonacci bundle construction](FIBERS.md) and [root charts](CHARTS.md) describe the constructed local bundles and their precise limits. The full N/O/P/Q certification still needs the global geometric realization of these inputs.

**[Interactive root explorer](roots.html).** Construction v1, proof of Theorem 6.2, uses an outer cluster with an uncovered leaf. The outer cluster 1234 may have both children 12 and 34 active. [Cluster](Cluster.lean) constructs a detecting pair in distinct children and subtracts the parent's linking coordinate. The reference [Cluster.obl](Cluster.obl) detects the exact collision of 011 with 100 on the binary slice and verifies the repair in the historical interpreter. Five-valued rotation controls are checked separately.

**Review priority.** Verify the dense-open identification in Construction Theorem 3.3, the passage to the polarized subquotient, the Schwarz estimates and the geometric instantiation of the sphere transitions. These are research proofs pending external review. No energy, device, gate supply or hardware claim follows. The executable checks use the historical Rust interpreter with the pinned stand-in.

For the native mask test the prime-5 nonzero bit loses 111 among singleton masks. A single nonlinear product reading repairs the exact answer, and every one-bit linear supplement fails. The stable controller under the specified toggles has eight classes. See [the new receipt](Nine.receipt.json). These are questions about the controller record.

## Earlier results for Master and the joint frontier

[Two fields](FIELDS.md) · [Two diagonals](RECTANGLE.md) · [Free outputs](FREE.md) · [Perfect modular counterexample](PERFECT.md) · [Costs and source ledger](ROUTING.md) · [Interactive paths, turns and rectangles](paths.html) · [Plate](paths.pdf)

**The same cancellation bank, now tested against unrestricted exchange.** [M](FIELDS.md) uses the ten actual cases of the rank-eight concordance construction. Assign its two five-case fields to the resolved pair slots of two six-τ vacuum registers. All 120 charged turns co-transport the moving reads and cases. Only 20 act on the fixed table. **Exactly six** of those are exact braid operations for this encoding, even allowing arbitrary signed twelve-strand words, cross-register exchange and intermediate leakage. Their masks are 7,27,32,39,97,122. The entire exact label permutation group has order 72. The proof uses nonvanishing cup contractions and the two triangles recovered from the allowed support. It is independent of Ng. The obstruction extends to any number of these registers and includes an algebraic error floor at finite length.

The six braid-generated comparison signs leave only the two 111 cases colliding in the ten-case bank. Grade 1 repairs the classical record. Two independent coherent sign directions remain outside braid reach. The sign table itself is commuting. Retain the separate signed reference and its orientation contract. See [Fields.obl](Fields.obl) and [receipt](Fields.receipt.json).

**Which output is retained changes the theorem.** These are complete indices for full local endomorphisms. The exact cell inclusion is required. Whole-cell braids supply it.

| Fibonacci output | Exact result |
|---|---|
| All charges | [I](FREE.md) gives 1 on every finite family of partitions and arbitrary braid lifts with inclusion. A split-injection argument identifies the precise invertible flows in a symmetric reduction. |
| Total τ | [J–K](RECTANGLE.md) give 2 precisely when opposite diagonals of a rectangle are both attainable as **entire** active patterns. Otherwise 1. Applies to any two partitions, including constituent lifts with actual inclusion. |
| Total vacuum, original $2×L$ grid | The formula below holds for cables. [K](RECTANGLE.md) also gives it for constituent lifts under inclusion at $L=2$ and $L≥4$. [N](NINE.md) settles the remaining case at nine under inclusion alone. |

One untouched τ at global vacuum restores exact descent on the original grid. Two are necessary and sufficient as a uniform guarantee over Fibonacci grids. This is a representation statement. A common attainable state or history remains a separate requirement.

**The proposed absence-of-invertibles rescue of the forest conjecture fails** for ambient modular categories. [G–H](PERFECT.md) construct one fixed perfect unitary modular category and a simple of dimension 27. On $2k+1$ cells in a path, pure signed words of length at most l attain maximum index $729^{\min(k,\lfloor l/4\rfloor)}$. Identity gives 1. No generation assumption on the simple. [L](ROUTING.md) realizes a Boolean lattice of common algebras on one path and counts the exact supplemental record needed for continuation. The original $SU(2)_4$ countermodel and Ising completeness retain their stated scope.

These are paper proofs with independent component tests. They require a specified category and the declared operations. No physical supply, measured probabilities from comparison alone or universal energy or speed claim. For the ordinary continuation quotient and higher signed execution see the respective sibling lanes.

## Earlier six-strand and joint preparation results

**Use index 6 for three columns in the fixed-total-vacuum, label-consistent cable model**, citing v6 plus [Kachon Ng's Hexagon preprint, v1](https://hexagonmath.org/2612.12609v1), Theorem 1.1. A zero would give the exact forbidden entangler. This settles the v6 alternative using an external geometric theorem. It completes the same formula $L F_L/F_{L-1}$ for every $L≥2$ in that model. Keep the unrestricted **six active labels** separate from braiding **nine constituents**. A four-letter constituent example already breaks the required inclusion at two columns.

* **Leakage.** For any signed six-strand word, the single product input h with outer pair charges τ,τ detects whether the whole code leaks, using Ng's lifted divisor. For k letters at positions 2,3,4, nonzero probe leakage squared is at least $5^d/\sinh^2(k\operatorname{arsinh}\sqrt φ)$, with d the integral amplitude valuation. The bound itself is algebraic. The column reflection leaks exactly $4p(1-p)$ in squared worst-case norm, with $p=|v^*Be|^2$. Fixed precision and exact zero remain distinct.
* **Joint descent.** In the active Fibonacci three-column sector the weakest channel condition for three charge effects is one common effect T bounded below by 0 and $S-2I$, above by each $S-2X_i$, where $S=\sum X_i$. The example using two actual F-related projectors passes every pair, every scalar input test and even unrestricted eight-slot compatibility. Its exact five-slot visibility limit is the smaller positive root of $(c-1)r^2+(1+3c)r-2=0$, $c=1/φ$, approximately **0.782742**. The minimal pure dilation environment at this limit has dimension two, or six if the output must be diagonal. These are different output contracts.
* **Memory.** Matched braids populate all five slots. Five classical labels suffice for column permutations. For arbitrary inputs the sharp column and row tests together generate a full five-dimensional matrix block. The native two-bit record collides on 110 and 111. One extra comparison restores all allowed label futures. No native Fibonacci gate or supplied coherent reader follows.
* **Transport.** The scalar grading and exact single-qubit braid obstructions exclude a literal Q8 replacement. A separate signed factor works with its own coherence. Center, private commutation, tuple support, multiplicity, preparation and retained history are separate tests. The Petersen and $SU(2)_4$ controls remain in force. The sharp tree construction assumes all local charge isometries. It gives no physical compiler.

## Replay

Open roots.html, nine.html, paths.html and atlas.html offline. For a minimal checkout fetch the branch using Git over HTTPS.

```sh
git clone --depth 1 --no-checkout --filter=blob:none --single-branch \
  --branch research/nonabelian-fusion-d92abba-6b38 \
  https://github.com/WILLxORxBILLY/obelisk-everything.git fusion
cd fusion
git sparse-checkout set --no-cone '/new/nonabelian-fusion/' \
  '/1-obl-language/*/fundamental-9d56c052/rust/' \
  '/1-obl-language/*/fundamental-9d56c052/certs/dictionary.receipt.json' \
  '/obl-20261223/obl/obelisk-core-stand-in/' '/provenance/git-identity-preflight.sh' '/AGENTS.md'
git checkout
cd new/nonabelian-fusion
python3 bundle.py /path/to/fusion.zip
```

The ZIP includes the selected unchanged interpreter sources and stand-in. From its unpacked root run `sha256sum -c SHA256SUMS` then `cd new/nonabelian-fusion`. Historical document links resolve in the repository. Run the same checks from either layout.

```sh
sh replay.sh > /path/to/fresh.log
cmp /path/to/fresh.log replay.log
```

Use a real writable path. Tested with Linux x86-64, Python 3.12.14, SymPy 1.14.0, NumPy 2.3.5, Matplotlib 3.10.8, Playwright 1.62.0 with Chromium at /usr/bin/chromium, Rust/Cargo 1.101.0 (locked crates), Lean 4.36.0. Byte comparison of graphics depends on the rendering stack. The script prints its scratch directory on stderr. No private v6 checkout is needed for the new checks. Run `python3 replay.py` for standard-library arithmetic alone. Use Python without -O. The 78 Lean files include 649 printed axiom checks, with no sorry or custom axioms. See [the proof map](REFEREE.md) for the assumptions of each component. First run fetches pinned Mathlib v4.36.0 and its required compiled imports. Set `MATHLIB_DIR` to an existing checkout and `MATHLIB_OFFLINE=1` for a populated local cache.

To verify the typeset proof, the full replay uses Pandoc 3.1.11.1, pdfTeX 1.40.26 (TeX Live 2025/dev/Debian) and TikZ. To run only the nine-strand matrices use `python3 -B nine.py` with the Python standard library. The interactive verifier accepts up to 96 signed elementary generators, with the cell and row frames standard. Its limit is independent of the proof.

## Branch scope

This directory is isolated research. The first two pushed increments were 5527d2c and 20cded8. The perfect path and all-grid results were pushed as 4353f08 and 87be640. No merge, changes to historical sources or assertion of sibling ingestion.

The first nine-strand paper increment is [a179260](https://github.com/WILLxORxBILLY/obelisk-everything/commit/a1792604f02d6ee5423b712b854c6e63b25369c9).
