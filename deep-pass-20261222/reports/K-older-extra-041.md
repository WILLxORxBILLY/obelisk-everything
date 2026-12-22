# K-older-extra-041

## What this pack is, and its dates

Files from `obelisk-v3/lab`. Most of the text (about 1,450 of 1,610 lines) is saved Wikipedia source for Pluto, the solar system, New Horizons and Ceres, plus talk pages. It dates from 2006, 2007 and 2015. It is input data for one experiment and says nothing about Obelisk.

The rest is short: the experiment's manifests, reading rules (`clauses.jsonl`), model and replay text, and notes from three other lab runs. All of it is AI-written. The only dates on Obelisk material are 2026-11-27 (001) and fixes dated 2026-12-05 (030-032, 034-035). The other items are undated, and most may be older. Take them with that in mind.

## What it says the algorithm is and how it works

No full statement of Obelisk appears. Pieces only:

- A fixed reference sentence A ("Pluto is ninth"). The sentence stays put. Only each record's relation to it changes (010).
- Each admitted observation becomes one target. Its value and variance are chosen by the model, not measured from anyone's belief (008).
- One step is an internal evolution by one tick, then conditioning on the record (011). Ticks count observations, not calendar time. Gaps over seven days restart from the prior (007, 009).
- Coordinates are h, u = r/(1-h) and theta (005). This looks like a cone. The word "cone" appears in a sibling run: "14 learned cone cells" (028).
- Alpha is declared before the data and never fitted (006).
- With no declared A, an atom has no coordinates and no colour and cannot be placed (025, 026).

## What it adds: the reading discipline

This is the most useful part for the record test. It is my reading that it is an early form of it; the pack does not use that name.

- Keep the source's exact commitment. Losing planet status is not an explicit denial of "ninth" (014). "Not a planet" contradicts part of A but is not coded as denial (017). Conditionals stay conditionals (018). Past classification is not present assertion (016).
- Do not count one thing twice. Nested reports are grouped (019). One sentence gives one denial (021). One participant is not an independent count (020).
- Missing is not zero (022-024).
- Records trace back to raw bytes and hashes (002-004).

## Results, and corrections

- WOS test with DPL: leaf accuracy 51.8% to 56.5% is claimed (029). The seam comparison is not paired (029). The routing exclusion does not measure saved work (030). The covariance-sharing counter does not show sharing across steps (031).
- "Quantum ontology" test: adaptive 51.4% against several baselines is claimed (032).
- A retraction: the "70.7% skipped / 91.9% fewer tokens / 12.4x" claim was an artifact (033). Plain grep's top three would keep 87.3% at about the same token cost, against 64.3% for the routed method; the file says this is inferred, not run (034). The seal was rewritten after scoring (035).

These numbers were not rechecked. I did not run anything.

## Contradictions

None inside the Obelisk files. The Pluto talk pages argue among themselves, which is just data.

## Not read, or not settled

- I read all 1,610 lines. The Wikipedia text was read quickly and yields no claims.
- The pack holds only extracted strings. Code, `README.md`, `START.md`, `protocol.md`, `FIELD-GUIDE.md`, `passages_source.py` and `reviews/20261203-repository-assessment.md` are named but not in it. So I cannot say what "Endogenous H A evolution", "native footprints" or the alpha/p/q link mean.
- Whether these runs execute is not shown.
