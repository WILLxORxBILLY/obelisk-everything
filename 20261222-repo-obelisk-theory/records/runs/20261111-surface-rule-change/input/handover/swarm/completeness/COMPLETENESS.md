# Completeness reading of the theory candidate

Agent-written, 2026-11-11, by the completeness reader of the validation swarm. Unfiled scratch work.
Nothing here is the owner's words except where quoted and marked [OWNER]. Labels follow brief rule 6.

**What I read.** The brief in full; `assemble/THEORY-CANDIDATE.md` in full (1069 lines; "line N" below
means a line of that file); every `verify/VERIFY.md` of p01 to p17 and j1 to j4 in full (p05 and p08 by
their outcome tables, "Labels" and "Not done" sections); targeted lines of p04, p08, j1 and j3 `RESULT.md`;
ledger row 157 of `research/history/decisions.jsonl` (read-only). I checked by script listing that every
script the candidate names in its Part 2.4 table and Part 6 exists (24 of 24 found). I re-ran no
simulation; every judgement below rests on the checkers' files, cited by package and item.

**Overall.** The candidate is careful and mostly faithful: its Part 2 and Part 5 carry nearly every
checker correction, and Part 4 keeps the four columns apart. The problems sit mainly in Part 1 (the plain
words), where several corrected statements reappear in their uncorrected form, and in a handful of
attributions. No claim S1 to S8, R1 to R14 or tension T1 to T8 is dropped outright; one sub-claim of R11
is dropped silently (item D1).

---

## A. Stated as established, but the checker did not confirm it in that form

Each item: where, what the candidate says, what the checker found, the repair.

1. **Ceiling "needs" a loss condition** (lines 92 to 94, "A bound that holds for all time needs, in
   addition, losses that keep up with the feed"). p01 VERIFY R1c: the loss condition is sufficient, not
   shown necessary. Repair: "is guaranteed if, in addition, ..." (Part 2 S2(c) has it right).

2. **Minimum structure "proved to be sufficient"** (lines 104 to 106). p01 VERIFY STRUCT: M1 to M5 are
   "reasonable minimal conditions; honestly labelled [INFERENCE]". Minimality is an inference, not a
   theorem. Repair: "a reasoned minimum [INFERENCE]".

3. **"Settles at one structure, the same from any start"** (lines 107 to 108), stated for any share that
   rises with structure. True only under constant yield per unit work and continuous r (p13 VERIFY R2-c;
   j3 VERIFY X19). Part 1.7 (lines 278 to 281) itself says a hardening patch with a structure-catalysed
   yield is two-stable. Part 1 thus contradicts itself. Repair: add "with a constant yield per unit work
   and a continuous r".

4. **Physics sources say "with no condition beyond energy conservation"** (lines 114 to 117). p13 VERIFY
   S2-a: add "and the patch stores nothing (steady state)"; R_c is the directional-hemispherical share;
   Park et al. derive the balance under thermal equilibrium. Repair: carry both conditions.

5. **"The strip is the place's whole domain of dependence"** (lines 166 to 167). This is the wording p03
   VERIFY S4.1 called a terminology slip. Exact form: the strip is where the place's causal past meets the
   surface; the place's cast triangle is the domain of dependence of the strip; and it needs the
   convention that causal curves end on reaching the axis or the base (4719 mismatches under "slide").
   Part 2 W3 has the corrected form; Part 1 does not.

6. **"Blur is greatest at two or three switches"** (lines 190 to 192). True for entropy only; landing
   variance falls with a throughout, and the share off the cast points rises throughout (j3 VERIFY X9).
   Part 5 item 15 says so; Part 1 should name the measure.

7. **R3 "a theorem"** (lines 216 to 220). p05 VERIFY: N4 holds under stated conditions only (overspill
   regime, place at the band's height, leading order, no error bound); N5's conclusion concerns an upper
   envelope of admissible departures, not the actual equal-return departure; its "equivalence" is
   definitional. Repair: "holds under stated conditions; the general condition bounds an upper envelope".

8. **"The rim is as weakly read as A"** (lines 227 to 228; register E5, line 811). p11 VERIFY C2d: under
   the sharp cast every surface point has exactly N readers; the ~1/(2a) apex and rim weights hold under
   smearing with the top row kept; in the approved domain the apex has 0 readers and the rim N − 1.
   Repair: "under smearing, with places at height 1 included".

9. **"Unique and positive everywhere"** (lines 243 to 245). p15 VERIFY C6(a) and P4: positivity needs
   irreducibility, which holds within one direction only; across directions the matrix is block-diagonal
   and the top value repeats once per direction. Repair: "within one direction".

10. **"A closed system always settles ... to sameness"** (lines 356 to 358). Holds for balanced-rate
    dynamics only. The bargain is closed and can diverge (p14 VERIFY A2; p08 VERIFY T7-a(iv)); a closed
    lattice with a directed drive settles to a steady current, not to rest (p17 VERIFY S8). The next bullet
    concedes the second case, so the first bullet needs "with balanced rates".

11. **"Larger and slower" wobble near a switch-on point** (lines 372 to 373). "Slower" (critical
    slowing) failed in the test world with a 5% standing drive (j1 VERIFY E9; candidate Part 5 item 50).
    Proved only for the undriven linear loop. Repair: "larger; slower only with near-zero standing drive".

12. **"The textbook oscillator of this kind behaves the same way. (Source.)"** (lines 336 to 337). The
    Sal'nikov source opened (Nelson's web page, read through a summarising tool) gives no equations; its
    content is qualitative (unstable steady state, Hopf locus, relaxation oscillations). The Hopf window
    comes from equations the p12 agent wrote itself (p12 VERIFY C11, C12). j3's checker could not open it.
    Repair: "[SOURCE, qualitative] ... the window is [PROVED] for the agent's own equations".

13. **Order test "one time and two space directions"** (lines 403 to 410). p16 VERIFY: the two signature
    statistics (T3, T4) do little of the rejecting; T3 never rejects the faceted cone and T4 never rejects
    1+3; a SUPPORT rests on T1, T2, T5, T6. The matched-null power check is not coded at all. Repair: say a
    support is mostly about dimension and the round-versus-faceted contest, not the signature.

14. **Apex value fixed by the outside** (lines 394 to 399; Part 2 R2, lines 723 to 724, "[PROVED from
    [SOURCE] Elschner–Hu Cor. A.1]"). p11 VERIFY C2a: Corollary A.1's proof in the source is only said to
    follow Lemmas 4.1 and 7.1, and Lemma 7.1 is written out for l = 0 only; neither package nor checker
    checked it. C2b rests on [MEMORY] regularity facts. Repair: mark the dependence on an unchecked step.

15. **Test-world cycle statistics stated generally** (lines 338 to 341). They are POST HOC fits at one
    build setting (q_b = 10); at q_b = 100 no cycling; at q_b = 30 the regime is seed-dependent (j1 VERIFY
    E7a). The pre-registered mean-outflow check (E7d, 5% bound) fails in three q_b = 30 runs (9.6%) and in
    follow-ups (6.2%), a window effect the candidate does not mention (Part 3 says "I7 holds at q_b = 10").

16. **"Arrival per unit volume is largest there"** (lines 316 to 318). The checker's basis (j1 VERIFY E6b,
    N1; E11) is arrival per unit *area*. Minor; name the measure (cf. j3 VERIFY X20 on area measures).

17. **"Provably most of it"** (lines 68 to 70). R4 (p11 C1') assumes an interior discretised as N(N+1)/2
    points per direction, and "per direction" assumes the interior law does not mix directions (p11 VERIFY
    C1'). The rank-nullity bound itself holds; the "most" depends on that discretisation choice.

18. **Bargain bounded "under your rule"** (lines 99 to 103). Also needs the medium budget k_x ≤ 1, c ≥ 0
    (j4 VERIFY J8: `bargain_quadratic_le` is false otherwise), and the identification "boost = share sent
    back" is a reading (p01 P6), not something proved about the owner's rule. Part 2 S3 carries the
    conditions; Part 1 does not.

## B. Proofs with a gap the candidate does not flag

- **G10 / J4_09, landing reading.** j4 VERIFY J12: draft J4_09 restricts places to i ≤ N and calls it
  "the approved domain", while only height < 1 is approved; J4_02's `castStrip` truncates far strips at the
  base. Both are unflagged readings of the open landing case. Part 6 (line 1065) recommends building J4_09
  without this caveat.
- **Loop numbers under one landing reading.** All of p06's figures (0.251, 0.595, F2, the 276 places) and
  j3's 253 places exclude places with r > 1 or h > 1 ("lights nothing"); p06 VERIFY asks that this be said.
  Part 1.6 and Part 2 F2 give them without the reading.
- **F4 hardening corollary** needs ρ to change slowly against the loop's settling (quasi-static), left
  implicit (p06 VERIFY T2(i)).
- **Standard theorems from memory, still unchecked against a source:** Perron-Frobenius (Metzler form in
  j1 P3), Sturm oscillation (F6), the lattice local limit theorem (M9, D8), the exact-speed selection of
  fronts (H5), non-negativity invariance (S2). The candidate labels most of these; j4 VERIFY J11 adds that
  none is in the pinned Mathlib by name.
- **B10 regime (i)** is local only, and no proof excludes a coexisting cycle; the cited six-start test at
  μ = 0.13 was misread by its classifier (p09 VERIFY C2(c)). The candidate says "only sampled", which is
  honest; the cited evidence should be `r10_extra.out`, not the six-start run.
- **R12-b** uniformity holds for intervals chosen without reference to the points; the frozen design picks
  them data-dependently (p16 VERIFY). Stated in G12, but not in Part 1.13.

## C. Numbers and provenance

- Every script named in the Part 2.4 table and Part 6 exists (my listing, 24 of 24).
- Illustrative figures in Part 1 with no script: "about 45 arrive" (line 176; 0.95^16 = 0.440,
  e^(−0.8) = 0.449, so the removal law is not named) and the ten-unit picture (lines 81 to 85). Trivial
  arithmetic, but rule 5 asks for a script or an explicit "arithmetic" label.
- **Part 6, pressure-state test** (line 1048): "100% against about 81%". The 80.685% is the exact value for
  I, Ψ drawn Exp(1) and ρ uniform (j3 VERIFY J1); in the j1 world the τ = 1 agreement depends on that
  world's state distribution. The prediction to test is "100% versus a value computed from the run's own
  states", not 81%.
- **Part 2.4 onset "within 2% in 60/60"** (line 758): 8 of 60 missed the pre-registered bracket and were
  rescued by POST HOC 10× runs (j1 RESULT E3a). Honest in j1, compressed in the candidate.
- p16's raw-MDS numbers come only with `refine=False`, and `out/confirm/which_failed.txt` has no producing
  script (p16 VERIFY); the candidate does not quote them, so no breach, but anyone reusing p16 should know.

## D. Sources

1. **R11, silent drop.** The brief's R11 attributes "fine interior detail reaches only the near field,
   coarse detail the far field" to Elschner & Hu and Blåsten. p11 VERIFY R11.src3: neither paper states
   it, over every page read. The candidate omits this sub-claim from Part 1.12 and Part 4 without saying
   the attribution failed. It should be listed in Part 5 as "attribution to the papers fails; the model's
   own analogue is M11/D4".
2. **Semenov and Frank-Kamenetskii** are listed as sources (Part 4 R6, line 895; B3 "[SOURCE]", lines 669
   to 671). No primary was opened; the content came from a Wikipedia page read through a summarising tool
   (p12 VERIFY section 1). Label should read "[SOURCE: secondary, via summary]".
3. **Deacon & García-Valdecasas 2023 "criteria read in full"** (line 893). p08 says it read it in full; p14's
   checker reached sections 3, 5 to 8 only through a fragment reader; j2's checker did not open it. Not
   false, but the checker-side reading was partial.
4. **Esposito & Van den Broeck** is labelled [MEMORY] in Part 4 R5 (line 894), but p14's checker opened it
   in full (arXiv 1104.5165) and confirmed eqs. 6, 9, 10, 11, 23. Understated, not overstated: it can be
   [SOURCE].
5. **Kirchhoff energy balance** (Part 1.2, lines 119 to 124): p13's checker read Park et al. in full; j2's
   checker could not render it. Fine as cited, with the equilibrium condition of item A4.

## E. Owner's words: paraphrase or agent idea attributed to the owner

1. **"your 'pressure' picture"** (line 122). The pressure balance is the other assistant's proposal
   (brief section 3(a)), not the owner's. Repair: "the other assistant's pressure picture".
2. **"'far out lands little' (yours)"** (lines 221 to 222). Quotation marks around a paraphrase. The
   owner's words are [OWNER] "far out "coalitions" or whatever will therefore not naturally land on much
   constitutive "work" being done". Repair: drop the quotation marks or quote him.
3. **"'Loudest'"** (Part 4 R9, line 898). The word comes from the brief's paraphrase of what he added to
   W9 ("he added that this could explain why what is farthest out is loudest"), not from a verbatim quote.
   Mark it as the brief's paraphrase.
4. **"the earlier sentence 'the edges never really meet'"** (Part 4 S1, line 882). It is attributed to no one.
   Ledger row 157 (`dec-20261108-09-gemini-thread-his-statements`) files it as the owner's statement to
   another agent (not a ruling). Say whose it is and that it is a statement.
5. Everything else quoted as the owner's matches the brief verbatim (W1, W3, W4, W5, W6, W7, W8, W9, W10,
   W11, W12, W13, W17, W18, W19, W20, W21 checked).

## F. Brief rules 7 and 8

- **Rule 7.** Kept. "coalition(s)" appears only inside the owner's quotes (lines 211, 891, 892). No
  "people/humans/voters", no object, no place given an inside (line 383 says a single place carries no
  stored energy).
- **Rule 8, naming collision.** Part 2 names the cast law "L3" (line 467). In the record "L3" is the third
  level, which is on hold. The candidate does not lean on it, but the label invites the confusion the rule
  guards against. Rename (for example "Law C").
- **Rule 8, landing on "nothing".** Not legislated in the text, but two unflagged readings are carried
  through (item B, first two bullets). Enumerate them where the numbers are given.
- **Rule 8, activation.** Kept: no definition, measure or formula; "barrier" throughout; "apathy" dropped
  with the reason (line 374).
- **Rule 8, measures from A.** The energy reading gives meaning to measures from A that the owner said to
  keep without meaning; the candidate says so openly (line 386, Part 4 S5). Kept.

## G. Coverage of S1 to S8, R1 to R14, T1 to T8

Every claim has a Part 4 row (22 of 22) and every tension is resolved somewhere (T1 Part 1.9 and Part 5
#36; T2 F4, F5, #22, #24; T3 S4, #3; T4 S5, #4; T5 Part 1.5; T6 M7, #14; T7 Part 1.10, N1, #40, #41; T8
Part 1.10). Sub-claims checked: S3's "gets back from exactly the strip it lights" (#5), S7's "centred at
half height" (#23), S7's unreviewed sketch (#22), S8's "apathy", "1/√n", "held by the field" (#37 to #39),
S8's agent definition (Part 4 S8 column 4), R4's Deacon shape (#42), R10's regularity (#44). The only
silent omission is the R11 near-field / far-field attribution (D1).

---

## Next tests, in order of how much they settle per unit of effort

1. **Rewrite Part 1 to the corrected statements** (items A1 to A18, E1 to E4, F rename). No computation;
   it removes every case where the plain words claim more than the checked core. Highest value for effort.
2. **Readership profile in the approved domain** (closed forms, minutes): number and weight of readers per
   surface height under sharp, removal and smearing casts, with places at height 1 excluded. Settles A8 and
   the register entry E5.
3. **Two-arm mirror loop operator** (Part 6 row 2; linear algebra, minutes): decides whether S7's threshold
   survives the specular-return reading.
4. **Surge-start bin from the existing j1 E7 output** (one analysis pass, no new run): settles whether
   cycling surges start at the wide or the narrow end, the open half of R7.
5. **E7d window check** (rerun q_b = 30, P0 = 0.10 over many more periods): settles whether the 9.6%
   mismatch is a window effect, protecting B10 / I7.
6. **Pressure-state test in the j1 `kirchhoff` mode**, with the τ = 1 comparison value computed from the
   run's own states (item C): settles K-τ in that world.
7. **j1 E6 with the latch barrier** (one change): settles whether "a burn reaches A" turns on the barrier
   form within one world.
8. **j1 E9 with the standing drive at 0.2% or below**: settles A11 / F6 in the world.
9. **Cooperative-yield hardening in j1** (ε below 1/27): shows whether the two-stable window of H3 appears
   on the cone, settling the X19 clash in a world.
10. **Coexisting-cycle scan in model C** at negative trace (many random starts, long runs; classify by
    amplitude, not by peak/mean): tightens B10 regime (i).
11. **Loop numbers with r > 1 places under the four landing conventions** (Part 6 row 14): shows how much
    the reported ratios depend on the unflagged "lights nothing" reading.
12. **Read Elschner–Hu Lemma 7.1 for l ≥ 1** (reading, hours): closes the gap in R2 (A14).
13. **Open a primary or textbook source for Semenov / Frank-Kamenetskii and Sal'nikov** (reading): upgrades
    D2 and A12 from secondary to primary.
14. **Code the three uncoded order-test steps** (cycle check, 200 positives, matched-null power check)
    before any real-record run (download needs the owner's permission).
15. **Deacon's "limiting" throttle in p08's toy** (Part 6 row 9): settles C3 for R4; moderate effort,
    narrow payoff.
16. Lower: the fineness test (Part 6 row 1) is not needed on the stated grounds, because p04 VERIFY C9
    shows the two-line test already works with equal but unknown emission; Part 6's reason ("the two-line
    test needs known emission", line 1046) should be corrected.
