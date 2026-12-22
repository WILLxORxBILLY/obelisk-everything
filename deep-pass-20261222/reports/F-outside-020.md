# Report on pack F-outside-020

## What this pack is
About 50 working notes from the folder `4-outside-problems`, copy `20261222-repo-obelisk-research-20261220`. They sit under `.codex/visualizations` and two `ArkenOS/.../palomar/.work` folders. Dates run from 2026-12-11 to 2026-12-19, so all are after Thanksgiving. Every note was written by an AI session (speaker label `ai` throughout). I read all 4,481 lines. There are 57 claims.

## What the pack says the algorithm is
The pack never states a procedure for Obelisk itself. It has no loop, no start conditions and no finish test. Nothing here is a runnable `.obl` program. The nearest things are these.

- The bare axiom is one pairing rule: a fixed-point-free involution (022). A second form is "charge" with a self-inverse "otherness" bar on two variables (033, 034). Neither is run. They are inputs to mathematical constructions.
- The 19 Dec "alpha pass" names a working method (049, 050). Find a collision: equal record, different required answer. Price the observations that are allowed. Buy repeats only where they help. Write input, observation, target and cost beside each theorem.
- Logic.md describes a decision procedure for word equations (029). It points to a tool, `decide.py`. I did not run it.

## Outside problems and papers, one by one
**P vs NP (001-007).** The problem is whether P = NP.
- Claim: a test on exchange triples is exactly as hard as P = NP (001). 15 of 16 related constraint types are easy (002). One final matching can carry half-CLIQUE (007).
- Status: no proof of either side is claimed (004). The notes say a real lower bound would have to rule out algorithms that keep shared identities (006).
- Algorithm use: the axiom is only a hypothesis. It is the carrier of a 3-SAT reduction (003).
- Correction: none later.

**Correlation polytope bounds (007).** These come from outside papers (Kaibel-Weltge, Lee-Raghavendra-Steurer). Nothing new is asserted. The note says so.

**Fibonacci three-column braid zero (010).** The problem is whether an exact zero overlap exists. Every finite residue test can be mimicked by a nonzero word. Exact vanishing stays open. No Lean for the arbitrary-ideal result.

**Quantum capacity on the Petersen graph (009).** Minimum totals 17, 17, 16, 15 for movement budgets 0 to 3. Checked by scripts only. No Lean for the universal proof. It builds on an earlier branch (f474a64).

**Majorana-star memory (008).** Scalar bounds are in Lean. The full analytic argument is not formalized.

**Four-state memory and the 60 degree cutoff (011, 012, 026).** A four-state device works up to damping sqrt(2/3). The 60 degree interaction itself is an input, not derived (012). The stability bound is written, not formalized (026).

**One-symmetry preparation (013).** 30 hidden states against 59,049 affine states. The note says these count classical states only.

**Exchange papers, Notes 01-17 (038, 039, 040).** Examples: a single ternary sentence gives a rational projective line (038). A division-ring model shows the law alone does not force uniqueness (039). The Hamiltonian link gives no clock (040). The guide lists open questions (037). I read all 17 notes. I picked only a few claims.

**Walk counting on a cycle (041-044).** The limit cos^2 comes out of surviving walks. The port law does not pick this experiment (042). Charge and otherness alone give no path structure (044).

**Star theorem for GHZ-type records (045-048).** Every nonzero complete joint record is a signed star.

## What it adds, changes or corrects, and the latest statements
- Bare axiom forces little. The reversal theorem says a strict causal order that respects relabeling must be empty (018, 020). The 21-row audit ends with pairings fixing only what answers are possible (021).
- Exact four-dimensional chart is impossible for overlapping four-label charts (024).
- Cone: a finite "safe record" test gives the Lorentz cone at the smallest update (015, 016, 017). Which operations are available decides the boundary. The infinite-word proof is written, not machine-checked.
- Gravity: local tests cannot show curvature (019). Nine tests plus conservation give Einstein's equation only if a physical law supplies the nine equalities (025).
- The charge exchange law is corrected: centrality follows in finite systems with four or more labels (030). It is not an axiom there.
- Newest statements are the 18 Dec star note (045-048) and the 19 Dec method notes (049-057). The star note replaces an earlier circle result (046). It also relies on a corrected spectrum (047). The 19 Dec synthesis says the method is untested against standard methods (055).
- Charge-recovery README: 4,015 theorem names are enough to recover stored proofs, and this is not a derivation from charge (035, 036).

## Contradictions and weak points
- 054 reports a compiler audit that found annotations in place of backend output. 053 says the v8 transcript shows no finished compiler or benchmark. So nothing is shown to run.
- The Study note is dated 18 Dec in text but sits in a 12/17 folder.

## What I did not read or settle
I read every line. I did not run Lean, Python or `decide.py`. I did not open linked files such as `Evidence.md`, `FEEDBACK.md`, `Review.md` and the Lean sources. They are not in this pack. I also did not recheck any "proved" label. `style.tex` is layout only. I could not settle whether any of this changes the core algorithm, because the pack never states it.
