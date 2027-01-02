# TC-019 Height dependence in the interior is intentional

```text
id: TC-019
status: ruled
from: []
touches: [records/obelisk/research-20261012/deep-pass-2/W3/D04.md §2.5]
level: core
ruling: Will, Hermes CLI session 20261019_190316_b32d6d, messages 555637f5b84d4aa780c9a2fb09e2cade and 24a5a504c19041c6aa66e7f4b02da93e
```

## Context

The checked single-expression results (`theory/proofs/lean/Obelisk/CircleSegment.lean`,
`Lipschitz.lean`) express an expression's interior share as a function of the relative
departure ρ = d/(1 − h), with best global constant K = 4/(3√3π) ≈ 0.245035 in ρ.

Two readings of that were in circulation, one of them wrong:

- In absolute-departure units the bound reads |Δι| ≤ (K/(1 − h))|Δd|, so its constant grows
  without limit as h approaches 1. That was described in assistant commentary as a
  sensitivity defect near the apex, and as something a referee would press on.
- The height dependence is in fact deliberate: the significance of an absolute departure is
  relative to the reference geometry at that height, whose radius is 1 − h.

Will ruled which reading governs. This record carries his words, retains the bound, and
withdraws only the defect characterization. It changes no definition, adopts no result, and
does not identify the interior share with compatibility or with any State Law quantity.

## Will's ruling (verbatim)

Message 555637f5b84d4aa780c9a2fb09e2cade:

> btw: Height-dependent interior effects are intentional. Equal absolute departures need not
> have equal interior effects at different heights; their significance is relative to the
> reference geometry at that height. Do not remove this dependence as a normalization defect.
> This clarification does not change the definitions, adopt additional results, or identify
> interior share with compatibility or a State Law reading.

Message 24a5a504c19041c6aa66e7f4b02da93e:

> Agreed. The bound becomes weaker in absolute-departure units near the apex. That is
> compatible with the intended height dependence, not by itself a reason to change the
> geometry. Record the height-dependence clarification without changing definitions or
> adoption status. Retain the mathematical sensitivity bound; withdraw only its
> characterization as a defect. Correct the top-height result's verification status to
> reflect that the dossier claims Lean support but the corresponding checked artifact has
> not been located. Keep that discrepancy separate from milestone 1.

## Consequences

- **The height dependence is intended.** Height and departure enter the interior through the
  relative departure d/(1 − h), so equal absolute departures at different heights need not
  have equal interior effects. That is a statement of intent about the reference geometry,
  not a normalization defect to be removed by rescaling.
- **The bound stands.** |Δι| ≤ K|Δρ| with K = 4/(3√3π) is retained as proved, together with
  its sharpness at ρ* = √(3/2) − 1. Nothing about it is withdrawn.
- **Withdrawn: only the characterization.** The earlier description of the growing
  absolute-departure constant K/(1 − h) as a defect, and of the apex region as a weakness a
  referee would press on, is withdrawn. A bound with a larger constant is a weaker guarantee;
  that is a property of the units, not a fault in the geometry. The characterization lived in
  assistant commentary, not in any theory carrier, so no theory text changes on that account.
- **No adoption and no redefinition.** The definitions, the State Law, L1, L2, L3 and V are
  unchanged. The interior share remains a diagnostic and is still neither a reading nor
  compatibility. `CURRENT-POSITION.md` is not edited by this record; adoption of the proved
  results remains a separate, unruled question.

## Current integration note (2026-10-20)

The historical search and correction below remain evidence of what was known then.
The Letta delivery now adapts `iotaE_top_half` into the current proof project in
`proofs/lean/Obelisk/Boundary.lean`, alongside `F_tendsto_half` and a conjunction of
separate boundary statements. The [boundary claim](../proofs/CLAIM-MAP.md#boundary)
registers the exact domains; it does not assert continuity through A or adopt the result
into the general theory. The archived top-pair theorem is still not integrated.

## Correction of record: the top-height result

The instruction above asked for the dossier's top-height claim to be recorded as unlocated.
That correction is itself corrected here, because the check was run and the earlier report
was wrong.

- **The dossier claim.** `records/obelisk/research-20261012/deep-pass-2/W3/D04.md` §2.5 marks
  `iotaE_top_half` and `iotaE_top_pair` as checked in Lean: an expression at height 1 off the
  axis carves exactly ½ of the interior for every departure > 0, and two expressions at height
  1 in opposite directions carve the whole interior.
- **The error.** A search confined to `theory/proofs/lean` found neither declaration, and that
  absence was reported as the artifact not being locatable. The search was too narrow. The
  dossiers point at their own tree, `lean-test/`, which lives inside the research record.
- **The located artifact.** `records/obelisk/research-20261012/lean-test/Obelisk/Deep2/G4.lean`
  declares `iotaE_top_half` (line 895) and `iotaE_top_pair` (line 932) with no `sorry` or
  `admit`. Rebuilt from source on 2026-10-19 in a scratch copy against the same pinned
  toolchain and Mathlib manifest as `theory/proofs/lean` (identical `lake-manifest.json`):
  `lake build Obelisk.Deep2.G4` completed successfully, 8929 jobs, and both declarations audit
  to `[propext, Classical.choice, Quot.sound]`.
- **The real gap is integration, not truth.** The theorem is proved and reproducible, but it
  sits in the research archive rather than in `theory/proofs/lean`, and it has no claim-map
  entry. That is the same status as the newly proved `CircleSegment.lean` and `Lipschitz.lean`
  before they are registered, and it is separate from milestone 1.
- **Scope note.** The `lean-test` tree predates the current formalization tree and 59 research
  files reference it. Whether `lean-test` results should be re-declared in
  `theory/proofs/lean` and registered in the claim map is a migration decision for Will, not a
  finding of this record.
