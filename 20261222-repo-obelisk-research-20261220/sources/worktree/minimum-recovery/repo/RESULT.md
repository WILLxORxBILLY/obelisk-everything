# What does Obelisk have to keep?

**For the six classifications in [the main theorem](../../../obelisk-v6/THEORY.md#3-the-main-theorem), keep four existing answers.** Use the apex, exterior site, closed region and cell. Their current proofs use **15 additional named results**, so the smallest such selection costs **19 existing theorem declarations**. If maintaining a dependency list, name only `pointA_iff`, `inCone_iff` and `isCell_iff`. The last one already calls `exterior_iff`.

The question here is exactly which subset of the six [FormBoundary](../../../obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L134) answers suffices at a point. The decoder sees only those truth values. It has no coordinates or arbitrary auxiliary questions. This implements the [repo's recovery criterion](../../../obelisk-v6/core/Obelisk/Recovery.lean#L7) that equal readings must imply equal targets. Other tasks, including reproving the six equivalences and rebuilding the complete theory, have different counts below.

## How the four answers recover six

Take the repo's rational chart with r ≥ 0 and r² = x² + z². Write D = ρ − hI/2, with ρ = (I + xX + zZ)/2. Then 4 det D = (1 − h)² − r². The [locked definitions](../../../obelisk-v6/core/Obelisk/Primitives.lean#L34) put the interface in both the exterior and the closed region. The apex belongs to the closed region alone among those two. Keep the following tests with their height conditions.

| Answer | Existing theorem | What the form must satisfy |
|---|---|---|
| A, apex | `pointA_iff` | D = 0 |
| E, exterior site | `exterior_iff` | 0 ≤ h < 1 and det D ≤ 0 |
| C, closed region | `inCone_iff` | 0 ≤ h ≤ 1 and D positive semidefinite |
| K, cell | `isCell_iff` | E and ρ positive semidefinite |

**The lateral interface is C ∧ E. The interior is C ∧ ¬E ∧ ¬A.** The latter includes the axis below A. The cell test retains the second setpoint constraint. At h = 1/2 both r = 1 and r = 2 have indefinite remainders. Only the first has a vertical setpoint of nonnegative height.

[Lean decoder](Locked.lean#L13) · [Lower bound](Locked.lean#L64) · [Lean output](Locked.log) · [All selections and their dependencies](masks.json)

## Why three answers cannot suffice

All six rows are actual points on one rational meridian with x = r and z = 0. Lean checked each against the definitions.

| (r, h) | A | Interior I | Interface G | E | C | K |
|---|---|---|---|---|---|---|
| (1, 1) | 0 | 0 | 0 | 0 | 0 | 0 |
| (0, 1) | 1 | 0 | 0 | 0 | 1 | 0 |
| (0, 0) | 0 | 1 | 0 | 0 | 1 | 0 |
| (1, 0) | 0 | 0 | 1 | 1 | 1 | 1 |
| (1, 1/2) | 0 | 0 | 0 | 1 | 0 | 1 |
| (2, 1/2) | 0 | 0 | 0 | 1 | 0 | 0 |

The first and last rows force E. The last two force K. The first three rows agree on both E and K, so at least two further answers are needed. The fourth and fifth rows force G or C. At size four this leaves exactly **E, K, C and one of A or I**. Either works since A = C ∧ ¬I ∧ ¬E. The A choice uses 19 existing theorem declarations and the I choice uses 20. A fifth answer cannot lower the cost, as [exhaustive enumeration](masks.log) verifies. The proof permits a fixed subset of answers. Branching adaptively or encoding the six rows in new questions changes the problem.

If the six entry names load their own prerequisites, three names suffice and two fail. Among the six, only K brings E and only G brings A. Even loading both pairs leaves the first and third rows indistinguishable. [The checker](masks.py) enumerates all 64 selections under both counting conventions.

## Recovering the actual propositions

Truth values alone do not prove a matrix characterization. [Rebuild.lean](Rebuild.lean) proves the exact statements of `interface_iff` and `interior_iff` again without invoking either. For the interface, combine the two determinant inequalities from C and E, excluding the zero form. For the interior, reverse the exterior test below A and use the positive-definiteness criterion. This route uses the 19 results above plus `BinaryForm.posDef_iff` and its helper `sq_pos`. It bypasses `FormBoundary.eq_iff_sq`.

**21 existing results plus two new proofs suffice** in this construction. All six unchanged proofs use 24 existing declarations. The 21 is an upper bound when new reasoning is allowed. [Lean output](Rebuild.log) · [Dependency comparison](masks.log). Counts exclude definitions, Lean infrastructure and the research proofs used to check minimality. No v6 declarations were removed.

## What else has to survive

The [original twelve numbered lemmas](../../../obelisk-v6/lemmas/README.md) and the main theorem serve different purposes. Their current proof dependencies make that distinction unusually clear. The 18 files indexed for Lemmas 0–11 and the full §3 list have **zero guarded theorem names in common even after expanding both sets of dependencies**. This is about the recorded proofs. They can still share definitions and admit new mathematical connections.

| Targets at [ceac0e4](revision) | Named outputs | Existing theorems including helpers | Of these, no earlier guarded theorem |
|---|---:|---:|---:|
| Six classifications as originally proved | 6 | 24 | 10 |
| All explicit theorem names in §3 | 41 | 104 | 45 |
| Whole files associated with Lemmas 0–11 | 268 | 268 | 161 |
| Invariant modules including Primitives | 318 | 318 | 203 |
| Formal joins from the repo's graph tool | 157 | 435 | 180 |
| §3 and references in all 102 corollary groups | 763 | 3,736 | 1,739 |
| Union of the last three rows | 1,183 | 4,183 | 1,979 |

I used explicit named references for the theory and whole modules for the historical index. The 41 include the 32 in the main Lean list plus nine other names in §3. The union is a broad audit sample, chosen here. A formal join is a statement whose dependencies reach both invariant and sandwich objects under the repo's rule. The last column counts leaves in a fixed proof graph. If each remaining derivation is available and the leaves must be supplied, every reachable leaf is required and the saved order suffices. A leaf can be elementary arithmetic. This calculation establishes no logical independence or universal axiom minimum.

[Totals](counts.log) · [Exact sets and reconstruction order](counts.json) · [Dependencies, usage counts and file locations](dependencies.tsv) · [Coverage](scan.log)

### The distinction and quantum results

The earlier orbit proposal fails on the very [names Obelisk exchanges](../../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L53). The two swaps have disjoint support, so their product squares to the identity on names. The sign appears on [vector representatives](../../../obelisk-v6/core/Obelisk/Distinctions.lean), where XZ = −ZX. The chart, positivity convention, complex extension and composition each have their own hypotheses in [§2](../../../obelisk-v6/THEORY.md#2-axioms). No classification above supplies them.

There is a precise recovery result for the quantum side. In the repo's real recoupling model take 1 < d, d² < d + 1, s² = d² − 1, Z = diag(1,−1), F = [[1,s],[s,−1]]/d and X_d = FZF. Write G₄ for its loop Gram matrix on 14 noncrossing pairings of eight endpoints. For the explicit vector w = jw4Vec(d),

**wᵀG₄w ≥ 0 ⇔ G₄ is positive semidefinite ⇔ d² = 2 ⇔ ZX_dZ = −X_d.**

The polynomial is d²(d²−1)²(d²−2)²(d²−d−1)(d²+d−1). In that interval it is negative except at d² = 2, where the repo proves positivity on the entire space by a sum of squares. At d = 3/2, two and three cells pass positive definiteness, but a four-cell integer vector gives −2475/16. Thus four cells are sharp for this positivity test. At the selected value the channel memory 4/d² is 2. The real recoupling parameter is a separate input from the rational point chart.

[Lean proof](Selection.lean) · [Lean output](Selection.log) · [Four-cell theorem and counterexample](../../../obelisk-v6/core/ObeliskV6/Bridges/PairingSelection.lean#L185) · [Channel exchange](../../../obelisk-v6/ObeliskV6/Analysis/Substrate/Harmonic.lean#L122)

## Verification

The working checkout is the sibling obelisk-v6 directory. The wall check was clean. The repo graph covered 688 live modules. Its name filter missed 25 guarded theorem names and included 67 additional ones. For theorem counts I matched all 10,934 names in WALL.md to the [compiled dependency extraction](../../axiom-backend/Extract.lean) at the same revision, following both type and body references through definitions. The archive is excluded. The new Lean files were checked with warnings treated as errors. Their printed axiom lists contain only propext, Classical.choice and Quot.sound.

With the checkout built and the matching axiom-backend snapshot present, run the following in this directory. The small selection audit can also be rerun directly from the saved TSV with just Python.

```sh
bash scan.sh
python3 count.py
python3 masks.py
bash locked.sh
bash rebuild.sh
bash prove.sh
```
