# Brief: every method in Will's pasted text, explored for Obelisk

> **Tracker #163** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #163.

Agent-written 2026-11-11 by the worker Claude Code session on branch `claude/activation-l2-answer-0de6a4`. This session is not lead and adopts nothing. **Tracker: no issue yet**; the lead is asked to file it. Agents: write "tracker: pending" and do not stop on it.

## Whose word started it

Will pasted a long text of outside-assistant answers (methods attributed to one quantitative fund; newer directions; phase shifts and field principles) and typed in this session (not yet in the ledger):

> don't derail your current research track. but just note that i want EVERY LAST THING FROM THE ABOVE TO BE CONSIDERED AND EXPLORED THOROUGHLY for obelisk. you must not dismiss or forget this.

The full list of items is `QUEUE.md` in this folder. Read it. It groups the items into eight sweeps; your prompt names yours.

## What Obelisk is, in the few lines you need

A formal geometric theory. A right cone of unit height with 45° sides and a top point A. Outside it, a lattice of fixed places ("cells"; nothing moves). At each place sits an amount of "expression" that can change. Each place sends toward the cone's surface along two straight arms (straight down, straight across). At each patch of the surface what arrives is either sent back or taken in, and what is taken in changes the inside. Read these, all agent-written candidates with Lean proofs under stated assumptions, nothing adopted: `git show "claude/session-e13cf057-20261111:theory/conjectures/<name>.md"` for C-040-the-surface-ledger, C-041-the-cast, C-042-the-medium, C-043-waves-on-the-lattice, C-044-the-loop, C-045-the-interiors-store, C-046-expression-on-fixed-places, C-047-what-the-outside-can-learn-of-the-inside (quote the ref exactly like that; record the commit with `git rev-parse claude/session-e13cf057-20261111`). Also this session's earlier findings, for what is already known: `records/runs/20261111-surface-questions/FINDINGS.md`, `records/runs/20261111-surface-questions/interactions.md`, `records/runs/20261111-placement-methods/FINDINGS.md`.

## What is wanted for each item in your group

1. **What the method is.** Its objects, its assumptions, its main theorems or guarantees, and its known failure modes. From sources read in this run.
2. **What it would need from an application of the theory.** What kind of record goes in (amounts at fixed places over time; links; sequences of events), and whether the theory's own objects can supply it.
3. **Where it meets what is already on file.** For each of C-040 to C-047 that it touches: SAME, SPECIAL CASE, RELATED or NOT, with the relabelling and what differs. Look for places where the method would give something the records do not yet have (a new invariant, a test, a theorem that sharpens a record), and for places where it contradicts or undercuts a record.
4. **What it cannot give**, and what it leaves free or sets by convention.
5. **One or more predictions that could fail** on real records, stated so an application could run them. Nothing is to be run and no data fetched.
6. **Where the mapping breaks**, plainly. Include what in the pasted text's description of the method is wrong, loose or unsupported, if anything.

Be thorough: Will's direction is that nothing here is dismissed. If an item looks like a poor fit, say exactly why and what would have to be true for it to fit; do not drop it.

## Limits (binding)

- **Nothing is read as activation or given as its measure.** Activation is settled by Will and its measurement is not part of this work. "Activation" in the literature (units firing, switching on) is not his activation.
- **No meaning for the items he holds:** the third reading (L3), its product with activation, the room around the cone, the density line, the "approached but never reached" hypothesis.
- **No law of change is put to him as a choice.** Recommend no method and no law. Report what each does and what would test it.
- **Nothing is built on a pairing or an angle between points taken from A** (ruled out, W-091). A distance between two places is a quantity only.
- **A cell is a fixed place** (W-090). Methods about moving units are restated as changes of amount at fixed places, or marked as resting on motion.
- **Nothing in the theory requires a human or financial domain** (W-083). This is research on mathematics for the theory. It is not advice on trading or investment; make no claim about any market, and do not evaluate whether any method makes money. The pasted text's statements about what one fund used come from blogs and question-and-answer sites and are unverified; treat them as leads to the mathematics only.
- The approved text: "Reliable extraction alone does not establish coordinates." Another system is never said to be Obelisk, and a result elsewhere is not evidence about the theory.

## How to search and read (binding)

- **Search through Will's Emergent Mind API**, with the script `records/runs/20261111-placement-methods/em_search.py`, exactly as your prompt shows. The key is in a file outside the repository: never print, cat, copy or echo it, and never put it in any file or message. Each query is one request against his monthly allowance: keep to the cap in your prompt, batch several queries per call, and list every query you ran in your output. Queries are generic scientific phrases with nothing about this project, its owner, its vocabulary or its files, and nothing about any fund or trading.
- The index is arXiv only. Classic sources outside arXiv are cited only through an opened source that restates them; say so.
- The API results carry titles and abstracts, saved as JSON in your scratch folder: read those first. Then open the most important papers at arxiv.org/abs/<id> or an HTML rendering, not as PDF where avoidable (count any PDF you could not avoid).
- **Before every request to an arXiv host** (arxiv.org, ar5iv hosts, export.arxiv.org) run the shared gate and wait for it: `python3 records/runs/20261111-structure-methods/arxiv_gate.py "/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/arxiv-gate"`. Eight sweeps share it, so that together they keep arXiv's 15-second spacing. One request per grant; never in parallel. Read a host's robots file before your first request to it (through the gate for arXiv hosts). A refusal is final; never try another route to the same document. Follow `.claude/agents/skyfire.md` on web conduct.
- Your fetch tool returns a summary of a page, not raw text. Mark each source's depth of reading honestly: ABSTRACT (from the API result), ABSTRACT PAGE, PART (sections named), FULL. Do not give author names, page numbers or equation numbers from memory; if you must, mark them "recalled".
- No downloads of corpora, no sign-ins, no spending, no installs. No experiments on data.
- No commits. Write only the one file named in your prompt. No edits to theory text, approvals, the claims list, `CLAUDE.md`, `.claude/agents/`, the ledger, `STATUS.md` or the tracker. Do not open other sessions' folders.

## Rules of evidence

For every source: arXiv number and title, depth of reading, the locator read, what it says in your own words with its hypotheses (at most one short quotation under 15 words per source), then the mapping, then where it breaks. Keep apart what the source says, how it maps, and your judgment; mark every judgment as yours.

## Output

One file per sweep, `records/runs/20261111-structure-methods/sweep-<n>-<name>.md`, agent-written, "tracker: pending", the commit read, one section per item in your group following points 1 to 6 above, then: queries run and how many of your cap; the allowance the script printed after your last call; what was not covered; refusals; PDFs; any lapse in conduct. End your report with the findings most worth the owner's attention, anything that undercuts a record, and `STATUS: done | done, not run: <what> | blocked: <on what>`.
