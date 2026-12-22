# The next research pass on this track, in the frame he set: ready to run, not started (tracker #216)

Agent-written 2026-11-13 by the worker session cone-track-canon. **Redone** after the #203 worker's correction. The first version treated quantum field theory as an afterthought. His typed direction of 2026-11-12 was already on file before the #203 pass: "think in higher dimensional spaces and ground to quantum field theory. find the a priori alpha. the informational asymmetries are all out there for those who endeavor to look." (row 444). This plan takes that direction as the frame. Nothing is started; the pass needs his go, its own tracker issue and its own worktree.

## Verdict

**Yes, worth doing, in his frame.** The #203 pass proved real, classical, flat-slice facts about the cone. On file, his packet's literature says three things:

- symmetries of this kind are best treated as algebras acting on complex state spaces, separated from the dynamics as a topological reference structure (Freed, Moore and Teleman);
- their open-system forms live on doubled (ket and bra) spaces, with strong and weak versions that constrain steady states (Teh–Numasawa; Kawabata–Sohal–Ryu; the mixed-state SymTFT paper);
- monotonicity under coarse-graining is a statement about quantum channels (Goldman–Lashkari–Leigh; Haehl–Loganayagam–Rangamani).

So the useful pass is not "more of the same in floats". It lifts what the track proved into that setting, one dimension up and with complex amplitudes, and tests whether the cone's own structure (the mirror, the 45°, the fold, the round-the-axis failure) says anything there that was not put in. Each target has a kill test that runs first.

## Rules

1. **His frame first.** Every theory target (Q1 to Q6) is stated in complex Hilbert space or doubled-space (Lindbladian) terms. The classical records are the diagonal, dephased case, and each target says how it reduces to them. Q7 (a literature check) and Q8 (two Lean gaps in the classical records) are housekeeping and are marked so.
2. **Sources on file first.** The 53 #195 extracts and the repo-canon slices are read before any search. The `emergentmind` command is used only for what is not on file, with generic queries. Nothing is downloaded without his word.
3. **Checker before search.** Each target has a Lean statement or an exact-arithmetic script written first.
4. **Kill tests first.** A failed kill test is reported as the result, and nothing builds on it.
5. **Lean is ground truth.** A result counts when it compiles with only `propext`, `Classical.choice` and `Quot.sound`, outside the build root, with a check file. Floats are evidence, not results.
6. **No questions to him mid-pass.** Questions are worked as in TRACK-DECISIONS and put one at a time after the pass, after the cheapest test that could make them unnecessary.
7. **starscream** reviews each gate and rechecks the fixes. The reviewer is never the author.
8. **No "breakthrough", "final" or "resolved"** in any report.

## Targets

| # | Target, in his frame | Why | Checker | Kill test (first) | Reused | Agents |
|---|---|---|---|---|---|---|
| Q1 | **The complex three-outcome cone, one dimension up.** Complex 3×3 tables land exactly in a 45° cone with three horizontal coordinates (2·Re ρ01, 2·Im ρ01, ρ00 − ρ11; the factor 2 makes the cross-section round, as check Q8 computes it). It is self-dual under the block pairing. Departure = −2 × the smallest eigenvalue. The drawn cone is its real slice and its shadow. | Corrects the pass's real-only encoding (TRACK-CANON N2). "higher dimensional spaces" made literal. | Lean, complex version of `ConeStateSpace` with Mathlib's Hermitian `PosSemidef`; floats agree (check Q8, a sampled float check, not a proof) | None real: the lift is standard, so this is formalisation with a known expected result. Its check is that the complex statements reduce to the real ones on Im ρ01 = 0. | ConeStateSpace | 1 alpha-trion |
| Q2 | **The arrow as a channel statement.** For a product of local generators (L₁ ⊗ 1 + 1 ⊗ L₂), quantum mutual information never rises, and the dephased diagonal is the records' half-cell law (C-072 item 5). The all-at-once mixture step creates correlation, as in the bilinear identity −λ(1 − λ) δ_A ⊗ δ_B. | Puts H2 to H5 in the setting his papers use (Lindblad; Goldman et al.; the audit) | Lean for the classical reduction (exists); for the quantum statement, exact numerics plus the published theorem (Lindblad 1975, body text needs a download) | None real: every classical rate law is the dephased diagonal of some Lindbladian, so this is formalisation with a known expected result. Data processing for a product generator also covers the coherences, so no part of Q2 can fail; it is formalisation and an explicit lift. | HiddenInformation, ArrowRate | 1 alpha-trion + 1 ratchet |
| Q3 | **Round the axis as a broken symmetry.** The 45° mirror keeps lengths in a slice but halves the room round the axis (check M1). Is the round-the-axis rise of hidden information (Trunk `arrow_fails_on_trunk`) the breaking of the swap as a strong or as a weak symmetry of the doubled law? Is there a doubled-space quantity that never rises at the theory's own count (W-098)? | The theory's count is round, and the flat-slice arrow does not hold there. W-096 as read on the Head branch needs a definite "stepping's own share" (TRACK-IMPLICATIONS 1a). | Exact arithmetic for n = 2 to 8; Lean on n = 2 beside Trunk T7 | Every candidate quantity with a physical reading rises round the axis. Then report "no arrow at the theory's count" as the result. | Trunk T7, ConeMirror | 1 alpha-trion + 1 ratchet |
| Q4 | **The cone's reference structure as an algebra acting.** Take σ to be the algebra that commutes with every admissible law of the cone ({1, P} on the surface, 9-dimensional on places, #195 entries 12 and 15) and the dynamics to be a module of it, in Freed–Moore–Teleman's sense. Test whether that algebra is fixed across the admissible class of laws. | His "Freed talks about this many algebras" (typed, 2026-11-13T00:13Z, session 16215d28, ledger row 451), and the approved "the model does not select the axiom", in the papers' own frame | Exact algebra on n = 3 to 6 for halfRate and ring laws; dimension counts | The commuting algebra changes with the law's rates within the admissible class, so it cannot be a fixed reference. Expected, already known on the surface: the algebra is {1, P} with P² = P (#195 entries 12 and 15), of the projector kind the papers call trivial (Shao's lectures; Roumpedakis–Seifnashri–Shao), so on the surface it is an algebra acting and not a non-invertible symmetry in their sense. The open part is the 9-dimensional algebra on places. Criterion, written before running (agent-defined): compute the commuting algebra's structure, its centre and its decomposition into simple blocks (Wedderburn), which needs no choice of basis. Expected: on the surface and, unless shown otherwise, on places, it is commutative and semisimple, so it is spanned by orthogonal primitive idempotents and holds nothing beyond the projector kind. Report as beyond the projector kind only a non-commutative block or a nilpotent part. Whether anything on the cone corresponds to the papers' "simple topological line" (an indecomposable object with a fusion rule) is not defined here; say so rather than force it. | #195 checks (`algebra_check.py`) | 1 alpha-trion |
| Q5 | **Is/Isn't reversal as a strong or weak symmetry; circulation.** For two channels relaxing on their own, a there-and-back switch has zero net turn whenever reversal is a symmetry (check P6). In doubled-space terms: is reversal strong or weak, and does an anticommutation (as in Teh–Numasawa (4.11)) force paired steady states? | Turns A10 into a statement in his frame, and bears on the approved "directional circulation" implication (C20, S34) | Lean for the winding statement; exact numerics for the doubled-space algebra | A reversal-symmetric two-channel law with non-zero net turn exists. Run a random search over monotone relaxations with cross-coupling first. | none | 1 alpha-trion + 1 ratchet |
| Q6 | **Interference as order effects, in a synthetic world.** Complex three-outcome "facts" asked two questions at 90° in either order show the QQ-equality pattern; classical mixtures do not. | The one test that separates a complex reading from a relabelling. A prediction nobody put in. | quintus-prime freezes the protocol; ratchet builds the worlds; no real data | The pattern also appears in the classical control | Q1's encoding | quintus-prime + ratchet. The source (Wang–Busemeyer) needs a download. |
| Q7 | **(Housekeeping.) Novelty of the projection–mirror link**, by full text | Only route to calling anything new | skyfire, with TRACK-PRIOR-ART section 4 items 1 to 3 | A published map that takes an independence projection to a cone reflection | none | 1 skyfire. **Needs his word for downloads.** |
| Q8 | **(Housekeeping.) Two Lean gaps in the classical records.** That positive solution curves of the flat-slice law exist (exp(tG)·u, Metzler), and that κ is literally the t² coefficient | Closes the two gaps TC-043 (d) lists | Lean | Mathlib lacks Metzler-matrix positivity for `Matrix.exp` on this index type, so report the gap and stop | ArrowRate, FoldCondition | 1 alpha-trion |

**Not scheduled:**
- "the a priori alpha" is his phrase, and nobody has asked what it means. It is not interpreted here.
- Valence as lived stays out unless he asks: it is next to his held L3.
- The polarity square group stays out unless he reopens the proposal (K11).

## Order and gates

1. **Gate A, his frame laid down (Lean and exact):**
   - Q1 and Q8 (the housekeeping target, not the check of the same name) in parallel.
   - Q4's kill test.
   - Review.
2. **Gate B, the lift:**
   - Q2.
   - Q3's kill-test scripts, then Q3.
   - Q5's random search, then Q5.
   - Review.
3. **Gate C, only on his word:**
   - Q7, with downloads.
   - Q6's protocol frozen, then built.

## Budget

| Gate | Agents | Model |
|---|---|---|
| A | 2 alpha-trion, 1 starscream | Opus 5.5 |
| B | 2 alpha-trion, 1 ratchet, 1 starscream | Opus 5.5 for the theorists; Sonnet 5.5 for ratchet |
| C | 1 skyfire, 1 quintus-prime, 1 ratchet, 1 starscream | Sonnet 5.5 for skyfire and ratchet; Opus 5.5 for the rest |

At most 10 agents across the pass. No spending. No downloads before his word.

## What would come back to him

One findings-first report:
- what compiled;
- what failed its kill test;
- what lifted to the complex, doubled-space setting and what did not;
- what is known and what is new to the records;
- then the first question the results raise, if any, worked as in TRACK-DECISIONS.
