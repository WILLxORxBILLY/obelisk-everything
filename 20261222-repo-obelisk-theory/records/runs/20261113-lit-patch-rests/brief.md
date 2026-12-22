# Brief: a Lean proof of N2, "a lit patch rests" (tracker #208)

Agent-written. Recorded 2026-11-13 by the Claude Code subagent alpha-trion, from the brief the head
session `b7231f99` (branch `claude/head-b7231f99-20261113`) handed it. The text between the rules
below is the head's brief as received, unchanged; it is the head's wording, not Will's. Will's word
for this work is the ledger row the brief names, `dec-20261113-start-rechecks-and-n2-proof` (his
reply "Yes, both" to the head's question whether to start the rechecks and the N2 proof side by
side, read by the head as his word to start the proof as a module outside the core build, and not
as his word for a candidate record, commits, `main` or pushing).

---

Tracker #208 (Obelisk). Prove N2 from the second exploration's hand-off in Lean, as a new module
outside the core build. Will has given the word to start this proof (ledger
dec-20261113-start-rechecks-and-n2-proof); he has not given the word for a candidate record, so
write none.

Where to work: the head session's working copy /Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99
(branch claude/head-b7231f99-20261113, equal to main d6b238ae in theory/). Files you may create
there: theory/proofs/lean/Obelisk/LitPatchRests.lean, theory/proofs/lean/check/LitPatchRestsAxioms.lean
(axiom report in the style of check/ConeFoldsAxioms.lean: `#print axioms` for every declaration),
and a run folder records/runs/20261113-lit-patch-rests/ (brief.md, RESULTS.md, build.log,
axioms.log). Do not edit any other file: the head does the registrations (check_proofs.py,
claim-map.json, reproduce.sh, count notes). No commits.

How to compile, without building or downloading anything: the main checkout's Lean project at
/Users/will/Developer/obelisk/theory/proofs/lean already has Obelisk.ConeFolds built (its .olean is
in .lake/build). From that directory run `lake env lean <absolute path to your new file>`; this
reads existing oleans and writes nothing. For the axiom report, compile a scratch copy of the
module with the `#print axioms` lines appended (scratch copies go under
/private/tmp/claude-501/-Users-will--claude-spares-spare-61tFC3/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/,
never in the main checkout). Never run `lake build`, `lake update`, `lake exe cache get`, never set
OBELISK_FETCH_CACHE, never write, stash, check out or clean anything in /Users/will/Developer/obelisk
itself. If a needed olean is missing, stop and report rather than build.

Standards: header "ADDED candidate encoding, adopts nothing" on the module and on each definition,
in the house style of ConeFolds.lean; no sorry; only propext, Classical.choice, Quot.sound; no
native_decide; every instance named; no new axioms.

Source of the statement: records/runs/20261112-noninvertible-explorations/HANDOFF.md on branch
claude/thought-experiments-2-93752d, read with `git -C /Users/will/Developer/obelisk show
claude/thought-experiments-2-93752d:records/runs/20261112-noninvertible-explorations/HANDOFF.md`
(item N2; its check script is on that branch too, patch_exists_check.py, readable with git show).
Do not check out or merge that branch.

The statement, as assessed for tracker #206: with κ = 1, λ = 120/7, γ = 480/11 and scale sc = 1/n
(so `kEff n sc κ` = 1), W = `coneSys n (1/2) sc (famPatch κ λ) (answer γ)` (check the exact names
and argument order in ConeFolds.lean, ConeWithStores.lean, WholeSystemRuns.lean, CoupledMemory.lean).
For n, m with 1 ≤ m and 88·m ≤ n and any S : Finset (Fin n) with S.card = m, let L be 9 on S and 0
off S and U be 93/10 on S and 1/100 off S. Claim: there is a place pattern e with W.sendMap e = e
and liftB (answer γ) L ≤ e ≤ liftB (answer γ) U; its patch numbers B satisfy surf B = B and
L ≤ B ≤ U; e is not constant. A proof route: by fam_surf the surface map at cell k is famBack 1 λ
of (Σ_l answer γ ((B k + B l)/2))/(2n); show surf L ≥ L and surf U ≤ U pointwise by bounding the
sums over S and its complement using monotonicity of answer and 88m ≤ n, which reduces to four
rational inequalities (in exact fractions the low corner maps to about 9.12 and 0.0024 at
m/n = 1/88 and the lit value stays above 9.106 as m/n → 0; the high corner maps to at most about
9.205 and 0.00994); then the box's greatest-fixed-point lemma (gfpBox_spec or whatever
ConeFolds/WholeSystem provides) and sendMap_eq_liftB / patchNum_liftB give the resting state;
non-level follows since answer is strictly increasing on positives and m < n. Avoid evaluating
answer at 0 symbolically where it makes norm_num awkward. If the statement is false as written, or
a hypothesis is missing (for example n ≥ 1, or m < n), say so and prove the corrected one, stating
the change.

Boundaries: nothing is adopted; nothing is read as activation; give no meaning to anything Will is
holding (the density line, the room left around the cone, "approached but never reached", whether
arrivals add, the 45-degree angle, A). Do not claim the state lasts, that it is exactly two-level,
or anything about runs.

RESULTS.md, findings first: what is proved (each theorem's name and plain statement, with its
hypotheses), what is not, the axiom report's result, the count of declarations, and any difference
from the hand-off's wording. Return to the head a short report with the same facts and a final line
`STATUS #208: <one sentence>`.

---
