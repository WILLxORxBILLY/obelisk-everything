# J-extra-019 report

## What this pack is

Leftover passages that appear nowhere else. All line numbers 1-3322 were read.

- Lean header comments from obelisk-v6 (Fibonacci overlap, a hypothesis audit tool) and two contract files.
- A preprint PDF, "holonomy-cut", under William Miller's name, dated December 2026. Who wrote the text is not stated.
- `thinkers-2026-12-10/throughlines-17-thinkers.json`: most of the pack. AI readers map outside authors (Finster, Woit, Schreiber, Mannheim, Fields, Chaitin, Wolfram and others) onto Obelisk.
- An anonymous preprint on Wyner common information of noisy parity (v7-ship).

Nothing here is Billy typing. Only the thinkers file has a date (from its folder name).

## What it says the algorithm is

It gives no step-by-step Obelisk procedure: no loop, start condition or finish rule. It does describe the base the research builds on.

- Only order, plus and minus (001, 002).
- The interior is topological, the exterior may have dynamics, and the law of time is open (003).
- A swap of the two setpoint depths fixes exactly the boundary (004, 007).
- Ports: none inside, one on the boundary, two outside. Exterior ports are fixed by conjugation; interior ports are swapped (005, 006).
- Memory lives in the signs, not in a fusion rule (010).
- The cones fix null directions; a scale is left over (008).

## What it adds, changes or corrects

These are mostly proposals. The authors say none was proved in Lean (045).

- **Vacuous theorem warning.** The audit tool says `Games.CHSH.optimum_anticommute` has hypotheses that cannot be met over the rationals (015). Several thinker notes lean on it as an asset. This is the most concrete correction in the pack.
- Audit results marked "open-prop" or "open-data" are undecided (016).
- Proposed join of the two lanes: a reduced description that fails to close equals the seam cells beyond the window. Stated as the new theorem, not yet proved (011).
- Law of time: interior unitary, exterior heat-like (035). Other notes offer a "fourth option" (036).
- A = invariant: two different proposed definitions (039, 040).
- Missing: the 2-category with pentagonator and Drinfeld centre (025), Jacobson's step (026), the intermediate coupling at the boundary (027), the gap (S2) for n at least 5 (013, 014).
- Walk-backs inside the notes: level-2 Heisenberg does not select the sign (042); flat grid has no shell structure (043); tau = d is a choice (044).

## Holonomy-cut preprint

It claims Lean-verified circuit and group-holonomy bounds (019-021). It does not mention the Obelisk algorithm in the passages here. Nothing was rechecked.

One apparent error. Section 6.1 opens on an arbitrary triangular 2-complex and ends with a polynomial-time method for Q8 (022). Remark 6.4 and Table 2 say general 2-complex systems over Q8 are NP-complete (023). The method argument uses closed surfaces, so the claim likely holds only there.

A second, weaker point, from my reading of the extracted tables: the text says the surface-holonomy reductions avoid Classical.choice, but Table 4 appears to list choice for some of them. Column alignment is uncertain. No claim was filed for this.

The parity-wyner preprint says which parts Lean checks and which are only written (024).

## Contradictions

- Join 1 (kappa = 2/d^2 - 1): one note says no Temperley-Lieb module exists (028), one says it is closed in abstract form (029), one says the 1/d identity is still unproved (030). The second is a proposal, not compiled.
- Two CHSH ceilings (033, 034). They are not in conflict: one constrains both players, the other only Alice. Do not mix them.
- "Fifth view", "sixth view" and "sixth derivation" are numbered independently by different readers. The counts do not add up across notes.

## Files pointed to but not in this pack

OPEN.md, the Lean modules named throughout, `CHSHDefect`, the holonomy-cut Lean and Python files, and the readers' scratch scripts.

## What I did not settle

I did not check any mathematics or run anything. PDF text is garbled in places (for example "2r" means 2 to the r). One note mentions a fetched web page with text aimed at AI readers; the note says it was ignored, and it has no bearing here.
