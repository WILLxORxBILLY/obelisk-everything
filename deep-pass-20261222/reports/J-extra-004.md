# Report on pack J-extra-004

## What this pack is

About 100 passages pulled from files that appear nowhere else. They come from `3-studies/computation` (Lean files for "pnp-cycle7", "cycle8", "cycle9") and `3-studies/exchange-and-witnesses` (Lean docstrings, PDFs, HTML pages, zip contents). Dates: the zip contents are marked 2026-12-11 to 2026-12-13. The PDFs say "12 December 2026" or "11–18 December 2026". The computation files and some PDFs have no date (archive-date n/a). All text is AI-written. Nothing in the pack is typed by Billy. I tagged every claim `ai`.

## What it says Obelisk is

There is no step-by-step algorithm in this pack. No loop, start condition or finish condition. What it holds is a set of theorems around one idea.

- **Otherness** is a relation D between marks. It is symmetric, has zero on the diagonal, and has at least one positive pair (047). The text says this is a formal reading, not a unique ontology.
- **The recovery rule** is the one tool used everywhere. A target can be decoded from a record exactly when the target is constant on each fibre of the record (034, 041, 048). The minimum extra labels needed equals the largest number of different answers inside one fibre (049). Cycle 7, 8 and the later Lean docstrings all call this `Obelisk.recovery_iff_constant_on_fibres` (006, 011, 015).
- **Charge** is derived from comparing two distinctions. The three relations (identical, overlapping, disjoint) give exactly the four v6 charges (025). They form the Klein four-group (026). Otherness is the pairing B = ad xor bc (027). Fusion is Pauli-type multiplication up to sign (028).
- **Composition** of otherness takes three inputs. Fixing the third gives binary composition (022). The Thresholds note gives an exact test for when a unique row represents a pair's disagreement: every edge has L < 2 (019). It says bare otherness does not impose this (020).
- **Cone:** counting unequal pairs of the four rules gives a Lorentzian form with no prior cone or clock (029).
- **Memory:** a record must keep apart exactly those histories whose futures differ. The Window Memory Theorem (053) and Last Change Theorem (054) are the newest memory statements.

Is anything run? Machine.lean describes a finite program of exchanges (059). The Thresholds note says a check script exists (not in this pack). Nothing in the pack shows output.

## What it adds, changes or corrects

Latest material: the 11–18 December session syntheses and the 12 December notes. They are much more careful than the cycle files.

- Cycles 7 to 9 (computation folder) claim lower bounds on circuit cost, built "through Obelisk's force logic" (001, 003, 004, 014). They claim zero `sorry` and a kernel check. I could not check any of it. 005 and 010 show the self-praise ("first-ever", "breaking the n-gate barrier").
- The P versus NP link is conditional. It needs a superpolynomial bound that the files do not prove (012).
- The cycle files record failed routes by name: dead routes C5 to C8 (009, 016, 017). C8 gives an "honest ceiling" of about 2.409n.
- The session notes add corrections. "What clock" and "what cells" removed assumed time and cell structure (050). A definition does not make a thing exist (051).
- Gravity does not follow from otherness. Two motions share all scores and launch data but differ in relative acceleration (030, 031). The Gravity Identity is conditional (057), and a counterexample exists (058).
- The Four-Role Contradiction shows that asking one operation to both identify and create a participant fails (042). The text calls it conditional (043).
- The newest foundational statement: inequality identifies the participants of a pair but does not make the result an independent participant (040). Open question: which distinctions a world must preserve (056, 038).

## Contradictions and tensions

- Cycle 7 to 9 say "breakthrough" and "kernel-verified". The December notes say earlier proofs "retain their original hypotheses", were "not rerun" (037), and that new results have a written proof only (036, 053).
- The session text says the number 18 appears twice for different objects, and four classical states, four quantum dimensions and four vertices are not identified (046).
- 023 (one-eighth bound) is a written proof, not Lean, while 019 and 021 are marked Lean verified.

## Missing pieces

- The `# governor` PDF, 219 pages (002).
- `UnifiedComplexityDuality.lean`, the Cycle 2 file and the ArkenOS dependency (013).
- Midpoint.lean and Access.noFresh (045, 042).
- The check script, expected logs, `second.py`, `kernel.py` for the Thresholds package (019, 024).
- The Obelisk modules `ForceDictionary`, `V8`, `PanelCost` and so on (001).
- Several Lean "Index" and HTML files are only fragments. Context can be missing.

## What I did not read

- `earlier/composition-cost/tmp/preview.html` (lines about 5598 to 7656): stylesheet code. I only searched it for prose and found none.
- The Lean docstring fragments (about 60 short files, mostly in `Obelisk-Return-Count`, `change-question`, `Obelisk-Reversibility`, `Obelisk-Public-Prediction`) and the dense math in `Parity.html`, `Switches.html` and `order-rank/Index.html`. I read them once and did not work through the proofs.
- I did not check any proof, count or quote against Lean. I verified that every quoted passage exists in the pack on a single line.
