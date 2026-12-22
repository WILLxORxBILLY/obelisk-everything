# Review: tracker #221, the ShadowKernel module and candidate records C-086 to C-095

Reviewer: Starscream (independent; did not write the work). Agent-written, 2026-11-14.
Reviewed: commits `33261975` and `4e50d472` (alpha-trion), as they stand on `186cae63`, checked out in a
throwaway clone at `/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/r221/repo`.
Nothing in the worktree was written. Scope: substance and provenance only (no wording review, as asked).

**Verdict: pass with changes (11 findings: 2 must-fix, 4 should-fix, 5 notes).** The Lean side is clean
and reproduced. The records mostly follow their sources closely and keep proved apart from checked. Two
statements are false as written and need fixing forward: C-091's supremum, and C-095's "the state's own entropy".

## What I reran

- `lake build Obelisk.ShadowKernel`, offline in the clone (the worktree's `.lake/packages` symlinked; no
  `lake exe cache get`): `Build completed successfully (8924 jobs)`. `lake env lean check/ShadowKernelAxioms.lean`:
  9 declarations, 6 on `propext, Classical.choice, Quot.sound`, 3 on `propext, Quot.sound`. An environment scan of
  the built module (prefix `Obelisk.ShadowKernel`) lists the same 9 declarations, so the report is complete. No
  `sorry`, `admit` or `axiom` in either file.
- `diff` of the scratch file against the tree file: only the header docstring, the `namespace`/`end` lines and the
  two `#print axioms` names differ. The two theorem statements and every proof line are byte-identical.
- `check_proofs.py`: PASS. Counts: `OUT_OF_ROOT_MODULES` 53 (as LEAN.md says), 104 `lake env lean check/` lines in
  `reproduce.sh`. `claim-map.json`, `CLAIM-MAP.md`, `LEAN.md` and `reproduce.sh` each carry the module consistently.
  The committed `reproduce-221.log` has `exit=0`, no `sorryAx`, and only the three standard axioms (in subsets);
  sha256 matches RESULTS.md. I did not rerun the full 43-minute reproduction.
- `claims_register.py check --statements`: FAIL with 19 refused entries, the same 19 at `33261975~1`. Pre-existing;
  not caused by these commits.
- `track1_verify.py`: 44/44. `trunk_rebuild_verify.py`: 66/66 (176 s). `v_shadow_check.py`: 8/8 (worst gap 1.5e-6).
- An independent integration of ψ'' + k(x)²ψ = 0 for C-091 (my own script, DOP853): the sinh² formula matches to
  about 1e-12 in five cases. It also refutes C-091's supremum (finding 1).
- I checked that every Lean name cited by C-087, C-088, C-092 and C-095 exists (`landing_finrank`,
  `landing_surjective`, `smear_finrank`, `ker_readings`, `two_mul_finrank_ker_readings`, `perp_ker_iff`,
  `addArr_flowStep`, `netFlow_sq_mem`, `loopM`, `surf_hearing_one`, `dens_one_sharp`, `blockM`, `state_block`,
  `blockM_smallest_eigen`, `blockQ_isLeast`, `place_isLeast`, `mem_cone_iff_block_nonneg`, `block_psd_iff`). I read
  the statements of the ConeStateSpace ones; they say what C-095 part 2.1 claims.

## Question 1: what in C-086 is Lean and what is by hand

Lean proves exactly two things. First, for any `e : ℕ → ℕ → ℤ` that is zero when `b ≤ a`, and any `k < N`, the
flat arrival Σ_{a ≤ k < b} e a b equals Σ_{c ≤ k} (out-flow − in-flow) at c. Second, the divergence sums to zero
(this needs no hypothesis on `e`). Everything else is by hand:
- that C-057's places are exactly the arrows a → b, and so that this sum is the flat landing on the place lattice;
- the converse S = 0 ⇒ div = 0 (div_0 = S_0, div_c = S_c − S_{c−1}, then div_n from the zero total), which is what
  "exactly the circulations" needs;
- everything over the reals, including the identity of item 1 itself;
- the dimension n(n−1)/2, the span by triangles, and the Hodge dictionary.

The record says this correctly in its header ("item 1 is a Lean theorem (for whole-number patterns); items 2 to 4
are proved by hand"), at item 2 ("by hand from item 1") and under "Proof status". The Lean docstring says it too.
The title puts the Lean half and the by-hand half in one sentence, but the body keeps them apart. One small gap
remains (finding 9).

## Findings, ranked

**1. must-fix.** `theory/conjectures/C-091-the-reflected-share-of-one-model-boundary.md:22`, "at fixed L, sup R = e^(−2πLk_out) < 1".
This is false. From item 1's own formula, R → 1 as k_in → 0⁺: at k_in = 0, u = −v, so sinh²u = sinh²v. My
integration gives R = 0.7099 at k_in = 0.05, k_out = 1, L = 1, against the claimed bound e^(−2π) = 0.0019. The value
e^(−2πLk_out) is only the limit as k_in → ∞, so it is the supremum only on the side k_in > k_out. The source's
claims table (02_, line 52) has the same slip, but its body (line 127) states both limits correctly. The record is
"open", but this item is labelled proved from item 1. Fix: "R → 1 as k_in → 0⁺; on the side k_in > k_out,
sup R = e^(−2πLk_out) < 1 (approached as k_in → ∞)". The plain picture's "a surface of fixed thickness never reflects
everything" needs the same restriction wherever it is used.

**2. must-fix.** `theory/conjectures/C-095-the-reading-v-as-a-shadow.md:16, 32, 40, 42` ("the state's own uncertainty is
one bit for the first and zero for the second"; "The state's own (spectral) entropy is h₂((1 + ‖s‖)/2)"; part 2.2
"ρ = B/(1 − h)").
The assumptions define ρ as C-082's 3×3 table. Part 2.2 then reuses ρ for the normalised 2×2 block B/(1 − h), which
is the state given that the answer is not "neither". Every entropy in part 3 is the entropy of that conditional
block, not of the table. For the table the statements are false. A centre-line table with h = ½, diag(¼, ¼, ½), has
spectral entropy 1.5 bits, not 1. A point (z, x, h) also does not fix the table: ρ02 and ρ12 are free, so "the
state" at a point is not unique. Fix: call it "the normalised is/isn't block (the state conditional on not
'neither')" in the picture, in 2.2 and in 3.2 to 3.4; use a different letter from the table's ρ; and say that the
table's own entropy also depends on h and on ρ02 and ρ12, which this record does not treat.

**3. should-fix.** `C-095…md:59` ("The reading: the magnitude ‖s‖ in the role he thought out loud for L2, and the cosine cos θ in the role of L3, so that V = ‖s‖ cos θ").
The quotes from `dec-20261114-b7231f99-msg-8523` are exact substrings, and they are correctly marked as not a ruling.
But the specific identification (‖s‖ as L2, cos θ as L3, V = s·n as L2 × L3) is the wording of the advisor-drafted
paste in ledger row `dec-20261114-b7231f99-msg-9102`, section 2b. Will typed only "L2 is something like magnitude and
L3 like direction". The record does not say whose the reading is. Read next to his quote, it looks like his. It also
reuses the approved symbol V. The approved V(W) = L2(W) · L3(W) is over a window between two records, while V := z/(1 − h)
here is read off one configuration. Tension 2 says this for L3 but not for V. Fix: "The reading (the wording of the
pasted direction of 2026-11-14, row msg-9102, drafted with his advisor; not his)", and add one line to tension 2:
"likewise the approved V(W) is over a window; the V of part 2 is one configuration's quantity, and shares the symbol
only under this reading".

**4. should-fix.** `theory/conjectures/C-094-an-interior-field-scratch-study-reflect-more-or-less.md:16` ("Will's instruction for the test: an interior field … the split … set by the contrast between the two at each band … and both signs tried").
The instruction is a paste. `records/runs/20261114-interior-field-split/brief.md` says it is, character for character,
part of his Gemini advisor's reply at step 644, so the advisor drafted it and Will pasted it. Calling it "Will's
instruction" puts another assistant's wording on him. Fix: "the instruction Will pasted (drafted by his Gemini
advisor; `brief.md` of the run)". W-095's quoted sentence is his, and can stay as it is.

**5. should-fix.** `theory/conjectures/C-089-the-instrument-rebuilt-under-both-landings.md:31` ("Item 1 explains the drift as an artefact of the grid next to A").
Neither the source nor the proof says "artefact". It contradicts the record's own item 5: under Two points the
continuum count per unit of surface, (1 + ρ²)/(4ρ), is unbounded at A (R9, proved). So the falling threshold is the
lattice resolving a real singularity of the continuum encoding, not a defect of the grid. Item 1 also proves only an
upper bound; the "explanation" rests on R7, which is checked. Fix: "Item 1 bounds the drift; together with the
gathered state on the band next to A (item 3, checked) it traces the drift to how thickly that band is counted per
unit of surface, which is unbounded at A in the continuum too (item 5)".

**6. should-fix.** `theory/conjectures/C-092-one-rest-unless-reflection-falls-steeply.md:12, 22` ("items 1 to 4 are proved by hand"; item 3's "From R(0) = 0 the up-sweep never lights; … R_b = 0.25: silence lost at γ = 4, the lit branch at the fold 1.43").
The source (02_, E6a) marks the least gain as "proved and checked" but the sweeps as "(checked)". Fix: mark the
sweep sentence of item 3 "checked only".

**7. note.** `theory/conjectures/C-088-a-round-trip-forgets-what-the-landing-cannot-see.md:23-24`. Item 4's ring-area band
weights are the source's stated hybrid (flat-slice places, band weights from round the axis; source finding B12),
but the record's assumptions say "one flat slice … nothing round the axis". Item 5's +5.6e−4 leaves out what the
recheck added (recheck_track1 #4): the size comes from the small step τ = 1/16, and across random media and band
weights the relative shift reaches 2.5% and takes both signs. Fix: name the hybrid in item 4 and add that clause to
item 5.

**8. note.** `theory/conjectures/C-090-two-numbers-per-band-are-enough-at-equal-paces.md:20` ("At a rest the full spectrum is Z's 2n values together with −τ repeated P − n times").
In the source, P − n = dim ker Kᵀ needs K of full column rank n (05_, T5-1b), and C-087 item 5 names landings where
the rank is 3 at n = 4. Fix: add "(K of rank n)".

**9. note.** `C-086…md:22, 40`. The record lists what Lean covers, but does not say that identifying C-057's places with
arrows is by hand. The Lean statement is about a bare `e : ℕ → ℕ → ℤ`, and it also covers `k = N − 1`, which is not
a band (harmless). Fix: one clause in "Proof status": "the identification of places with arrows, and so of the sum
with the flat landing, is by hand".

**10. note.** `records/runs/20261114-baseline-records/v_shadow_check.py:91-94`. V3c and V3d compare constants with
themselves (`h2(1/2) == 1`, `h2(1.0) == 0`). They compute no state, so a wrong claim about either V = 0 state would
still pass. The facts are elementary and V3e does compute the pure state's determinant, so this is not a wrong
result. But C-095 cites "checks V3c to V3e" as checks. Fix: build the two blocks from (z, x, h) and compute their
eigenvalues and entropies.

**11. note.** Provenance details. `C-094…md:12` cites `SPEC.md` for the model, but SPEC.md is the 28% version (RESULTS.md,
"Files"); the main setting is in RESULTS.md only. C-094's row in `theory/CLAIMS.jsonl` has an empty `statement`,
because the record has "Findings" in place of "Statement". C-091's header cites "Part A sections E1 to E3", but item
5 is E4a (and E4-NEG). The "3·10⁻¹³" in C-091 item 1 is from 00_EXECUTIVE_BREAKTHROUGHS.md, not 02_. C-089 item 4
says "Richardson at the estimated order"; the source does Richardson assuming second order, with the estimated order
1.93 to 1.98 as support.

## The specific checks asked for

- **C-089** is unmistakably about the instrument: the title, the header in bold, and the limits say so, and it quotes
  the approved text's own sentence (CURRENT-POSITION line 283), which I verified.
- **C-091 and C-092** state their scope (one wave in one dimension through one smooth step; one stored quantity
  under a steady drive with linear loss, under an agent's store law), and neither claims anything about boundaries
  in general. The exception is finding 1's supremum, which is wrong inside that scope.
- **C-094** lists the unowned choices (matching the source's "What is whose"), calls the study scratch, says nothing
  is proved and nothing was rerun.
- **C-095.** The cited ConeStateSpace theorems exist and say what part 2.1 claims. det B, the eigenvalues and the
  entropy inequality are correct for the normalised block (finding 2). The four quantities are kept apart. The
  reading is labelled as a reading and not adopted. Both tensions are stated and resolved neither way, citing W-055,
  W-082 and W-083, and TC-044's "What stays open" for L3. Will's words are exact substrings of row msg-8523 and are
  marked as not a ruling; see finding 3 for the reading's own wording.
- **Item 5 of the brief.** None of the ten gives A, L1, L2, L3, the 45° or the inside a meaning, chooses a landing,
  profile or law, or reads as approved text. C-095 part 4 describes the top point as "a state of the system", but it
  is labelled a recorded reading of another session's message. `git diff --stat 33261975~1 4e50d472 -- theory/`
  touches only `conjectures/`, `CLAIMS.jsonl`, `formalization/LEAN.md` (one dated module note, which the brief
  allowed) and `proofs/`. `CURRENT-POSITION.md`, `APPROVALS.jsonl`, RULES and the other carriers are untouched.
- **Knocked-down claims.** None of the reviewers' refutations in 01_, 02_, 05_ and 06_ (A1 to A9, B1 to B17, the
  recheck logs, F2, B5-NEG, R10, R17, S5c, S6d, S7c, S8a2, S8g2) is restated as holding. Each record's "What failed"
  carries the relevant ones.

## What I did not check

- The full `reproduce.sh` run (43 min). I relied on the committed log, which I inspected (exit 0, axiom union,
  ShadowKernel section, sha256).
- `track2_verify.py`, `track3_verify.py` and `track5_verify.py` (3 to 6 minutes each). C-090 to C-093 numbers were
  checked against the source documents and their pasted outputs, not rerun.
- The interior-field engines (C-094). Nothing was rerun, and the record says so.
- The closing message of session `783014d6` (C-095 part 4), which is not in the repository.
- Whether the "Known law" attributions (Epstein 1930; discrete Hodge; the Bloch ball) are correct as citations.
- `make check` and `check_all.py` on the merged tip.
- Every number of C-087 and C-093 against the script output line by line. I spot-checked the tables; all matched.

REVIEW: pass with changes (11 findings)
