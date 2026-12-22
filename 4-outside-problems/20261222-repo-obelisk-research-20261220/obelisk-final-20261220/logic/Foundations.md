# What a future requires us to remember

Suppose the current record is a bit a, and the next reply must preserve both a and a ∧ b. There are four preparations, but **three necessary and sufficient records**. When a = 0, both choices of b have the same future. When a = 1, the future needs b. A subsequent promise to report b unconditionally invalidates precisely the first merge. Computing longer descriptions of the three records cannot repair it.

| History | Required answers | Minimal guarded record | New answer if b is requested |
|---|---|---|---|
| 00 | 00 | (0, absent) | 0 |
| 01 | 00 | (0, absent) | 1 |
| 10 | 10 | (1, 0) | 0 |
| 11 | 11 | (1, 1) | 1 |

[Foundations.lean](Foundations.lean) proves this example in `Conjunction.three_labels` and `delayed_column`. The prior bit is explicitly owed here. If the sole obligation were AND, its two answers would suffice. Three labels still require two bits in a fixed-width binary register. Whether a conditional omission saves a physical measurement depends on when that measurement is commissioned.

## One theorem behind the construction

Let H be the possible histories, T the admitted future tests and Y the declared observable outcomes. A deterministic response table Q assigns row Q(h) to each h. Encode refusals and observable side effects in Y whenever the contract distinguishes them. A finite table suffices for every counting result here. The factorization itself requires no finite bound on T.

An encoder e is exact if equality of its labels implies equality of whole response rows. The canonical state is the row itself, restricted to rows that occur. Then

```text
Exact Q e   ⇔   there is a unique d on the attained labels of e
                with d(e(h)) = Q(h) for every h.
```

For each attained label take any history carrying it. Exactness makes its row independent of the representative. Every row occurs, so d is onto. Conversely such a d prevents an equal-label collision with unequal rows. This is `universal` and `factor_onto`. The direction matters. A redundant record decodes to the minimal state. Reconstructing the redundant record from that state needs a converse implication. On finite H this converse holds for exact e precisely when the two attained cardinalities agree (`optimum_iff`). Thus m available labels suffice exactly when m bounds the number of distinct rows (`capacity`). A history-free domain uses zero attained labels.

For compatible processes the same argument descends updates between different obligations. A map u descends from Q to R precisely when R after u is constant on Q classes. Uniqueness forces the descended maps to compose (`descends_iff`, `descend_comp`). [Authored F22](../../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) is the case Q(ha)(t) = Q(h)(at). In `prefix_step` the prefix may carry a shorter test horizon into a longer one. This distinction prevents a common error. Agreement on tests of length at most n guarantees agreement after one action on suffixes of length at most n−1. A same-horizon update requires a closure argument. [Reconciliation §06](../../obl-reconciliation-20261220/Blueprint.md#06--what-to-remember-what-to-forget-what-to-release) fixes the interface. [Decision 02](../../obl-reconciliation-20261220/Decisions.md) separates predictive state, private storage and occurrence records.

Adding a family of columns intersects the two equality relations (`columns_iff`). Repeating this operation handles successive extensions. For finite H the label count strictly increases exactly when some old equal-row pair is separated by one new column (`new_column_splits`). On a shared history set the joint count is at most the product. On independent histories with all pairs allowed, the count is exactly the product (`join_bound`, `product_count`). Summing per-component memory budgets without checking admissible combinations can overstate the minimum.

A group preserving row equality acts on the canonical states through `quotientAction`. Simultaneous relabeling of histories, tests and replies suffices (`response_symmetry`). The canonical decoder intertwines the induced actions on any other exact encoding that also respects the relabeling (`equivariant_factor`). A named choice has a stronger constraint. Every symmetry fixing a view must also fix its equivariantly chosen action (`fixed_required`). A symmetry that exchanges two candidates at a fixed view defeats a unique equivariant selection from those two.

## How much must be acquired

Let v be the chooser's prior record. With v available to the decoder, the **smallest additional alphabet** is the maximum number of different required rows within any attained v class, with empty maximum zero. Necessity follows by restricting an exact encoder to that class. Sufficiency uses a separate encoder on each class and reuses its labels elsewhere (`conditional_capacity`). This assumes freedom to design the encoding. A real menu of instruments need not realize that partition.

For one paid observation, `paid_iff` derives the missing test. Within each prior class there must be **one common** legal, affordable action whose replies separate every pair requiring different answers. The action may depend on the prior. Choosing it independently for each hidden history would violate the observation boundary. `paid_bound` gives the alphabet obstruction. `no_free_repair` proves that any purported extra reading already computable from the prior leaves exact recoverability unchanged.

Take three hidden bits ((s,x,y)) with s already visible. The request asks for x when s is zero and y otherwise. The two sensors read x and y separately and each costs one. `Selector.price` proves exact recovery iff the budget is at least one. `no_fixed` rules out either globally fixed sensor. `forced` proves that every successful selector chooses exactly the sensor named by s. Even so, `optional_trace` exhibits idle and invoked traces under the same explicitly optional occurrence law. It diagnoses the missing enactment premise. It supplies no mechanism compelling a request or a response.

The converse operation is conditional erasure. Given a sufficient pair (v,r), dropping r wherever a guard computed from v is false is safe iff the required answer is already constant throughout every dropped class (`dead_slot`). Computing the guard from v prevents the missing-slot marker from secretly communicating another fact.

## Boundaries of the synthesis

[The A1–A2 derivation](../../obl-a1-a2-derivation/Findings.md) proves a separate rigidity claim under whole-carrier comparison preservation and a restricted update family. The quotient argument supplies neither those assumptions nor the transformation. Its A2 result for an unresolved binary question and one binary reading is the two-label case of the separation test. Both labels are occupied, leaving only a polarity choice. The [earlier Lean proof](../../obl-a1-a2-derivation/Boundary.lean) checks that specialization directly.

[Grand150](../../Grand150/Foundations.md) distinguishes the existence of a profile, access to it and the occurrence that produces it. The same separation explains why exact memory, a sufficient experiment and a conducted experiment need independent evidence. A static answer table cannot determine who must act, what they are authorized to learn, how to break ties, which future family to adopt, or whether an obligation exists. The optional-trace example is a countermodel to deriving execution from these static premises. Authored F22 explicitly leaves the stronger enactment claim open. No withdrawn F23 or F24 premise is used. State-changing experiments, stochastic output laws, physical storage costs and release privacy require their own contracts.

## Verification

Run from this directory with the study's direct compiler.

```sh
../../b03a-frontier-20261220/lean.sh -o Foundations.olean Foundations.lean
../../b03a-frontier-20261220/lean.sh Check.lean
```

[Check.lean](Check.lean) audits all 39 named theorems. The [compiler output](check.log) lists only standard Lean dependencies drawn from `propext`, `Classical.choice` and `Quot.sound`. The factorization and capacity proofs use classical choice. These are existence results. An executable table builder would also need enumerations and decidable equality of the outputs.
