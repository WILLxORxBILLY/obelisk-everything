# Where the dimension and reuse arguments actually landed

[New theorem and proof](THEOREM.md) · [Verified constructions](formula.log) · [Independent enumeration](verification.log) · [Cycle 10 revision](Suffix.lean)

## The original logical question

The [force switch](../inevitability/Inevitable.lean#L72) supplies one completion for free. Imposing a single extra distinction makes extendibility equivalent to satisfiability of the original instance. That is an equivalence of existence questions. One changed edge gives no evaluation-time bound.

[Recursive.complete and flatten](../minimum-recovery/recursive-otherness/Terms.lean#L147) say equality against primitive probes survives all recursively generated comparisons and that nested terms flatten. [Perp.polar](../minimum-recovery/perp/Perp.lean#L16) reverses inclusion between distinctions and questions. [Calculus.completeness](../minimum-recovery/calculus/Calculus.lean#L103) identifies logical derivability for finite sources with membership in the double perpendicular. Failure gives two actual inputs with identical records and opposite targets. [Asymptotic.escape and closure](../minimum-recovery/asymptotic/Asymptotic.lean#L55) change a pair to a sequence under an exhaustion hypothesis. Every fixed test eventually misses it. This is the quantifier order behind the [uniform statement](../fundamental-9d56c052/lean/StandardComplexity.lean#L1436).

At finite cost the witness changes type. [Recursive.sep, costDual and separation](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L210) allow a parity functional annihilating every available affine reading while detecting a target. Quantification over every next paid product gives completeness for budget failure. The functional may depend on the execution. On the full raw cube two distinct inputs can already be told apart. A signed relation among several inputs can remain invisible. This is why the [six-point witness](Six.lean) works.

The [categorical rewrite work](../rust-lean-review-01a288cc/initial-lean/replay/number-free/lean/CoreInvariants_v2_candidate.lean#L1190) preserves compiled behaviour up to isomorphism and atom count under structural rewrites. Its interchange law concerns component composition. It supplies no right to bill a shared operand once per consumer. The new [inclusion adjunction](THEOREM.md) is a separate argument on spaces of functions. Both distinguish equivalent descriptions from the operations allowed to construct them.

## The reuse problem before Cycle 6

[Cycle 2](../completeness-pnp-cycle2/p1-multicut-reuse/MultiCutReuse.lean#L2139) proves |cuts|·r ≤ κs **given** a bound κ on multiplicity. [FeedbackRankFibre](../completeness-pnp-cycle2/lean/FeedbackRankFibre.lean#L636) flattens unique executions through p feedback coordinates. The parity obstruction changes from p+2<n to p+1<n when the output itself factors through the reused coordinates. [Cycle 5](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L2437) exhibits one crossing broadcast over many cuts.

The December [P VS NP session](codex://threads/01a2847e-4bd6-7a20-bce1-170c1d8df63d) records recursive completeness at line 20889 and the correction at 21347. An invariant quadratic had been treated as affine. Restoring all seven mass columns gave projected ranks 32,32,32. The [withdrawal](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md) preserves the cost recursion. The [companion exchange](../pnp-resume-01a29159/context/exchanges.md#L486) explains the counterexample. The disjoint-cubic [width study](../multi-cut-complexity/multi-output-amortization/REPORT.md) concerns a scalar XOR with a free final decoder. Here all overlapping cubic outputs must be emitted.

## Cycles 6–10

**6.** [One common X](../pnp-cycle6/SharedLiftDimensionAndReuse.lean#L48) makes ker(Xᵀ) isotropic for every test and every XOR of tests. Thus half the rank of any combined test is a lower bound on the same X. On the [reported 80-coordinate case](../pnp-cycle6/REPORT.md) two tests together reach 76 versus 74 separately, improving 37 to 38. Broadcast has lift width at most one. The lift width is itself bounded by ambient dimension. It is a charge on that representation.

**7.** [Shared tag](../pnp-cycle7/GovernorMod8AndCollisionReuse.lean#L1881) turns simultaneous collision repair into graph coloring. Repairing each individual pair merge on 2^k objects takes one bit. A common tag needs k. [Radical detection](../pnp-cycle7/GovernorMod8AndCollisionReuse.lean#L172) gives n+k≤2s under residue and detection hypotheses. [HC₄ on r blocks](../pnp-cycle7/ObeliskBreakthroughs.lean#L126) gives 8r+1 on 12r inputs. [Conjunction elimination and counting](../pnp-cycle7/GovernorMod8AndCollisionReuse.lean#L1761) give n+k−q for a hard q-bit residual under k²+2qk+q+1<2^q, q≤k and q+1≤n. For q=10,k=20,n≥11 this gives n+10 since 811<1024. The theorem supplies an existential residual. It does not establish a uniform NP family. [Directional dispersal](../pnp-cycle7/ObeliskBreakthroughs.lean#L792) gives 3q≤2s+2d conditional on the disperser. [The complexity implication](../pnp-cycle7/StandaloneComplexityBridge.lean#L1255) still requires one NP language escaping all polynomial scalar budgets.

**8.** [A single suffix tag](../pnp-cycle8/Cycle8ExplicitDisperserAndChromaticLift.lean#L424) colors every derivative conflict left by a prefix. A clique has size at most 2^(2(s−p)). [The explicit vector cube](../pnp-cycle8/Cycle8ExplicitDisperserAndChromaticLift.lean#L756) gives 3n≤2s+4. [Tail elimination](../pnp-cycle8/Cycle8ExplicitDisperserAndChromaticLift.lean#L819) finds one nonzero output combination computable after deleting the last m−1 products, with truncation at zero. If all nonzero projections cost at least k≥1, the budget is at least k+m−1. [Coded HC₄](../pnp-cycle8/Cycle8ExplicitDisperserAndChromaticLift.lean#L1031) gives 8d_min+m. These results price shared vector outputs.

**9.** [Execution fibres](../pnp-cycle9/NonlinearIdealFibreQuotient.lean#L272) freeze the prefix. The rank of all outputs modulo affine functions on a single fibre costs at most the remaining r gates. Hence p+rank≤s. The 3/4 zero fraction requires independent operands under the stated hypotheses. Repeating it on arbitrary conditioned fibres is unjustified. [The ceiling estimate](../pnp-cycle9/REPORT.md) concerns cardinality decay and remains linear.

**10.** [Global divisibility](../pnp-cycle10/GlobalWalshTwoAdic.lean#L146) gives 2^(n−s) dividing every Walsh coefficient for a DagBound derivation. At s≥n this test becomes vacuous. Read the [multi-output premise](../pnp-cycle10/GlobalWalshTwoAdic.lean#L215) closely. It assumes any subset with zero direct output coefficients can be removed. With g₁=xy, g₂=g₁z and output g₂, the coefficient on g₁ is zero. Removing it would require a one-product cubic. Even DagBound excludes that since the zero-frequency Walsh sum is 6, indivisible by 4. The original implication is valid under its premise. The premise is too strong for general sharing.

I changed the local proof to require only upward-closed suffixes, then proved [one projection suffices](Suffix.lean#L294). [Lean accepted both](suffix.log). Cycle 8 supplies the right truncation shape. A typed conversion from the concrete XorAndDag projection to Cycle 10's inductive DagBound remains outside these proofs. No original file changed.

## Cycles 11–18

**11.** [Slack robustness, parity and the affine image](../pnp-cycle11/FiniteTargetsCycle11.lean#L89) separate two finite questions. Orbit 9222 has budget 448 before corrections. For HC₄ with injective gate matrix, the active affine image in three bits avoids zero and has size at most four.

**12.** [The execution audit](../pnp-cycle12/REPORT.md) reports zero survivors among 195,708 completions at slack 0,2,4. The nine-singleton HC₄ case loses its active pairs, leaving a divided-square term.

**13.** [Meet in the middle](../pnp-cycle13/audit_orbit9222_slack6to12.py#L96) tests the Walsh congruence and sign. At slack 6 and 8 no candidates pass. At 10 and 12 the [report](../pnp-cycle13/REPORT.md) has 44 and 180 before the rank floor. All violate the original floor. A correction changing that floor is a separate issue. The December statement about all 64 placements retained normalization and enumeration assumptions.

**14.** [Fourth differences and terminal wire](../pnp-cycle14/HC4UniversalClosure.lean#L146) use degree cancellation and acyclicity. The last gate cannot feed an earlier gate. The [divided-square rank calculation](../pnp-cycle14/REPORT.md) excludes rank 30 for the specified forms. Applying that obstruction requires the actual reduction to those forms.

**15.** [Annihilator in span and odd-cover dimension](../pnp-cycle15/HC4D0Closure.lean#L335) recover a bound on simultaneous gate coordinates by linear dependence. This is the operative orthogonality argument in the profile count.

**16.** [Depth-one transpose](../pnp-cycle16/HC4D0Cycle16.lean#L799) constrains where a reusable wire could have come from. The [all-live analysis](../pnp-cycle16/REPORT.md) reduces a count from 18 to 17 using the last non-sink. These are order constraints that raw dimension misses.

**17.** [No three-dimensional affine odd cover](../pnp-cycle17/HC4D0Cycle17.lean#L436) and the wire-support arguments are substantive. The [profile filter](../pnp-cycle17/HC4D0Cycle17.lean#L1399) excludes two cases by name.

**18.** [The final theorem](../pnp-cycle18/HC4D0Cycle18.lean#L1006) checks a list after explicitly excluding (0,[3]) and (0,[1]). Its statement has no circuit argument. The [original log](../pnp-cycle18/HC4D0Cycle18.lean.out) contains errors. The [earlier repaired copy and isolation test](../pnp-resume-01a29159/README.md) already identified this. The report of 14/14 does not prove every target circuit lands in that list and satisfies every exclusion. Nonuniform d=1 and general d=2 are separate. No new HC₄ ≥10 claim follows here.

## Source coverage

I read selected original Codex messages, Antigravity step payloads and the Gemini export alongside Lean declarations, proof bodies and audit code. Antigravity [352b470c](/Users/will/.gemini/antigravity/conversations/352b470c-7294-495a-b589-730bed96e66c.db) steps 429,449,454,455,516,518,568,641,654 trace the transition through Cycle 12. Step 455 is a handoff. [9d56c052](/Users/will/.gemini/antigravity/conversations/9d56c052-1524-4d4a-8978-4f14fe0b8b6e.db) steps 1252,1323,1342 are contemporary summaries, including Cycle 13. The [Gemini export](/Users/will/Downloads/‎Google Gemini-2.md#L132) covers the later profiles and its [sync note](/Users/will/Downloads/‎Google Gemini-2.md#L404) matters. This was targeted reading across all cycles. I did not read every tool event, recover every originating conversation, or recompile the historical suite. Run `bash check.sh` and `bash tail.sh` here for the fresh checks.
