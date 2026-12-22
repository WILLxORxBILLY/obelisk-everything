# C-093 Winding empties the axis; the cone's shape alone does not empty the top point

```text
id: C-093
status: proved
approval: W-106
aliases: []
claim-map: []
lean: []
assumptions: [item 1: a single-valued continuous field ψ(r, φ, z) = f(r, z)e^(imφ), any dynamics, no cone needed; items 2 to 4: standing waves of the Helmholtz equation, separable as j_ν(kR)P(θ)e^(imφ) in spherical coordinates centred at A, with the cone as a wall carrying zero value or zero slope, in three regions (the inside θ < 45°, the records' outside part 45° < θ < 90° with a condition on the plane through A, and the full complement θ > 45°); a wave-and-wall picture, a candidate, not Will's; "strict vacuum" in W-099 read as zero field at A is an agents' reading]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). Source: `records/runs/20261114-foundations-onslaught/03_VORTEX_VACUUM_SUPERRADIANCE.md`, Part A section V3 (V3a, V3b, V3c, V3d, V3e) (session `22fdf85b`, filed under tracker #217), script `track3_verify.py` (87 of 87 pass in `RUN-LOG.md`; checks V3-TOPO-LEMMA, V3-NEG-C1, V3-NEG-C1-SHARP, V3-NU-AGREE, V3-NU-SL, V3-NU-N0, V3-NU-EXACT, V3-NU-ID, V3-FD-EXP, V3-FD-EXP-REC, V3-NEG-GEOM, V3-EMPTY-IFF, V3-EMPTY-NOWIND, V3-EMPTY-NOWIND-FD, V3-EMPTY-MODE). `proved` means items 1, 2 and 4 are proved by hand in the source (Taylor projection; a Rayleigh quotient; a flux bound) and checked; the tabulated exponents in item 3 are computed, three ways. **Nothing derives W-099, no field and no wall condition is chosen, nothing is adopted.** Not yet independently reviewed under the tracker.

## Where it comes from, and what it settles

**A picture first.** *Before*: an empty top point, and the hope that the cone's shape forces any field to vanish there. *After*: a field that turns m times round the centre line cannot point any one way on the line itself, so it is zero along the whole axis, A and the inside of the cone included. Without turning, the cone's shape alone does nothing: with zero slope on every wall through A, the lowest standing wave is level at A and largest there. The top point is emptied by winding, or by some wall through A that holds the field at zero (the surface, or in the records' outside part the flat plane through A), or by a field chosen without its level part. Each of these is something a model can be given, not something the cone derives.

## Statement

1. **Winding empties the axis.** If ψ = f(r, z)e^(imφ) is continuous and single-valued with m ≠ 0, then f(0, z) = 0 for every z. If ψ is C^k near the axis: k ≥ |m| gives f = O(r^|m|); k < |m| gives only f = o(r^k), and that is sharp (r^(k+ε)e^(imφ) is C^k). So C¹ forces O(r) for |m| = 1 and only o(r) for |m| ≥ 2; the power r^|m| needs |m| derivatives or an equation. (V3a; counterexample (x + iy)³/r = r²e^(3iφ) to the stronger wording)
2. **What empties A, lowest mode.** In the wave-and-wall picture, the lowest mode's density near A goes like R^(2ν), and ν = 0 exactly when m = 0 and every wall through A has zero slope (ν(ν + 1) is a Rayleigh quotient that vanishes only for a constant P with m = 0). So A is empty exactly when m ≠ 0 or some wall through A carries a zero-value condition; any field without the level angular part is also empty at A. (V3b, V3e; checked in all 24 cases)
3. **Exponents (computed).** Lowest ν, zero value / zero slope on the surface: inside, m = 0: 2.547899 / 0; m = 1: 4.405329 / 2 (exact); m = 2: 6.138763 / 3.633239. Records' outside part (surface, then plane; D zero value, N zero slope), m = 0: DD 3.462023, DN 1.430475, ND 1.695330, NN 0; m = 1: 3.611785, 1.695330, 2 (exact), 0.721788; m = 2: 4.030841, 2.344749, 2.743149, 1.775613. The exact cases and the derivative identity linking them are proved; the rest agree across shooting, a Sturm–Liouville solve (to 1.2e−7) and a reviewer's independent finite differences. (V3-NU-*)
4. **"Nothing moves into A" does not tell modes apart.** The flux of any quantity bilinear in u and ∇u through a sphere of radius ε round A is O(ε^(2ν+1)) → 0 for every ν ≥ 0. (V3d)

In plain words: turning round the axis empties the whole centre line; the cone's shape alone does not empty its top point.

## Why it matters for tests

- On W-099 (pasted text, recorded as a distinction): if "strict vacuum" is read as zero field at A (an agents' reading), it is a hypothesis these models can be given (winding, a zero-value wall through A, or no level part), not something they derive. "Nothing lands on A" holds under every landing of C-089 by itself; how thickly the boundary next to A is landed on depends on the landing. What "L1" denotes in W-099 is his and open.
- Winding also empties the centre line inside the cone, which W-099 does not say.

## What failed (from the source)

- "The centrifugal barrier plus the cone's geometry forces the field to vanish at A, deriving W-099": geometry alone does not; winding or a zero-value wall does (V3c, V3e).
- "A once-differentiable field with winding vanishes like r^|m|": false (item 1); the source's own first correction ("only like r²" for winding 3) was itself wrong.
- "The Shadow peak is matched from first principles": the peak position along the surface moves with choices nothing of Will's fixes, and the overlap with the Shadow band is between two different models (V4c); not part of this record's statements.
- The source's first list of what empties A ("winding, or a zero-value surface") was too narrow: a zero-value plane through A in the records' outside part also does.

## Proof status and limits

- Not in Lean. Items 1, 2, 4 and the exact cases of item 3 are proved by hand; the other exponents are computed.
- **Scope.** Item 1 is bare topology for single-valued continuous fields. Items 2 to 4 are for separable standing waves of the Helmholtz equation with the cone as a wall, a candidate picture in which the cone is a wall rather than a boundary that forms by itself; nothing ties it to the records' trunk. No field, wall condition or reading of A is chosen, and nothing gives a meaning to any item Will holds.
