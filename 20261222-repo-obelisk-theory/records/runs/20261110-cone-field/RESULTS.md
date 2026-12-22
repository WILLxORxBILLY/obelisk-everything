# Results: fields from the cone acting on the state of expression at fixed places

Agent-written 2026-11-10 by the Claude Code session `62d1a55c`. No tracker issue: Will's rules for this line of work do not use the tracker. Nothing here is adopted; nothing is committed; no theory text was changed.

His direction: "yes build it. and then yes we need to research your "two things" because after all something has to determine the properties of the factspace. the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards" (ledger `dec-20261110-field-determined-by-innards`).

Sources in this folder: `brief.md`; `lean-RESULTS.md` (prover, Opus 5.5); `review.md` (independent review, Sonnet 5.5: pass with changes, five wording findings, all applied by this session to the docstrings, `lean-RESULTS.md` and this page; no proof changed); `prior-art.md` (scout, Opus 5.5); `lenses.md` (adviser, Opus 5.5).

## The Lean module

`theory/proofs/lean/Obelisk/ConeField.lean`, outside the build root, 110 declarations (160 environment constants). Built by this session after the prover's last edit (`lake build Obelisk.ConeField`, 8960 jobs, success; warnings only from upstream modules) and axiom-checked by this session: 159 constants on propext, Classical.choice, Quot.sound; one on none. No `sorry`, `admit`, `axiom` or `native_decide`. Rebuilt and rechecked by this session after the review's docstring fixes, with the same result. Every definition labelled an added candidate encoding. The build is of the working tree: the modules it imports are uncommitted.

What it proves, in plain words:

1. **The innards decide the field; the shape is fixed data.** Innards are finitely many weighted places in the cone, its inside and boundary. Any field generator that adds up contributions obeys superposition. Under the pairing field already in the Lean (the cone's own self-duality, measured from A), two innards give the same field everywhere if and only if they have the same resultant, one vector of three numbers. Three different innards give one field: two facts left and right of the axis at half height; one heavier fact on the axis; one fact at the centre of the base (on the cone's boundary).
2. **Expressionspace sees exactly that much.** Under any response that reads only the pairing field at its place (an encoding choice: the response is given nothing else), a state at fixed places cannot tell apart innards with the same resultant, on any lattice; and one reading response at three fixed places determines the resultant (it tells any two different resultants apart; no explicit read-out rule is given). So, under this field, what the outside can know of the inside is the resultant: no more, no less.
3. **The response stays open.** The law is encoded as reading the field's value at the place (or the value and its slope), so the state at a place changes only through the field there; that locality is built into the encoding, not proved of the theory. No law is put forward.
4. **Back-action is possible and stays open.** A coupled system where the innards may depend on the state is well defined and has one history from a start. With an update that ignores the state, the inside drives the outside one way; one labelled example shows the state changing the field. No update is chosen.
5. **The coordinate transformation, proved.** A description with moving cells and a description with fixed places holding a state determine each other: moving cells follow the slide if and only if the fixed-place occupancy follows the carried-over law, and the moving description comes back exactly (except where a cell is absent). The same holds for the content step. So the earlier result that motion laws "cannot hold of fixed cells" is a statement about one frame; in the fixed frame the same history is a changing state.

Limits: the "exactly the resultant" result belongs to the pairing field, which is linear; a field that falls off with distance would show more of the inside (not proved). The translation of motion into the fixed frame is not local: the state at a place reads other places. Not translated: the gated slide, the aim law, the gradient run. No step in `theory/proofs/reproduce.sh`.

## The two research strands

**A. How a field changes the state at a place.** Prior work (`prior-art.md`) has four families, often combined: an immediate function of the field there; relaxation toward what the field sets; thresholds with memory (the same field leaves different states by history); and reading the slope. The adviser (`lenses.md`) finds the five lenses split on what a place reads (value, slope gated by susceptibility, mismatch with expectation, payoff, neighbours) and agree on one thing: how hard a place is driven and whether its lasting state changes are separate.

**B. Whether expressionspace acts back on the cone.** In prior work the outcome is set by how strong the loop is: weak gives one settled state reached from anywhere; strong gives lock-in, runaway or oscillation; a negative loop can hide the source. All five lenses already have a loop; a source untouched by its responders is the outlier.

**C. What determines the properties of factspace.** Forward, the innards decide the field completely. Backward, the field shows only a coarser summary of the innards, set by the form of the field (in physics: the shell theorem, multipole moments, sources that radiate nothing). The module's result is that limit for the pairing field. Prior work and the lenses agree that an outside responder learns more by disturbing the source than by watching it, which works only if the source responds: so C can be answered from inside the model only if B's answer is yes.

## Where this session's weighing stands (agent's, nothing adopted)

1. **His sentence "a cell can be highly excited and still not update its priors" rules out every law in which a place's state is a function of the present field alone.** Both strands reach this independently; every precedent carries the excitation as a second quantity beside the lasting state. So the state of expression at a place has at least two parts. This is a consequence of his words, not a choice; it can be proved as a short lemma and is the next Lean item.
2. **Back-action looks forced, not optional, by the approved text itself.** Lines 65 and 91 build the cone's accounted interior from the places of the cells ("its accounted part is fixed by the expressions through the self-duality of the reference cone"; the construction "does not give the interior independent contents"). If factspace's innards include that interior, expressionspace already acts back on the cone and only the law is open; if not, the text has two interiors and must say which generates the field. Entered as R-14 in `records/runs/20261110-reconciliation/REGISTER.md`; research continues on it before anything is put to him.
3. **Under a one-way field, "something has to determine the properties of the factspace" has no answer from expressionspace beyond the resultant.** With back-action, two innards that look the same from outside can give different histories, so the outside can come to know more. The test is a pair of theorems (the one-way one is proved; a back-action witness where look-alike innards part is next).
4. **Staleness can live in the field rather than in the place** (prior art: fields that carry old states). This bears on the stale-factspace work and has not been encoded.

## What remains open

The response law; the back-action law and its regime; the form of the field beyond the pairing one; whether factspace's innards are §2a's interior (R-14); whether the two-part state's fast part has any tie to activation (none assumed: L2 stays given from outside, W-055, W-082, W-083).

## Conduct

The scout's record (`prior-art.md`, "Conduct record (web)"): four publishers refused (PMC served a verification page; Royal Society, Company of Biologists, CORE refused); none was retried by any other route. Two sites were skipped on their robots files. One lapse: at about 16:40 CST one HEAD request went to doi.org before its robots file was checked; a check afterwards found none (404), so no rule was broken, but the check came after the request. The adviser read four works through a summarising fetch, some only in part; the rest second-hand or from memory, as listed in `lenses.md`. No experiment on data was run.
