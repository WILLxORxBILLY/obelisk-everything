# Review: nLab prior-art scan (tracker #14)

```text
reviewer: starscream
date: 2026-10-26
reviewed: branch claude/nlab-prior-art at 1eb30aa, records/runs/20261022-nlab-prior-art/
  (brief.md, RESULTS.md, proposed-references.md, pages.jsonl, tracker-issues.md)
owner: skyfire    tracker: #14
status: review only. Nothing here adopts, selects or ratifies anything.
```

**Verdict: pass with changes.** The sourcing is clean: all 33 pins check out and every nLab quote is in the pinned text. Four statements in the Maps-to and Judgment layers need correcting before merge. One is wrong as mathematics (the sector claim, which is also the scan's headline Q1 finding). One contradicts the scan's own caveat and the evidence report. Two overstate what Will ruled or what a "no" from him would do.

## Required errata

**F1. §1.2 Judgment, §1.9 and the Q1 summary: the sector is not "star-shaped about A only", and the tracker #10 property is not star-shapedness about K.**
- **What is wrong about the sector.** Sec(p) is cone(K ∪ {p}) ∩ Ball(A, ‖p−A‖) ∩ slab. Each of these three sets is convex, so their intersection is convex. That makes Sec(p) star-shaped about every point it contains, including the points of K that lie in it. K ∪ Sec(p) is star-shaped about every point x of K within distance ‖p−A‖ of A: such an x lies in both K and Sec(p), and both sets are convex. Numerically it is also star-shaped about the axis point at distance 0.5 from A. It fails at B (see "What I reproduced").
- **What the derivation needs.** The §1.2 derivation itself is sound, and the "sufficient, not shown necessary" caveat is honest. But the condition it uses is heredity plus W(p) ⊇ p ⋆ K: every segment from the cell to the cone lies in the cell's region. That is weaker than star-shapedness about each point of K, which is what the summary states.
- **Deliberately bad input.** The summary's wording, with heredity dropped, admits a bad rule. Take W(p) = conv(K ∪ Ball(p, r(p))) ∩ slab, where r grows as p approaches K. Each W(p) is convex, so it is star-shaped about every point of K. Yet moving a cell straight toward K enlarges its ball, and the gap rises.
- **Fix.** Restate the finding as follows. Shadow and Minkowski are hereditary, and each cell's region contains the join p ⋆ K. The sector's region does not contain p ⋆ K: in the tracker #10 example the midpoint q is not in Sec(p). Delete "star-shaped about A only" and "not a star domain about the points of K". Carry the same wording into proposed reference 88.

**F2. §3.1 Judgment, §3.2 Judgment and the Q3 summary: "the averaging is canonical and the weights are the declared structure" overstates.**
- **Contradicted by the scan itself.** §3.2's own last sentence says the monad laws do not force linear averaging: any recalibration φ of [0,1] gives another algebra.
- **Contradicted by the evidence report.** Its Theorem 3 leaves φ free. Its Theorem 4, the plain ratio that §3.1 cites as agreement, needs the extra axiom (L), additivity of the active amount.
- **The "needs an extensive weighting" step.** §3.1 says a degree for a mixed configuration "needs ... an extensive weighting". That holds only under the evidence report's continuity and strict-monotonicity axioms. The report itself (§2, Max row; §6) records that max and min are computed aggregations with no weights. They satisfy reflexivity and nesting and fail only (C) and (M⁺).
- **Fix.** Say that, under the evidence report's axioms, a declared aggregation must fix the weighting ν and also either φ or (L). Say that without those axioms, unweighted computed rules also exist. Update proposed reference 93's "needs an added extensive weighting" to match.

**F3. §1.6 Judgment: "Will rejected a closure that does not preserve unions" restates Will's ruling more broadly than he gave it.**
- **What Will ruled.** In D16, Will answered "no i don't believe so" to whether two cells on opposite sides should count the space between them as gap. TC-020 records only that the hull is dropped as a candidate.
- **The problem.** The bridge is the hull's failure of union preservation, so the nLab mapping is fine. But the sentence turns a ruling about one rule into a rule about a whole class. That could later be used to exclude other rules on Will's authority.
- **Fix.** Write: "D16 dropped the hull because it counts the bridge; in nLab terms the bridge is exactly the hull's failure of Cl(A ∪ B) = Cl(A) ∪ Cl(B)."

**F4. §2.1 Judgment and the Q2 summary: a "no" to D2 does not make the drawing rule "no longer a closure operation" or "remove the closure-operator frame".**
- **The logical error.** D2 asks whether the envelope must contain every cell. "No" means extensivity is no longer required. It does not mean the rule fails it.
- **The four candidates are unaffected.** Shadow, sector, Minkowski and fin each contain every cell, since p ∈ W(p) for all four. They remain closure operations whatever D2's answer.
- **What actually changes.** The admissible field would widen to rules that are not extensive. The Moore and Alexandroff characterizations would not cover those new rules.
- **Why it matters.** As written, the sentence could bias Will's open D2 answer. Restate it as above.

## Advisories

**A1.** In the Q1 summary, "The geometric join p ⋆ K names shadow's per-cell region exactly" drops a caveat that §1.3 itself states. nLab's join is topological and assumes general position. A cell outside a solid K is not in general position, because the segments overlap. Carry the caveat into the summary, or drop "exactly".

**A2.** §1.6 notes that S(∅) = K. Union rules are therefore Alexandroff-type closures relative to K, not Alexandroff closures in the page's sense. §1.7 and the summary state the correspondence without this caveat; add it there.

**A3.** In §3.3, use the page's own term: a computed L2 makes the forgetful functor "forget nothing", meaning it is an equivalence. "One-to-one on objects" is not the page's criterion.

**A4.** In §5.2, "It shows the interim reading is a recognised construction, not an ad hoc choice" leans toward the interim D8 position on prior-art grounds. The Ran space is a topologized space of nonempty finite subsets. The interim reading only takes the image set, so the Ran space is a home for that reading, not a vindication of it. Note also that the Ran space excludes the empty configuration. A related point for §6.2: the vanishing-label construction is built on Conf, which consists of pairwise-distinct points.

**A5.** Quote fidelity. Every quote checks against the source, but some silent normalizations should either be stated in "How this was done" or reverted:
- nLab's double quotes become single quotes.
- Bold is dropped in descent: the page has "**descent theory** studies".
- §3.1 shortens "$[X,R]_{\mathbf{H}}$" to "$[X,R]$" inside quotation marks.
- §6.3's Says layer contains skyfire's inference "so zero-weight points are outside the support". The page's own words, "finitely-[[support|supported]] probability measures" (§ Definition), could be quoted instead.

**A6.** In pages.jsonl, convex+space is tagged "Q1;Q3" with bears true, while RESULTS §1.8 says it is not load-bearing for Q1. Tag it "Q3", or note this.

**A7.** The Q1 field is dated 2026-10-22 (shadow, sector, Minkowski, fin). Later candidates, including the tent (Will's stated preference, not a selection), are not covered. At merge, do not cite the Q1 summary as covering the present field.

**A8.** Proposed references.
- Each of the 16 entries (86 to 101) is warranted by a RESULTS section and is marked "substantive source" or "bibliographic route" consistently with the judgments.
- The format matches theory/REFERENCES.md.
- 85 is still the last entry on main, and no other local branch proposes source-86.
- Merging this branch changes no theory file: the diff touches only the run folder.
- Before any later references step, apply F1 to entry 88 and F2 to entry 93.

## What I reproduced

- **Pins (33 of 33).** I fetched every revision URL in pages.jsonl. Each resolves, and its "Revision on" date and time equal the ones RESULTS.md and pages.jsonl give. Each page's live "Last revised" equals the pinned timestamp, so the live Source text is the pinned revision's text.
  - Convex cone has a single revision, and its Cite view names Revision 1.
  - Every URL in RESULTS.md and proposed-references.md appears in pages.jsonl, with the same revision and date.
- **Quotes (103 fragments).** I extracted every quoted fragment from the Says lines and the "consulted" entries and searched for it in the page source. All are present, after normalizing quote marks, bold and line breaks. The only alterations are those listed in A5.
- **Locators (24 spot-checked).** All sit under the section headings RESULTS names.
- **Redirects and "not found".** The redirects for star-shaped, convex hull, Alexandroff space, symmetric product and extensive quantity are as stated. Minkowski sum, conical hull, agent, sheaf condition, gluing and topological cone return 404.
- **Tracker #10 numbers, from the evidence report's closed forms.** Shadow gap 0.02854 → 0.00624; sector gap 0.001185 → 0.002220. ρ_p = 0.2795, ρ_q = 0.8409, q ∉ K, q ∉ Sec(p), q ∈ Minkowski W(p).
- **Sector convexity (F1).** I checked 20,000 random segments in Sec(p) and found no violations, which agrees with the proof.
- **Star-shapedness of K ∪ Sec(p) (F1).** Against 20,000 sampled segments each: no violations about A, about the axis points at distances 0.1 and 0.5, or about (0.05, 0, 0.85). About B = (1, 0, 0) there were 599 violations.
- **Mathematics checked by hand:**
  - §1.2: the shadow (union-of-segments) and Minkowski containment steps. The slab membership of q follows from the slab's convexity; RESULTS leaves this step implicit.
  - §1.5: positive scaling follows from the page's definition (take x = y).
  - §1.6: union rules preserve unions, and the hull does not.
  - §1.7: the preorder list matches FINDINGS §11.4's ADom.
  - §2.1: A6 is extensivity.
  - §3.2: the unit law corresponds to (N) and the action law to (D); the φ-recalibration remark is correct.
  - §6.3: 0·δ_x = 0.
- **Git.** The branch diff adds only the five run-folder files. It merges cleanly with main. tmp/land-nlab-prior-art has identical run-folder content.

Scripts are in this scratchpad's scripts/ folder: fetch.py, quotes.py, sector.py.

## Not checked

- Whether nLab holds relevant material under other names. I did not repeat skyfire's site searches, only the direct page names above.
- The rendered revision views word by word. The rendered pinned and live pages differ only in page furniture and link rendering.
- The fin rule against F1's condition, and the tent.
- The evidence report's own theorems. I used them as stated, beyond the closed-form gaps.
- Whether the gap statement in tracker #10 needs heredity, so whether the sufficient condition is also necessary.
- Every quote's surrounding context, beyond the spot-checks.
- Anything outside the nLab.
