# F-outside-032: report

## What this pack is

40 theory notes from `obelisk-v3/theory/acquisition` and `theory/dynamics`, copied from a "dynamism-readout" worktree. All AI-written. Dates named inside run from 2026-11-14 to 2026-11-25. All of that is before Nov 26, so take it with much salt. Many notes carry no date.

The folder is called "outside problems". Mostly these are the project's own math and engine problems. Outside work (maximum entropy, Barandes, Preisach, Petz metrics, dilation theory, Mori-Zwanzig) is used as background. I saw no claim that a named outside open problem was solved. IDs below drop the prefix F-outside-032-.

## The algorithm

No note states Obelisk as a procedure. No note says it was used to find a result. The stated methods are hand proofs, exact fractions, interval checkers, Lean, numerics and AI review passes.

The nearest things to a "how it runs":
- Declare A and a capacity, evolve, read D = L2 x (1 - L3) (040, 041).
- A cell predicts through its footprint and writes the error back through it (048).
- The state is a mean amplitude plus covariance (022). Memory is driven by its second moment (039).

## Main problems, results, status

**Reading cost (how much worse a two-port readout is than the best one).**
- Proved by hand: worst case is exactly 1 + eta^2 up to eta = 2√2, in any dimension (018). This is not in Lean.
- Above that it fails (009). The excess starts quadratically, coefficients 1/384 and 1/784 (011, 012).
- A ceiling near eta^2 + 2 is claimed by a trace argument. A stronger estimate is not established (010).
- The unrestricted proof does not certify an earlier proposed readout (017).
- Partial cases: maximal overlap (004), low overlap (013), three modes (016). The low-overlap note still calls higher dimensions unresolved. The unrestricted note covers them.

**Middle-factor cap.** Proved only up to g = 0.601. Part stays open (005, 007). A stronger form is false (006).

**Signs and memory.** A settled reading cannot see the coupling sign; two times can (014). A learned classifier gave no average gain once calibration was charged (015). Three-memory coupling is claimed proved (029, 030); a later rigorous read count replaces a sampled one (028). Hidden dimension rank(I - Q^2) (036). Geometry alone does not force memory (037).

**Apex A.** One external boundary number, never fitted (019, 020). No predictive advantage shown; a fixed change does reach a reading (060).

**Cone versus cylinder.** Cylinders with the same cells reproduce the cone's overlap matrix (025). The cone still matters through the metric, to leading order only (027).

**Other claimed theorems.** Harmonic blind spot (008), branch log-odds (021), query speedup (050), exponential law (052), information cells (054), boundary accessibility (044).

**Outside-data use.** On a Web of Science set, adaptive routing is reported at 51.4% against 42.6% and 46.4% (047). Plain word search kept higher recall. Not rechecked.

## Later corrections and retractions

- Closing the cone is not needed for speed (023).
- "Gradient profiles separate cone from cylinder" does not hold (024).
- "45 degrees is resolvable from data" is withdrawn (033, 034).
- "Stationary centering stabilizes both wells" was wrong (038).
- "Relational tests must use beyond-pairwise readings" was too broad (043).
- The amplitude mirror is not an operator on current modes (032).
- 45-degree legs alone give no acquisition edge (051).

## Fit and honest limits of the engine

The notes say the engine is a linear-Gaussian state-space model. It can only win on parsimony or transfer unless the memory layer is used (045). No valid real-data test existed yet (046). The constructs map to published methods (002, 003).

## Contradictions and tensions

- Several headers say "proved-theorem" while the body holds audit corrections or numeric-only parts (bridge note, 023, 024).
- Partial threshold notes read as open after the full proof exists (004, 013, 018).
- "Lean" coverage is algebra only in most places. It does not cover the analytic claims.

## Not read, not settled

I read all 4998 pack lines. I ran no checker or Lean, so every "proved" is the notes' own label. Cited files are not in this pack, including full-pair-ceiling.md, small-gap-ratio.md, DEAD_ENDS.md, canon and engine code.
