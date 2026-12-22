# Brief: a desk-only proposal for external activation measurement (tracker #108)

**Owner:** Optimus (arkenOS). **Reviewer:** starscream (Claude side), never the owner. **Branch:** `arkenos/issue-108-activation-scope`, already created from the head branch at the commit that adds this brief. **Run folder:** this folder, `records/runs/20261030-activation-measurement-scope/`. **Authority:** Will, 2026-10-30 (ruling W-081): "I've approved Optimus to own a short desk-only proposal for external activation measurement: meaning and boundaries, candidate evidence sources, and cheap rejection checks. No experiments, formula adoption, theory changes or private-source imports."

## The question

What would count as a justified way to obtain a system's activation (L2, how active the system is) from outside the cells, so that Obelisk can receive that value as an input? Will's standing words: "Focusing on measuring L2 is a research priority: finding a justified way to obtain activation. Obelisk then receives that value from outside; the theory itself does not calculate it from the cells. This approves no particular measurement method, way of combining cell values, or new equation." (W-077); "Keep it given from outside" (W-055); "activation is what L2 is measuring." (W-019); "L2 is a degree" (W-027).

## Deliverable (one file, `PROPOSAL.md`, short: aim for under 2,500 words)

1. **Meaning and boundaries.** What "activation" must and must not mean for this purpose, from the rulings above and the theory text (`theory/CURRENT-POSITION.md`, `theory/THEORY.md`), quoting the lines. What an external measurement must deliver (a degree, per window; supplied, not computed from cells) and what it must not do (compute L2 from cell positions; assume a relation between activation and shape: "activation's relation to shape is unspecified", CLAUDE.md standing facts).
2. **Candidate evidence sources.** Kinds of outside evidence that could stand for a system's activation, each with what it would actually measure, what it would not, and where its use would need Will's word. Public sources only; cite each; no downloads, sign-ups or spending.
3. **Cheap rejection checks.** For each candidate, the cheapest desk check that could show it is not measuring activation (CLAUDE.md, "What the head may decide alone": the cheapest killing test before building). Stated, not run.
4. **One plain question for Will** with the owner's pick, in his plain-words rule (CLAUDE.md principle 4): no labels he did not coin.

Also write `predictions.md` before drafting: what you expect the proposal to conclude, so the review can compare.

## Boundaries (binding)

- Desk only: no experiments, no runs, no code, no measurement, no model calls beyond your own drafting.
- No formula or method adopted, proposed as adopted, or written into any theory file. Nothing in `theory/` changes.
- No private-source imports: nothing from `theory/sources/`, `records/WILLS-WORDS.md`, the notes vault, transcripts or the arkenOS app data into this folder, the successor, or any remote. Nothing pushed anywhere.
- Do not touch `main` (a guard refuses direct commits), the tracker (the head owns it), or any other run folder. Commit only on your branch, only this folder.
- The Claude head will not scope the same question in parallel while this issue is open.
- Python, if you need it for reading: set `PYTHONPATH=package/src`, since your lab environment imports the package from the main checkout.

## Done when

`PROPOSAL.md` and `predictions.md` committed on the branch; the head has starscream review it; errata applied; the result put to Will; merged only on his word. Cite tracker #108 in every file and commit. End your report with one status line for the head to record.
