# Brief: a straight-line test separating the shadow and sector rules

**Tracker:** issue #10 (feeds decision #8, the drawing rule). **Owner:** lead. **Reviewer:** starscream.

## Question

Decision #8 (TC-020 D6) leaves the drawing rule unselected between shadow, sector, Minkowski and the fin family, and S54 forbids choosing one on its own merits. What is needed is a plain-language property that Will can say yes or no to, on which the candidates give *opposite signs* of the gap change.

Will put a bounded version of this to an outside research agent (Perplexity, Academic mode, 2026-10-22), with no repository access:

> Unit cone, apex A at height 1, base radius 1, 45° sides. A point p outside the cone, below height 1, adds a region; total gap = volume of (cone plus all added regions) minus cone volume. Rule 1 ("shadow"): p adds the convex hull of the cone and p. Rule 2 ("sector"): p adds every point whose direction from A lies between the cone and p, and whose distance from A is at most p's distance. Find the simplest plain-language property that one rule satisfies and the other violates. Prove it, and give a two-point example where the two rules disagree on whether the gap grew or shrank.

## Scope

- Verify the external answer against the repo's own rules (`package/src/obelisk/polar.py`: closed forms, quadrature, Monte Carlo) at main `87ee839`.
- Place the property against what the evidence file already proves (`records/runs/20261022-what-occupies/evidence/envelope-rules-characterization.md` §2–4), including whether Minkowski and the fin family satisfy it.
- State the resulting yes/no question for Will in geometric before/after terms.

## Boundaries

No theory file, carrier, or Lean change. No rule is selected here; the output is decision support for #8. The external text is evidence, not a source of definitions (CLAUDE.md principle 2).

## Inputs

- `external/perplexity-report.md` and `external/images/` — the external agent's report, copied verbatim from Will's upload.
- `theory/changes/TC-020-cells-are-the-fundamental-units.md` — the rulings that frame the choice.
- `records/runs/20261022-what-occupies/FINDINGS.md` §10–§12.

## Deliverable

`verify.py`, `verify-output.txt`, `RESULTS.md`, and starscream's `review.md`, in this folder.
