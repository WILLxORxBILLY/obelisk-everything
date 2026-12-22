# Report: pack E-studies-004 (working studies)

## What this pack is

4,624 lines from the `3-studies` folder. Most is one Codex thread (`01a26fb9.md`, 2026-12-13 to 2026-12-17): Billy's typed requests and AI answers on P versus NP. The rest are undated study write-ups: P-vs-NP circuit studies, a Riemann and Navier-Stokes study, a "selection" study, and v7 studies on boundary return, first event, first record, record optimum and setpoint flow. I read every line.

Speakers: almost all `ai`. Typed Billy lines are 005, 012, 013, 018, 033. Claim 006 is the AI quoting Billy's words.

## What it says the algorithm is

No step-by-step algorithm is given. Obelisk is described by what it does.

- **Recovery.** Two inputs can give the same present reading and still react differently to a later test (001, 016). Obelisk shows the collision, finds the minimum repair and gives a decoder (016, 025). Later studies ask the same question: which inputs agree now, and can an allowed interaction tell them apart (041).
- **Binary x sign.** The AI quotes Billy: "the axiom is the algebra. y = binary x sign" (006). The signed calculus was derived and checked, but a derivation of every research model from that axiom is "unproved" (007, 008). One sign bit read at the start and after two compositions separates all eight real one-cell operators (009).
- **Force switch.** Each 3-SAT clause becomes six exchange tests. A formula is satisfiable exactly when the exchange system has a global realization (010). Both the P=NP and P not equal NP branches start there. The step that chooses between them is open (017).
- **Entropy, curvature, memory.** An unresolved opposite-answer pair keeps one bit (011). Billy says the boundary conditions are curvature, already derived (013). Memory, allowed observations and cost of forming an answer are three separate quantities (025, 032).

## What it adds, changes or corrects (latest first)

- **Dec 17, last turns.** Many attempts to prove a collision for every polynomial-time panel all stop short (019, 021, 022, 024, 032). Each reply lists what stays open. One question is reduced to "UNSAT in UP/poly" (029).
- **Biggest correction (023).** An existing Lean escape theorem is correct but cannot be used. Its hypothesis needs a sequence of panels covering every nonuniform circuit, and there are uncountably many. The AI advises going back to the original countable, uniformly clocked programs.
- **Other corrections.** The first self-study missed asymptotic orthogonality because the Local 1.3.0 archive left it out (003). A citation link was wrong (020). The AI blurred its own extensions with the original algorithm (015). A survival obstruction fails once the program reads the whole formula (026). A spectral invariant is beaten by an equal-cost pair (027). Cycle parity and cycle existence differ on 226 four-vertex graphs (030).
- **Dec 13.** The AI claims a reduction from SAT to the minimum-probe problem (002). Billy asks for asymptotic orthogonality "in its entirety" (005).
- **Study folders (undated).** Per study: question, result, status, what was supplied, bearing.
  - Circuit studies: how many ANDs a target needs. Linear results only (038, 039, 040). Written proofs plus finite checks. Supplied: a chosen graph target. They give no superpolynomial bound.
  - Riemann: does a prefix matrix stay positive. Open (042). Supplied: classical analysis.
  - Navier-Stokes: a finite-band blow-up test. Written argument, open (043, 047). Supplied: Fourier geometry and the PDE (045). A spectrum, a present reading and the record needed for all interventions are different things (044).
  - Selection: size of outside memory depends on carry versus XOR (046). Written proofs. Supplied: a specified quantum reading.
  - First event, boundary return, first record, setpoint flow: static structure alone gives no event, record, clock or first time (049 to 053, 056 to 058). Written deductions with finite replays.
  - Record optimum: at the optimum, opposite superpositions differing in four positions have identical stored states (054). Finite checks verified, but the channel result rests on written reductions with no referee (055).

## Statuses at a glance

- **Claimed Lean-proved:** signed multiplication law, entropy chain (008, 011). Not checked here.
- **Computed:** Petersen survival collision (024), continuation costs (031), parity versus existence (030).
- **Retracted or refuted:** escape-theorem use (023), the citation (020), survival obstruction under full access (026).
- **Open:** P versus NP itself, in every attempt. Nothing here proves either side.

## Contradictions and tensions

- Results are called "proved" while other lines say they are only written deductions not in Lean (019, 021 against 029). Each line must be checked.
- Billy says the entropy chain is "all there" (012). The AI had said the unrestricted theorem was not located. Unsettled.
- The Local 1.4.0 and 1.5.0 packages are called working, yet 421 Python and 945 Lean files (1.4.0) and 1,910 files (1.5.0) are source-only. The counts are not reconciled.

## Not read, or not settled

- I read all lines. `01a288cc.md` holds only stub lines. Many pointed-to files (Lean, replay zips, `native/` results, HTML explorers) are not in the pack.
- Every file except the Codex thread is undated here.
- I left out the survival-loop procedure (written deduction: P=NP exactly when a viability-preserving record exists), the greedy-rule result (worse on 68 of 128 SAT instances), the 48-probe table and many receipt details.
