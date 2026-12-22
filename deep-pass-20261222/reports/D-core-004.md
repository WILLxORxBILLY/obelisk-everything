# D-core-004

## What this pack is

One file only: `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, part 4 of 13. No date. All of it is AI-written or machine-generated (speaker `ai`). There are no Billy quotes in it.

The task said the pack holds v6 and v7 documents. **This pack has no v7 text.** It cannot say anything about what v7 changed.

The part is a list of Lean theorem statements from v6. Each has the axioms it uses. Some are flagged as resting on a cited hypothesis (001).

## What it says the algorithm is

It does not say. There is no step list, loop, start condition or finishing rule here. It gives mathematical results about the objects. (The groupings below are mine. The source groups by Lean file.)

- **Core forms.** Every rational traceless element is built from X, Z and XZ (002). Its square is a² + b² − j² (003). Negative square means no fixed rational direction (004). A port exists exactly when the square is a square number (005). There is a proved test for this (009). "Incompleteness" here means: an element that moves every direction exists exactly when the field has a non-square (006).
- **Cone.** A point is read as a 2x2 remainder matrix. Four times its determinant is (1−h)² − r² (010). In-cone and cell conditions are restated in matrix terms (011, 012). The vertical setpoint is the largest h that keeps the matrix non-negative (013). A three-coordinate version is also given (014).
- **Force.** For two port pairs, the sign of the squared commutator follows the sign of the cross ratio (015). Negative means the pairs interleave (016). Two-strategy replicator dynamics is a commutator-type flow only when a−b−c+d = 0 (017). A related three-strategy statement limits this (018).
- **Otherness.** Agents are port pairs. Two that share two different ports are the same (019). Two built on one shared port do not commute (020). Cross-ratio payoffs are common interest (021).
- **Memory.** Two carriers predict the same exactly when they retract to the same boundary state, given separating effects (022). Several chance "shadows" cannot be split into steps (023, 024). A two-state model without a shared seed fails (025).
- **Language.** A fixed-point theorem (007). Eight signed words multiply like eight meridian symmetries (036). This is not the "32 words".

## What it proves, and the limits it states itself

"Proved" here means listed with a Lean axiom footprint. I did not run Lean. The definitions are only named ("Definitions locked"), not shown.

- Path invariant equals s² on a named gate family (026). It is **not universal**: a counterexample gives 81/25 (027). For general gates there is an extra term (028).
- Saturation bound (029), realisation below a capacity limit (030), composition rule (031).
- What row and column totals cannot see is exactly sums of local squares, (n−1)(n−2)/2 directions (032, 033).
- A degree-five sign class is nontrivial but vanishes on all three small subgroups (034, 046). It becomes trivial on the eight signed words (035).
- The three-fold cycle keeps the pairing but not the quadratic form (037). Directed generators reach 35, not 36 (038). A one-bit result (039). Ising crossing results hold only under conditions on A and B (040).

## Resting on things not proved here

- Integer definability needs Robinson's hard direction (008).
- The meridian count of three needs a cited Corollary E (041).
- The light cone needs a cited metric theorem (042).
- Several "Cited" modules list definitions only, no theorem (043).

## Changes, corrections, withdrawals

Nothing in this part is marked withdrawn, superseded or failed. Items 018, 027 and 037 are limits stated as theorems, not retractions of an earlier claim shown here.

## Cautions

Some theorem names promise more than the statement says.

- `scale_invariant` is only a cancellation of a nonzero factor (044).
- `duality_real` only says 1 and −1 have no imaginary part (045).
- `interior_indivisible` assumes no interior condition (023).
- Several "defect" and operator results are checked only at sizes three and four (024).

I found no internal contradiction. I could not judge one without the definitions.

## Not read or not settled

- All 9,041 lines were loaded and gone through. The long Lean signatures and many helper lemmas (sums, matrix algebra) were skimmed for names and shape, not checked symbol by symbol.
- Parts 1–3 and 5–13 of WALL.md, the `.lean` files, and any v7 material are not in this pack.
- Whether the Lean actually builds is not shown.
