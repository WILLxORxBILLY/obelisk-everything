# Decisions for Will — 2026-10-22

Ten register rows are waiting on a ruling. Items 1–9 are Lean-proved theorems that have not been adopted into the general theory. Item 10 is the pending E6 text in RULES.md, register row CL-209.

Reply by number, the same way as the October 15 claims bursts. For example: `1. approve 2. proof only 3. revise: …`. Each answer is recorded as a W- ruling in [APPROVALS.jsonl](APPROVALS.jsonl), and the register follows it.

This list is a proposal, not a carrier. Claude drafted the plain wording on each item. It is offered for approval, not quoted from any ruling. Where Lean and the plain wording differ, the Lean statement governs.

## What each answer does

| Answer | Effect |
|---|---|
| **approve** | Adopts the result into the general theory under the plain wording shown. The row becomes `approved`, as `full-cone-versus-bounded-solid` did under W-001. Any carrier text saying "adoption remains separate and unruled" is then updated to match. |
| **revise: …** | Adopts the result under your wording instead. |
| **proof only** | No change. The result stays recorded as proved under its exact hypotheses and is not adopted. W-015 already rules this for items 1 and 2. |
| **reject** | Records that the result is not part of the theory. The Lean proof stays in the project. |

No answer selects an exterior drawing rule or an empirical placement. No answer makes the interior share a reading. The interior share stays outside L3, V and the State Law (CURRENT-POSITION §2a).

## Dependency order

Each Lean file builds on the one above it in the list below. Adopting an item presupposes the items it imports. So, for example, approving 3 while leaving 1 or 2 at "proof only" would adopt a result stated in terms that are not themselves adopted.

```
1 circle-segment ─▶ 2 lipschitz ─▶ 3 rel-departure ─┬▶ 4 rel-departure-recovery
                                  └▶ 7 aperture      ├▶ 5 boundary
                                                     ├▶ 6 arrangement
                                                     └▶ 8 diminishing-returns ─▶ 9 finite-sandwich
```

Notation: an expression has height *h* and departure *d*. Its **relative departure** is ρ = *d* / (1 − *h*). *F*(ρ) is the interior share of a single expression at height 0 with departure ρ.

---

### 1. `circle-segment` — the share carved by one expression

**Plain wording:** For one expression at height *h* < 1 with departure *d* > 0, set *a* = (1 − *h*) / ((1 − *h*) + *d*). Its interior share is (arccos *a* − *a*·√(1 − *a*²)) / π.

- **Lean:** `interior_share_single` in `Obelisk/CircleSegment.lean`.
- **Uses:** the existing interior definitions (Interior.lean). The cone and the pairing are unchanged.
- **Now:** proof status recorded by W-015. Adoption is unruled (CURRENT-POSITION line 102; RULES.md line 156).

### 2. `lipschitz` — how fast the single share can change

**Plain wording:** *F* is zero at zero departure. On ρ ≥ 0, *F* changes by at most 4 / (3√3·π) ≈ 0.245 per unit change in ρ. No smaller constant works: the steepest point is at ρ = √(3/2) − 1.

- **Lean:** `interior_share_lipschitz`, `interior_share_lipschitz_optimal` and `interior_share_zero` in `Obelisk/Lipschitz.lean`. This file also defines *F*.
- **Needs:** item 1.
- **Now:** proof status recorded by W-015. Adoption is unruled.

### 3. `rel-departure` — only relative departure matters

**Plain wording:** For one expression at height *h* < 1 with departure *d* ≥ 0, in any direction, the interior share is *F*(*d* / (1 − *h*)). Height and departure affect the share only through relative departure.

- **Lean:** `interior_share_relDep` in `Obelisk/RelDeparture.lean`.
- **Needs:** items 1 and 2.
- **Note:** TC-019 already rules that height dependence in the interior is intentional. This item states its exact form.

### 4. `rel-departure-recovery` — the single share determines relative departure

**Plain wording:** *F* is strictly increasing for ρ ≥ 0. So two single expressions below the top with the same interior share have the same relative departure. At equal heights, they also have the same departure. This holds for single expressions only, not for configurations; see item 6.

- **Lean:** `strictMonoOn_F`, `injOn_F`, `relDeparture_eq_of_interior_share_eq` and `departure_eq_of_height_eq_of_interior_share_eq` in `Obelisk/RelDepartureRecovery.lean`.
- **Needs:** item 3.

### 5. `boundary` — behaviour at the top

**Plain wording:** One expression at height 1 with positive departure carves exactly half the cone. Separately, *F* tends to ½ as relative departure grows without bound.

- **Lean:** `interior_share_top`, `F_tendsto_half` and `interior_share_boundary` in `Obelisk/Boundary.lean`.
- **Needs:** item 3.
- **Not claimed:** that the share is continuous through A. In Lean, the formula *F*(*d* / (1 − *h*)) evaluates to 0 at *h* = 1 only because Lean divides by zero as zero. That is an artefact of the formula, not a share of zero (`relDep_formula_degenerate_at_top`).

### 6. `arrangement` — two shares are not enough to give the joint share

**Plain wording:** The region carved by a pair of expressions is the union of the regions each carves alone. If both are below the top:
- in the **same direction**, the joint share is the larger of the two single shares;
- in **opposite directions**, the carved regions do not overlap, and the joint share is the sum of the two single shares.

So no rule that takes only the two single shares can give the joint share. Where the expressions sit relative to each other matters.

- **Lean:** `interior_share_pair_same_dir`, `interior_share_pair_antipodal` and `no_joint_share_from_singleton_shares` in `Obelisk/Arrangement.lean`.
- **Needs:** item 3.
- **Not claimed:** any formula for directions between these two cases.

### 7. `aperture` — slope 1 is the only self-dual round cone

**Plain wording:** Among round cones with slope *s* > 0, only slope 1 is self-dual under the ruled pairing. Rescaling the base radius by λ maps the slope-1 cone onto the slope-λ cone. Under that rescaling, the single-expression share formula becomes *F*(*d* / (λ(1 − *h*))).

- **Lean:** `aperture_selfDual_iff`, `selfDual_cone_rescaled` and `interior_share_aperture` in `Obelisk/Aperture.lean`.
- **Needs:** item 2.
- **Not claimed:** that the rescaled cone is self-dual under a rescaled pairing, or a measure computation for a new cone. The rescaling results are an image equality and a formula identity only.
- **Note:** this bears on the open question of what the 45° angles mean (CURRENT-POSITION §2a). It does not answer that question.

### 8. `diminishing-returns` — adding expressions has diminishing returns

**Plain wording:** For a set of expressions:
- the interior share never decreases as expressions are added, and the empty set has share 0;
- what one more expression adds is never negative, never grows as the set grows, and is at most its own single share;
- for an expression between base and apex levels, what it adds is also at most ½;
- for an expression below the top, what it adds is also at most *F* of its relative departure.

- **Lean:** `iotaE_mono`, `iotaE_submodular`, `iotaE_marginal_antitone`, `iotaE_marginal_le_single`, `iotaE_marginal_le_half` and `iotaE_marginal_le_relDep` in `Obelisk/DiminishingReturns.lean`.
- **Needs:** item 3.

### 9. `finite-sandwich` — bounds on the joint share of a finite set

**Plain wording:** For any finite set of expressions, the joint share is:
- at least the largest single share in the set;
- at most the smaller of 1 and the sum of the single shares.

- **Lean:** `iotaE_finset_le_sum`, `iotaE_finset_sandwich` and `iotaE_finset_sandwich_nonempty` in `Obelisk/FiniteSandwich.lean`.
- **Needs:** item 8.
- **Now:** proof and registration only. You authorized this in #hermes 1562158594399543428 after the main-tree compilation; no adoption was asserted.

---

### 10. CL-209 — RULES.md E6, the pending §2 replacement

E6 says the approved §2 sentence "No additional modeled interior is required merely because the reference cone has an interior." is to be replaced, pending your yes to the exact wording.

**That replacement appears to have already happened.**
- The sentence no longer appears anywhere in CURRENT-POSITION.md or THEORY.md.
- CURRENT-POSITION §2, line 65, now reads: "The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone."
- SOURCE-MAP.json `interior.replacement` records this sentence as the "original drafting sentence supplied with the approved proposal" in the October 12 interior adoption (INTERIOR, INTERIOR-SCOPE).
- §2a, line 104, says the earlier no-interior wording and the competing independent-interior proposal "remain history".

**Options:**
- **(a) E6 is done.** Line 65 is the replacement you approved with the interior adoption. E6 is removed from RULES.md, CL-209 retires, and TC-012 is closed as applied.
- **(b) E6 is still open.** SECTION2-DRAFT says something different from line 65. The draft text is then needed from the archive TC-012 cites (`~/.hermes/cleanup-receipts/a3-20261014/…`), which is not in this checkout.
- **(c) Leave as is.**

**Related register note (not a ruling):** CL-024 carries the line-65 text, but the register attributes it to S40, the October 11 approval of §2. The changed sentence was approved under INTERIOR on October 12. Under answer (a), CL-024's governing approval should be corrected to match.

---

## What this list rests on

- Lean statements were checked against the source in `theory/proofs/lean/Obelisk/`, and the source has no `sorry` and no added `axiom`. Lean was **not** recompiled in this checkout; "proved" is the claim map's status, backed by the per-file axiom checks in `check/`.
- The plain wordings are Claude's; read each one against the Lean statement before approving.
- Register ids and statuses are as of commit 45d41b0.
