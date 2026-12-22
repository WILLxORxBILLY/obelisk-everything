# Review: Amendment v2.0 (blinding for the direction check) and predictions93.md (tracker #93)

Reviewer: starscream. Owner: quintus-prime. Reviewed at commit **fae2426** (the latest commit touching
`records/runs/20261028-first-real-check/`; the amendment is appended to PROTOCOL.md with 274 insertions and no
deletion, so no line of v1.9 was changed). Inputs read: the amendment (PROTOCOL.md "Amendment v2.0", A2.0-A2.9),
`predictions93.md`, `brief93.md`; v1.9 §4.1, §5.3 and §6 [F5]; the reader protocol §7.2-7.3; #92's RESULTS.md §4,
`blinding_check.py`, `blinding_check-2-fix-F1.md`, `blinding_variants.md`; `stepclass88.py` (sha256 96b93c65…b9d6,
checked); `theory/APPROVALS.jsonl` W-042 to W-044.

No reader call, no Founding Reader call. **The amendment's gate was not computed on the real paragraphs** by me;
`paragraphs.jsonl` was only hashed. No `format_gate*` file exists on any branch (`git log --all`), so the threshold
is, as far as git shows, frozen before computation.

## Verdict: PASS WITH CHANGES

The amendment does not let the stop be gamed and does not set its threshold after seeing data: the side check's
failure is kept and disclosed, its 0.60 line is not moved, the replacement is fixed by formula before any
within-run quantity exists, the first complete run governs, and a FAIL stops before any draw. The threat analysis
is right as far as it goes. But the instrument chosen to carry it (the side-trained naive-Bayes composite) is, on
a synthetic probe, nearly blind to the drift the disclosure sentence says was tested (comma rate and sentence
length), and the most likely failure branch is justified against its alternative with an inaccurate reason. Both
can be fixed now, before anything is computed; after the computation they could not be.

## What I reproduced

- **Pinned inputs.** Git blobs of `blind.py` 16af28fc83ab, `blinding_check.py` 73bcec7f6247, `paragraphs.jsonl`
  3fd96bb78569, `spelling_map.json` d46a6980, `runs85.json` 2368dc (the amendment's pin carried a typo in its last four characters, corrected at 549f3ea; the file never changed)850581, `corpus-metadata.json` 26722a1a0f45, and
  sha256 prefixes c9d685bb7307 / 4edce43ef43c: all match A2.3. AUC 0.7325 and 0.6492 to four places are in
  `step0-stdout.txt` / `step0_report.txt`, so A2.6 step 3's identity check has a reference.
- **Threshold arithmetic** (`rev93/thresholds.py`): ceiling counts 13 of 60 and of 61, 10 of 43, 6 of 17; WITH bars
  7/8, 9/10, 12/15, 15/20, 23/30; (f) needs 39 of 60. All as the amendment and predictions93 state. The reduction
  "AGAINST in either orientation = the larger of falls and rises reaches the ceiling" is correct from
  `stepclass88.verdict` (V = M − C; in one orientation V = max(falls, rises) ≥ M/2).
- **Step floor 0** makes t = max(1.96·se, 0) ≤ v1.9's t: stricter, as stated. Departure fed as constant 0 with se 0
  gives t = 0 and Δ = 0, which `class_coordinate` classes still: departure never moves. Correct.
- **The owner's desk simulation** (`sim93c.py`, extracted verbatim from predictions93.md at fae2426, run unchanged,
  seed 93): all 30 rows reproduced; every row quoted in the appendix table matches exactly. The pass range 45-75%
  (central 60%) follows fairly from Q1 (τ/σ 0.30-0.65): weighting the simulated failure rates over that range
  plus its tails gives a failure near 30%, so 60% pass is if anything slightly pessimistic; the range is fair. The
  churn branch's dominance is stated honestly (Q3c 70-85%; "above ≈ 0.5 the churn branch dominates whatever the
  drift").

## Findings, by severity

**1 (medium-high). The gate's score is dominated by the rare marks, not by the comma rate and sentence length it
is said to test.** The disclosure sentence of A2.1 names "comma rate and sentence length" as what carries the side
signal and then says "whether that format signal itself moves along the runs was tested". But A2.3 (a) gates on the
Gaussian naive-Bayes log-likelihood ratio over all 13 features, and in that sum the rare marks (`?`, `(`, `)`,
`[`, `]`, `'`, `!`, `"`), whose class variances are small and whose occurrences cluster, carry most of a
paragraph's score variation. Adversarial probe (`rev93/probe_dilution.py`, synthetic paragraphs drawn
gamma-Poisson at the per-side rates of `blinding_check-2-fix-F1.md`, the real stand structure and look sizes, the
GNB fitted with `blinding_check.gnb_scores` as A2.3 (a), the gate by `stepclass88` exactly as (d)): with a drift in
the comma rate alone along each writer's series, the composite gate **failed in 0 of 60 tables** at the two
largest drifts, where the comma-rate-alone test of (g) failed in 60% and 93% of them (and (f) on the composite
warned in 3% and 0%, against 77% and 95% on the comma rate alone). In the same synthetic set the comma term's
share of the defender score's variation is small (contribution sd 0.74 nats, against 2-3 nats each for `?`, `(`,
`)`, `[`, `]`, `'`; total sd 7.5, range −78 to +59). The rates and dispersions are my assumptions, not the essays',
so the size of the dilution on the real data is unknown; the mechanism is not. Consequences: (i) a pass of (d)
does not show that the comma rate or sentence length is still along the runs, so the A2.1 sentence overstates
what was tested; (ii) the churn branch may fail on essay-to-essay clustering of quotation marks, parentheses and
"[reference removed]" (a blinding artefact that marks back-references, plausibly more frequent later in a series),
which is a different threat from the one the amendment describes; (iii) A2.2's "most conservative proxy: it
assumes the reader tracks the signal fully" holds only for a reader that tracks this composite, rare-mark noise
included; a reader that responds to sentence length alone sees a cleaner signal and is not bounded.
*Change (owner's choice, before the commit):* either make (g)'s two single-feature tests part of the gate (fail if
either fails (d) in either orientation, with the multiplicity stated), or at least make a (g) failure a qualifier
of a pooled WITH exactly like a side failure (A2.4) and print it beside every verdict; reword the A2.1 sentence to
say which axis passed; add to (e) a per-feature decomposition of the moved windows' Δ, so a FAIL can be reported
by what carried it. If the gate changes, predictions93.md gets new rows (and Q3's range moves) before the commit.

**2 (medium). The churn branch: its rejected alternative is dismissed with an inaccurate reason, and its cost
should be said plainly.** A2.8 says a direction-only gate "would let a measured style churn produce the direction
check's AGAINST, where the report could then name it only generically". It would not be generic: the gate is
computed either way, and A2.4 already prints the format score's M, falls and rises beside every AGAINST. The real
trade is different: a churn-branch FAIL (the owner's likeliest failure, Q3c 70-85% of failures, about a quarter to
two fifths of all outcomes) stops a run whose style churn **cannot by itself produce a false WITH** (balanced churn
only dilutes a WITH; the direction branch and (f) guard the WITH); it guards against an uninterpretable AGAINST
and against spending about 1,100 calls on a run with little power. Keeping it is defensible, and the commit says it
is the head's judgement; it should be kept or dropped with the right reason written down, and on a churn FAIL the
report to Will should say that the stop was not caused by anything that could have faked "our way". A
direction-only gate with the churn branch as an AGAINST qualifier is the more narrowly matched instrument to the
claim-opening risk; neither is wrong.

**3 (medium). Will should hear the change in plain words before the gate is computed.** The amendment replaces a
stop of a run whose spending Will authorised (W-043), after that stop fired. It says "Will may reverse", which only
has force if Will is told before an outcome exists. There is no plain-words paragraph for Will (unlike §5.3's).
Suggested content: "A test that checks whether punctuation alone can tell the two sides' essays apart failed
(it can, a little: more commas and longer sentences on the opponents' side), even after the one allowed fix. For
this check that difference does not matter by itself, because we only compare each writer with himself in date
order, and a habit that stays the same cancels out. What would matter is a writer's punctuation changing from
essay to essay or drifting over time. So, as the head's provisional judgement, we replaced the failed test with one
that measures exactly that, fixed its pass line before looking, and will report the failed test beside every
result." Whether Will's word is needed is the head's call; telling him first is not optional under principle 3.

**4 (low-medium). Nothing stops `format_gate.py` from being run on the real inputs during development.** A2.6
step 3 has ratchet write the script and tests "on synthetic tables only", but the script loads `paragraphs.jsonl`
for its identity checks, and a development run would compute the gate before the commit that A2.6 step 2 requires
to precede it. #92's runners refuse without `--word <commit>`; require the same here (refuse to print any (d)-(g)
output unless the in-force amendment commit is in HEAD's history and the outputs do not already exist), and log
every invocation.

**5 (low-medium). The FAIL route gives a second look after seeing the per-run table.** After a FAIL, a heavier
normalisation would be designed by someone who has seen (e) (which essays and, with finding 1's decomposition,
which features moved), and the same gate rerun on the new text. Removing the drifting signal from the text is a
legitimate remedy, not cherry-picking, but it is a fix selected on the outcome. State: one such attempt, the first
FAIL kept and printed beside every later verdict, and the new normalisation's author named. Also clarify A2.4's
parenthetical: the reader gate (§6 step 1b, reader calls) runs on the re-blinded items only after the rerun format
gate passes; as written it can be read as preceding it.

**6 (low). A pass bounds style alone, not style added to a weak content trend.** For churn the two combine as a
mediant (essay variance and paragraph variance both add, so the combined ratio lies between the content's and
the style's), so a passed churn branch cannot push a content-churn ratio past the larger of the two. For drift
they add (in standardised units, equal parts give up to √2 times either alone), so a sub-threshold style drift can
tip a near-WITH into WITH. (f)'s WITH qualifier covers part of this; A2.5 should say it. A related limit: UNDECIDED
passes even when the larger count is just short of the WITH bar (e.g. 11 of 15).

**7 (low). Small specification gaps.** (i) τ̂/s_w (A2.3 (e)) is a scored prediction (Q1) but its estimator is not
fixed: divisor for s_b (per-stand n − 1?), and whether a look shared by two stands counts once. Fix it before the
commit. (ii) "(d) is the gate; nothing else in this amendment can stop or open the run" contradicts A2.6 step 3's
identity STOP; say "nothing else can open it". (iii) The without-Hamilton two-orientation result is printed but has
no qualifier rule; say whether its failure qualifies a WITH.

## Checks asked for, answered

1. *Threat analysis.* Right: a writer-constant offset (and the log-prior) cancels in every step; drift and
   balanced churn are the two ways a varying style can fake a verdict. A reader scoring style differently along a
   run can only do so through the text, since every call is fresh; that is the style-content interaction A2.5
   names. Style correlated with the clause is not a separate threat: a look's paragraphs are the essay's whole
   chosen set in every stand it enters. The jitter sample does not interact (format is deterministic; the jitter
   reads govern nothing under W-042). Missed: finding 1 (the axis) and finding 6 (drift adds).
2. *Instrument.* One fit on all 689 is sound: the label (side) is constant within every stand, so the fitted
   function cannot encode order along a run, and in-sample fitting of 52 parameters on 689 rows does not leak into
   steps; the inherited folds would change the scoring function inside steps, as the owner says. Per-look scores,
   floor 0, both orientations (T3 shows the mirror is needed), pass only on NO COUNT/UNDECIDED both ways, side
   results as qualifiers, the (f) warning: all sound, subject to finding 1.
3. *Frozen before computation.* Yes. Every threshold follows from W by §5.3's formulas; T1-T8 assert outcomes the
   text already fixes and have no free parameter to tune. Finding 4 is the one procedural gap.
4. *Owner's simulation.* Reproduced exactly; 45-75% fair; churn dominance stated honestly. It models the score
   directly as noise plus offset, so it cannot show finding 1.
5. *Alternatives.* Heavier normalisation now, accepting the signal unmeasured, moving the pass line, and dropping
   the comma and sentence-length features are rightly rejected. Direction-only: see finding 2.
6. *§6 [F5] addition.* Sound: it only adds qualifications, so an unqualified WITH can only become rarer; it opens
   nothing. Extend it to (g) if finding 1 is taken that way.
7. *Plain words for Will.* Missing; finding 3. The text does say it is the head's provisional judgement and adopts
   no claim.
8. *Reader call before the gate passes.* None permitted: A2.4 and A2.6 step 5 put the cap draw, the reader gate
   and the reads after a PASS and the head's word for phase 2; only the FAIL-route parenthetical needs the order
   made explicit (finding 5).

## Not checked

The gate on the real paragraphs (forbidden before the commit, and not done); any real per-feature, per-essay or
per-run quantity; whether the real GNB composite is as rare-mark-dominated as my synthetic one; `format_gate.py`
and its tests (not yet written); the step-0 rerun of #92; the Sonnet capture script (ad6f977, not in scope);
whether W-043's "on the conditions put" was understood by Will to include the blinding check (the head should
judge from the question as put).

Probes (scratchpad, not committed): `rev93/sim93c.py` and `sim93c.out` (owner's simulation rerun),
`rev93/thresholds.py`, `rev93/probe_dilution.py`, `probe_dilution.out`, `probe_dilution_b.py`,
`probe_dilution_b.out`, `probe_dilution_diag.py`, under
/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev93/

tracker #93

## Recheck (v2.1, commit 3378cfa)

Rechecked against `git diff 2a822c0 3378cfa`: PROTOCOL.md (every hunk inside the amendment, from line 1084 on;
nothing above it changed) and predictions93.md. Still NOT IN FORCE at 3378cfa. Nothing computed on the real
paragraphs by me; no `format_gate*` file exists.

**Verdict: PASS WITH CHANGES (2 small text fixes, no further review needed). The amendment may be committed IN
FORCE once the two fixes below are in the same commit**, together with A2.6 step 2's conditions (Will given A2.W
first, predictions93.md and brief93.md in the one commit citing tracker #93).

### Findings 1-7

- **1, CLOSED.** The gate is now three tests: D1 the combined score, D2 the comma rate, D3 the sentence-start
  rate. Each runs the direction check's own statistic in both orientations, and the gate passes only if all six
  pooled verdicts are NO COUNT or UNDECIDED (A2.3 (a′), (d)). The A2.1 sentence now names the three axes and says
  no other axis was tested. (e) adds the 13-feature breakdown of D1's Δ for every moved window; NB scores are sums
  over features, so the breakdown is exact. T9 tests a comma drift that only D2 catches. Multiplicity is stated.
- **2, CLOSED.** A2.8 withdraws v2.0's wrong reason. It now states the reason for keeping the churn branch (it can
  fake an AGAINST, not a WITH) and the trade (it is the likeliest failure). The direction-only alternative is called
  the more narrowly matched instrument, "neither is wrong", and keeping the branch is marked as the head's
  provisional judgement. A2.4 requires the report on a churn failure to say that nothing behind the stop could
  have faked "our way".
- **3, CLOSED.** A2.W is plain, uses no labels and is accurate: three axes, a stop before any draw, the old failure
  printed beside every result, the head's provisional judgement, Will may reverse ("the run stays stopped"). A2.6
  step 2 now requires Will to have been given it before the in-force commit. I did not check what the head told Will.
- **4, CLOSED in the text, with one point to fix (R2 below).** `--word <commit>` must be in HEAD's history and
  carry the amendment in force. The script refuses if an output already exists. Every invocation is logged to
  `format_gate_invocations.jsonl`. The tests never open `paragraphs.jsonl`, and T10 asserts it.
- **5, CLOSED.** One attempt at most. Its author is named, with the statement that it was designed after the
  failure. It gets its own review and goes to Will. The order is explicit: re-blind, condition 3, the side check,
  the gate once; only if that passes, the draws, then `gate_items.jsonl` re-frozen, and only then the reader gate.
  A second failure ends the check on this collection. The first failure's lines are printed beside every later
  verdict.
- **6, CLOSED.** A2.5 adds the drift-adds / churn-mediant limit and the near-WITH UNDECIDED case.
- **7, CLOSED.** (i) τ̂/s_w estimator fixed (distinct (writer, date) units counted once, pooled within variance
  with divisor Σ(q−1), between with Σ(n_w−1), the 1/q correction averaged); sim93d's `tau_ratio` implements the
  same estimator. (ii) "Only (d) can open the run"; stops listed (a (d) failure, an identity STOP, a guard
  refusal). (iii) A without-Hamilton qualifier, with T11. T11's numbers check: 8 of 8 moved at W = 27 gives WITH
  (p = 0.004) one way, and AGAINST the other (the ceiling at W = 27 is 8); pooled M = 12 with 8 one way is UNDECIDED.

### Remaining (fix in the in-force commit; text only)

- **R1 (low). Three stale v2.0 sentences.**
  - A2.4's PASS bullet still reads "(pooled (d) NO COUNT or UNDECIDED in both orientations)". It should say "each
    of D1-D3"; this is the operative definition of a pass, and its FAIL bullet is already correct.
  - A2.5's second bullet still says the gate "measures one style axis, the side-trained one" and that "(g) looks at
    the two named features … beside only". This contradicts A2.3 (d) and (g). Rewrite it to say the gate measures
    three axes and no other.
  - A2.9 still lists "(g)" among the predictions. It should read D2 and D3.
- **R2 (low). Name the guard's in-force test exactly, and keep a STOP from blocking its allowed rerun.**
  - Adversarial case (`rev93/guard_trap.py`): a naive check for "IN FORCE" in the amendment block returns True on
    3378cfa's NOT-IN-FORCE text.
  - State the test exactly. For example: the amendment's status line begins with the in-force wording the head
    commits, and the block contains no "NOT IN FORCE". Add 3378cfa itself to T10 as a commit that must be refused.
  - A2.4 allows a rerun after an identity STOP or a crash with no verdict, but the guard refuses whenever
    `format_gate.md` or `format_gate.json` exists. Say that a STOP or crash writes only to the invocation log (or to
    a separate stop file), never to those two files, so the allowed rerun is not blocked and no verdict file is
    ever overwritten.

### The new simulation and its odds

- **sim93d reproduction.** `sim93d.py` was extracted verbatim from predictions93.md at 3378cfa and rerun unchanged
  (200 tables per row, seed 9393). Rows checked: the first 6 in order, plus five more run separately (η 0.2 with no drift; η 0.2 with a sentence-start drift of 0.02; η 0.3 with no drift; η 0.3 with a comma drift of 0.04; η 0.1 with both drifts 0.02). Every one matches the Appendix B table exactly: gate, D1, D2 and D3 failure rates, (f), and the τ̂ medians. The rest were not rerun (about 45 s a row); they come from the same seeded generator.
- **Generator.** It is mine (the copy in the run folder is byte-identical to my probe), with the owner's essay
  effect and a sentence-start drift added. Its rates and dispersions are my assumptions, not the essays', and the
  owner says so.
- **R4 (pass 40-75%, central 60%).** I recomputed the weighting from the table: η 0.1/0.2/0.3 at 30/45/25%, half
  with no drift, gives a failure near 31%, as stated. Half weight on v2.0's model for D1 then gives a central pass
  near 60%. The range is fair. It puts no weight on η above 0.3, where the gate fails about 70% or more, so if
  anything it leans optimistic. R2's "70% inside" admits that tail, and the coin-flip mark covers it.
- **"The comma rate decides"** is honest for this generator. In the real data D1's share depends on how the rare
  marks are actually spread. R1 and R5 say the two models disagree, and the half weighting is stated.

### Reader calls and computation before the in-force commit

- **Reader calls.** None permitted. A2.4, A2.6 step 5 and the FAIL route put every reader call after a passed gate
  and the head's word for phase 2.
- **Computation on the real paragraphs.** None permitted before the in-force commit. A2.6 step 2 and the guard both
  forbid it, and the tests are made-up data only. R2 makes the guard exact.

Probes added: `rev93/sim93d.py`, `rev93/sim93d.out`, `rev93/guard_trap.py` (scratchpad, path as above).
Not rechecked: A2.W as actually given to Will; `format_gate.py` and its tests (not yet written; the head commits
them before the run); anything outside the diff.
