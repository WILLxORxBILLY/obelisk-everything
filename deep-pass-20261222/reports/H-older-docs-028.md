# H-older-docs-028

## What this pack is
Documents from obelisk-v3 and obelisk-v4. v3 part: two design-review research notes (Nov 25), referee reports and audits (Nov 22 to Dec 3, some later edits dated Dec 5), and theory files. v4 part: README, TAGS, the locked "invariants floor" and software principles (Dec 8-9). Every claim is labelled `ai`. Will's words appear only as quoted inside AI documents. Most v3 material is narrow mathematics about measurement cost, not the algorithm.

## What it says the algorithm is
The latest statement in this pack is v4 (Dec 8-9). It was parked on Dec 9 for v6 (022).
- The unit is an expression (024, 025). Its agent is a human-LLM dyad, or either, or neither (026).
- In the floor, an expression is private state plus two maps, act and upd (007, 015). Composing keeps both states separate, by construction (008).
- Premises: expressions compete and compose, several drivers act, and clock time is not primary (009).
- Decay is quiescence, not deletion (010). Leftover loop mismatch is where adaptation can fire (011).
- Four quantities per sector: Mismatch, Flux, Constraint, Slack (012, 013).
- Procedure, as software principles: no tournament loop (016). Spend compute only where there is mismatch (017). Raw germs probe ports with multi-step sequences (021). Promote only when a checkable constraint step locks in (018). Expressions cannot read the system's probes (020). Differing paths are kept as obstructions, never erased (006).
- From the conceptual side: one meeting is one Markov step (027). Meetings are gated by a shared tag (032). A candidate grading rule is that both predict something neither knows (028).

No start condition or finishing condition is stated.

## Origins of December ideas
- **Charge.** A 2x2 alternating block with invisible row and column totals carries "charge" 4m (001). Spanning and the (n-1)(n-2)/2 count are credited to v6 (002). A Nov 22 referee had rejected that count as undefined and unsourced (003). It was dropped, then came back.
- **Force (my reading).** Nonzero loop holonomy cannot be explained by point potentials (004). Agreement between paths is blind to shared bias (005).
- **Otherness.** Only one trace: `other_share1 = 0` as a partner reflection (037). It is listed third among ways past the ceiling. The audit note rules out only routes 1 and 2.
- **Cone.** Several limits. No 3D isometry and no automatic advantage (034). A cylinder with the same cells reproduces the overlaps (035). Finite-energy constructions cannot see the apex (036).
- **Memory.** Retention needs an explicit variable z; a linear interior only fades (044).
- **Language.** Twelve tag words with no tests (033). Plasticity, ingress and egress named as missing words (031). Nothing on `.obl`.
- **Record test.** Not found in this pack.

## Changes and corrections
- "Proved" and "rulings" are retired as labels (023).
- The One Rule (no movement without a tag change) was replaced by the constraint step on Dec 8, because the tags are un-specced (019).
- v2's bit fold is interval XOR, not the mirror swap (039). Height-centroid and KL figures fixed (040).
- The fourth-corner reflection does not imply the interior field is written or equivalent (041). Coupling still needs an operator, boundary condition, readout and more (042). In the candidate replay the apex term is about 1% of one reading (043).
- Engine states are classical light (045). Complement recovery is textbook (046). A retrieval claim over grep was retracted (047). Certificates are against a coarse model only (048).
- A 340,685-read guarantee was only extrapolation (049). Later the same day an interval checker gave 337,496 sufficient reads for a narrower fixture.
- A certified wrapper could skip its observations (050). On Dec 3 published main still had this; only a local copy had the guard.

## Empirical results that bear on "does it run"
- Pluto: admitting one passage changes the modelled field, not public belief (054). Prior state changed no blind-reading labels (051).
- A hysteretic-relation test lost to Kalman and echo-state rivals (052).

## Contradictions
- v4 retires "proved", yet v3 theory files still carry `proved-theorem` status.
- Will is quoted saying there are no rulings or rules (025); v3 runs on numbered rulings.
- v4 keeps two floors (v1, v2) and says which governs is open.
- v3 marks several quartic results proved while noting they have no independent audit.

## Open in the pack
What a meeting is and changes (029). Who or what judges (030). Whether a meeting awards or removes a tag, and what it is scored against (053). A Nov 25 review advised against encoding status in folder paths (055).

## What I did not read or could not settle
I read all 2,898 pack lines. Repeated paragraphs removed by the pack were not seen. I checked quotes and line numbers against source files, but ran no code and re-checked no proof. Linked files (v6, transcripts, checkers) are outside this pack.
