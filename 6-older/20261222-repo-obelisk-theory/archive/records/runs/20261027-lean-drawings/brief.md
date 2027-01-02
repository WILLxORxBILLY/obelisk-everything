# Brief (tracker #42)

```text
tracker: #42      owner: alpha-trion      reviewer: (named by the lead; not the owner)
worktree: /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 0ddb202)
run folder: records/runs/20261027-lean-drawings/
```

Brief as received from the lead (verbatim):

> tracker #42. Worktree /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 0ddb202). Read CLAUDE.md first. Do not commit, do not write the tracker, do not edit CLAUDE.md or .claude/agents/. Write only to theory/proofs/lean/ (your new module and its check file; if you append to WeekFacts.lean you are its only writer) and to records/runs/20261027-lean-drawings/ (brief.md with this brief, RESULTS.md, build logs). Nothing else: no THEORY.md, no CLAIMS.jsonl, no claim-map (the head registers afterwards).
>
> Question: WeekFacts.lean §7 (lines ~520-625) states NeverRaises / ContainsTargets / NeighbourSeparates in general form over a drawing W, an admissibility predicate and a target map, proves neverRaises_iff_containsTargets and straightDown_iff_vertical, and proves sweep_neverRaises_down. Nothing is proved there for the tent (shadow) or the sector. Deliver: (1) for the tent and the sector, the straight-down instance NeverRaises X (· ∈ slab) downTargets, proved, or refuted with an explicit counterexample point and a Lean proof of the failure (¬ ...) where feasible; (2) the #31 T3 equivalences (records/runs/20261026-lean-proofs/PACKET.md: 'never raises the gap' equivalent to its containment form for tent, sector and sweep) instantiated in Lean for the drawings WeekFacts already defines, using §7's general theorem where it applies; (3) anything else from #31's 'computed, not proved' list that falls out cheaply. Keep the general statements untouched; add instances only. No sorry, no admit, no axiom; kernel axioms beyond propext, Classical.choice, Quot.sound are a failure.
>
> Build: export PATH="$HOME/.elan/bin:$PATH"; cd theory/proofs/lean; lake build Obelisk.WeekFacts (and your module); lake env lean check/<YourModule>Axioms.lean, modelled on check/WeekFactsAxioms.lean. Keep logs in the run folder. The lean-lsp tools are available to you if useful.
>
> RESULTS.md: for each fact, its plain-words statement, the Lean name, proved/refuted/not attempted, and what the result means in Will's picture (the tent casts a straight tent down to the cone; the sector keeps the region within the cell's own distance from the top point; the sweep hangs copies of the cone from every point between top and cell). Keep apart: what is proved in Lean, what is only argued, what is Will's ruling (none here). Cite tracker #42 in every file. End your report with one status line: FINISHED: <what built, what proved, what refuted, what not run>.
