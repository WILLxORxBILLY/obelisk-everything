# Review: `Obelisk/PixelNodes.lean` (pixels and nodes, candidate encoding)

Reviewer: Starscream (independent; not the author). Agent-written. No tracker issue (the owner's rules for this line of work do not use the tracker). Reviewed: the uncommitted working tree on top of `ce12dcf`; `Obelisk/PixelNodes.lean` and `check/PixelNodesAxioms.lean` are untracked, so there is no commit to name. That is the owner's stated state, not a refusal ground here.

**Verdict: pass with changes.** One wording overstatement and a handful of notes; nothing blocking.

## What I reproduced

* `lake build Obelisk.PixelNodes`: Build completed successfully (8962 jobs). The only warnings shown are from existing modules (`Cells.lean` deprecations).
* `lake env lean check/PixelNodesAxioms.lean`: every line names only `propext`, `Classical.choice`, `Quot.sound` or subsets; no `sorryAx` (grep count 0).
* `grep` for `sorry|admit|axiom` in the module: none in code (the one hit is the prose word "axioms" in the header). Imports only `Obelisk.TwoPartState`; no existing file is edited (`git status` shows the two new files as the only untracked ones in `lean/`). `TwoPartState` itself is modified in the working tree per the status snapshot, but nothing was reviewed for it here.
* Quoted words checked against the ledger: "can apply at the cellular level. it can be aggregated as well" (dec-20261110-formula-at-cell-level-first), "a cell can be highly excited and still not update its priors" (Gemini-thread row), W-090 "yes, cell is "a fixed place"", the approved-text clause "An agent is not one cell and not a cluster of cells" (CURRENT-POSITION line 35), and the `dec-20261111-pixels-and-lattice-nodes` row (recorded as "something he wants to consider, not a ruling"). All verbatim. No term in the module is named "distance"; no `Interior`/`fromA`/`pairGen`/`resultant` use.

## Findings

### Blocking
None.

### Should fix

**S1. "Neither forces nor forbids, in both directions, with witnesses" is not established in this module** (lean-RESULTS section 3, last paragraph; also the module header item 3 by implication). The two witnesses give: (a) unbounded summed excitation with no node-level lasting change (so excitation does not force a lasting change), and (b) a node-level lasting flip with summed fast part within 2 (so a lasting change does not require unbounded excitation). Nothing in `PixelNodes` shows that excitation "forbids" a lasting change not happening, nor the converse "forbids": that needs an unboundedly excited node that does also change its lasting aggregate. `TwoPartState.gate_can_open` is single-place and bounded, and the node-level lift of an excited-and-updating instance is not proved here. Either add that witness (easy: a place whose gate opens while the field grows) or reword to "excitation does not force lasting change, and lasting change does not need unbounded excitation".

### Notes (should be read, none block)

**N1. Scope of "no node law".** `HasNodeLaw` asks for one rule valid for every field history and every pixel history that follows the pixel law, from any starting configuration. `not_hasNodeLaw_of_split` is correct and does rule out every `R : Y → Z → Y` (it applies the same `R` at moment 0 to two histories with the same `node` value and the same `read (v · 0)`, and gets equal moment-1 values; I checked the proof term, and `R` is time-independent, so a time-varying R is also covered since the split is at moment 0). But the witnesses use unlike pixel starts. So the results say: no node law valid for all initial pixel configurations. They do not say none exists for a restricted class (e.g. pixels equal at the start). lean-RESULTS states the quantifier correctly in section 2; the headline "When no node law exists" and the pictured sentence "there is no rule for the node in terms of the node alone" are looser. Suggest one sentence saying "for all starts".

**N2. Witnesses re-checked by hand, all correct.** Threshold/linear (law x+u, kick = (1,0) each moment): starts (0,1) and (0,0) both off at moment 0 (count 1, 2 < 2 false); at moment 1 (1,1) on and (1,0) off. Max: starts (0,1), (1,0), max 1 both, then (1,1)→1 and (2,0)→2. Nonlinear/sum (thrResp, zero field): (1,0) and (1/2,1/2) both sum 1; next (1,0)→1 and (0,0)→0. Heterogeneous/sum (a=1 at pixel 0, a=0 at pixel 1, zero field): (1,0) and (0,1) both sum 1; next 1 and 0. Majority/switchOn: (off,on) and (off,off) both off; next (on,on) on and (on,off) off. Same field in each pair, as the theorem requires. The heterogeneous witness violates the hypothesis "same law at every pixel" by construction; it is labelled as the test of that hypothesis, which is fair.

**N3. Commutation theorems are honest, and mostly linearity.** `sum_commutes` and `mean_commutes` are linearity of the sum and mean; no hidden assumption beyond the stated one (every pixel follows the same `linResp`); `mean_commutes` holds for an empty block too (0 = 0), so omitting a nonemptiness hypothesis is correct. `affine_mean` correctly needs `Nonempty`; `affine_sum` has factor `card · c0`. `mean_summed_field` is a sufficiency statement (law with `b/m`); the prose "needs equal block sizes" is true informally but no necessity theorem is proved. The result is only as strong as the agent's choice that the node's field is the same aggregate of the pixel field; that choice is disclosed. The cone-response versions are one-line corollaries through `followsResponse_iff_law`; they use `placeValue` (value at a place), not a region integral, which the docstring says.

**N4. Two-part results are honest and non-vacuous.** `node_excited_without_updating` needs `(block c k).Nonempty` (used: card ≥ 1 and fast ≥ 0 give M < sum). The "every aggregate by any rule never changes" half is true because the lasting parts are constant in time and an `Agg` has no time argument; it is trivial (no locality needed) and the prose could say so, not that it is a property of aggregation. `node_flips_bounded` I traced: field -1, start (0,0); last stays 0 at moment 1 (gate 0 < 0 false), becomes -1 at moment 2 (gate -1 < 0); majority at 0 is on then off; |sum fast| ≤ 2. The prose says "flips at moment 1 and 2" and "each pixel updates at moment 1" in the sense of the change between moments 1 and 2 (`UpdatesLasting _ 1`); the numbering is consistent with the Lean but may read as off by one. `sum_hides_excitation` is correct, but it uses bare real states (`linResp 0 1`), not `TwoPart`, so "summing fast parts" is the intent, not the type; and `ExcitedWithoutBound` counts upward excursions only, so pixel 1 (going to minus infinity) is not "excited" in that definition. The point survives with absolute values, but the lean statement is about the signed definition.

**N5. Words and attribution.**
* "Pixel" is presented as his consideration in the header ("the word he is considering for cell") and in RESULTS; nothing renamed; not claimed adopted. Good. Two spots read stronger: the file and namespace name `PixelNodes` and the title "Pixels and nodes: coarse-graining a fixed lattice" use his consideration-word as a name, and "lattice" is claimed in the title though no lattice structure (neighbours, spacing) is encoded; RESULTS says so under "does not establish". Suggest the title note "a finite label set, no grid geometry".
* RESULTS section 3: "His 'highly excited and still not update its priors' holds at node level too". His sentence was about a cell (a statement, not a ruling); extending it to a node is the agent's, and the line should say "the agent's node analogue of his statement about a cell".
* Nothing is presented as his that he did not say; nothing is called adopted or original; "a node is not an agent" is held and not contradicted.

**N6. Labels and the inclusion bar.** Definitions carry "ADDED candidate encoding, adopts nothing", hypothesis (or "none: a tool only") and test, including `HasNodeLaw`, `Agg.Local`, aggregators, `linResp`, `affResp`. The `thrResp`, `switchOn`, `run2`, `kick`, `opposite`, `openRun` witnesses are labelled "witness only". Unlabelled declarations are lemmas, not definitions. One minor gap: the hypothesis for `aggMajority` and `aggThreshold` shares one test; ok. The module header says the session "62d1a55c" and date 2026-11-11 while the ledger row is dated 2026-11-10; the run folder name matches the former. Harmless.

## Adversarial case tried
A bad-input check of `not_hasNodeLaw_of_split`: if the two histories had different fields `v`, or equal node values at moment 1, the theorem would not apply (hypotheses `hσ`, `hσ'` share the same `v`; `h1` demands inequality), and the proof would not go through. I also tried to see whether `HasNodeLaw` could be satisfied trivially by letting `R` ignore its arguments: it cannot, since `sum_hasNodeLaw` supplies `R = linResp a b` and the split witnesses show an `R` cannot exist when two histories agree on node value and field but part ways. So the "no node law" results are not vacuous (the positive and negative cases use the same definition).

## Not checked
* Whether the `TwoPartState`, `ConeField` and `FixedCells` modules (modified in the working tree) are themselves sound; I relied on their imports building. The 8 `[propext, Quot.sound]` and 7 `[propext]` lines I looked at are auxiliary; I did not individually inspect all 91.
* The claim that 91 declarations are all listed (environment scan); I confirmed only that the check file builds with no `sorry`.
* That no `Obelisk.lean` import of this module exists (the owner says none; I did not diff).
* Whether the candidate aggregation rules are the right ones for the theory; out of scope, they are the agent's labelled choices.
* Whether `lake build` from a clean cache would reproduce (I ran with the existing cache, no download).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `PixelNodes.lean` over `ce12dcf`. The fixes are in `lean-RESULTS.md` ("Applied by the lead here, in words; no proof changed"), first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| S1. "Neither forces nor forbids" | closed | `lean-RESULTS.md` lines 114–119 give the honest statement and "is not established". The phrase is not in the Lean (0 hits). |
| N1. "for all starts" | applied | Review section, second bullet. |
| N5. Name and node analogue | applied | Review section, third and fourth bullets. |
| N2, N3, N6 | no change asked | — |
| N4. Trivial halves | not applied (a note) | — |

RECHECK: 0 open
