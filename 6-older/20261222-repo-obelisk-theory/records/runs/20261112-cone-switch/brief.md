# Brief: the cone's own switch (tracker #169)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

The loop record (C-044) proves that a self-sustained pattern exists exactly when gain times the largest value of the round trip passes one, for an abstract round trip. Its item 7 uses the overlap round trip built from where places land on patches (`SurfaceLoop.loopM`), which C-051 item 3 shows is a table of inner products. The cast geometry (C-041) and the arrival profile (C-054) say where places land. Put together: what is the largest value of the round trip for the cone itself, and what does the first pattern to light look like along the surface?

## Picture

One half-plane, surface radius ρ from 0 at A to 1 at the rim. The places whose two arms both land fill the triangle beside the surface. Under sharp casting a place at (r, h) sends a share p to the surface point at radius r (down) and 1 − p to the point at radius 1 − h (across). Take the round trip seen from the surface: a pattern φ on the surface is carried back to the places that light each point and forward again to the surface, each place weighted by its area, with every patch sending back the same share (take it as 1; a uniform share only scales everything).

Derivation by this session (to be checked, then proved): the places whose down point is ρ are r = ρ, h from 1 − ρ to 1; their other cast point runs over radii 0 to ρ. The places whose across point is ρ are h = 1 − ρ, r from ρ to 1; their other cast point runs over ρ to 1. So

  (M φ)(ρ) = [p²·ρ + (1 − p)²·(1 − ρ)]·φ(ρ) + p·(1 − p)·∫₀¹ φ.

That is a multiplication plus a rank-one part. For p = 1/2: M φ = φ/4 + (1/4)·∫φ, so the constant pattern is returned 1/2-fold and every pattern of zero average 1/4-fold; the largest value is 1/2. For p ≠ 1/2, with a = (1 − p)², b = p², c = p(1 − p), m(ρ) = a + (b − a)ρ: φ = 1/(μ − m) is returned μ-fold exactly when c·∫₀¹ dρ/(μ − m(ρ)) = 1, which gives μ = (b·E − a)/(E − 1) with E = exp((b − a)/c), above max(a, b). Numerical check by this session on a 60-site lattice (power iteration): 0.4917 against 0.5 at p = 1/2; 0.5516 against 0.5600 at p = 0.7; 0.7979 against 0.8101 at p = 0.9; and the lit pattern's ratio rim to A of 6.4 at p = 0.7 against the predicted (μ − a)/(μ − b) = 6.7.

## Statements to settle (prove, or disprove and correct). Exact small cases first.

1. **The form of the round trip.** State the encoding precisely (which measure on places, which pairing on the surface) and prove M φ = m·φ + c·∫φ for it. A lattice version with n sites (the exact discrete analogue, with its exact m and c) is wanted as well as, or instead of, the continuum one; say which is proved. Tie the lattice version to `SurfaceLoop.loopM` with an explicit K if that fits without change.
2. **Even split.** For p = 1/2 the quadratic form satisfies ⟨φ, Mφ⟩ ≤ (1/2)·⟨φ, φ⟩ for every pattern, with equality exactly for constant patterns (Cauchy–Schwarz); the constant pattern is returned exactly 1/2-fold; a pattern of zero average exactly 1/4-fold. So the largest value is 1/2 and the next is 1/4.
3. **Uneven split.** For p ≠ 1/2 (0 < p < 1) the pattern 1/(μ − m(ρ)) is returned μ-fold with μ = (b·E − a)/(E − 1); μ > max(a, b); and μ is the largest value (the quadratic form bound ⟨φ, Mφ⟩ ≤ μ⟨φ, φ⟩). Prove what is within reach; at minimum the eigen-equation and μ > max(a, b), and the limit μ → 1/2 as p → 1/2.
4. **What it means through C-044.** With every patch sending back the same share s and every place answering with slope γ at zero, C-044's threshold for this round trip reads γ·s·μ = 1; at an even split γ·s = 2. State exactly which theorem of `SurfaceLoop` applies to which finite (lattice) version and with what hypotheses, and prove the instance. Do not claim more than the lattice instance if the continuum operator is outside those theorems.
5. **The first pattern to light.** At an even split it is level along the surface; with more going down than across it rises toward the rim, as 1/(μ − m(ρ)); with more going across, toward A. Prove the monotonicity and the ratio (μ − a)/(μ − b) between rim and A.
6. **How this sits with C-054.** The arrival profile under uniform sending (C-054 item 1) is M applied to nothing but the places; note the relation between that straight line p·ρ + (1 − p)(1 − ρ) and m(ρ) = p²ρ + (1 − p)²(1 − ρ), and state it exactly.
7. **Limits to state plainly.** Flat-slice count only (C-054 item 6 shows the count round the axis differs): if within reach, give the round trip's form round the axis with places uniform in volume; otherwise say not done. Sharp casting only: say what changes in the form under even smearing if it is simple (the round trip is then an integral operator with a positive kernel); otherwise not done.
8. Anything false in the derivation above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/ConeSwitch.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing existing modules only as needed (`SurfaceLoop`, `ArrivalProfile`, `CastGeometry`) and changing none. Axiom report `theory/proofs/lean/check/ConeSwitchAxioms.lean` in the form of `check/ArrivalProfileAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`: the repository's proof checker reads such a line as an import.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.ConeSwitch`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building another module in the same folder: build only your own target; on a lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- Uniform places, sharp casting and a uniform share sent back are examples that isolate the geometry. Nothing is read as, or measures, activation; no meaning is proposed for any held item or for the 45° angle; no law is chosen.
- Priority if time is short: 1 (lattice), 2, 4, 5, 3, then 6, 7.

## Deliverable

`records/runs/20261112-cone-switch/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #169. End with one status line.
