# D-core-024

## What this pack is

Files from `obelisk-v7-ship`, all written by AI (speaker `ai` on every claim):
- Six preprint sources in `bundles/arxiv` (archive date Dec 18; the hyperbolic-quadric one shows 1970, so its date is unknown), plus an ISIT 2027 copy of one.
- Certificate notes for a linear-system (LCS) paper and README files.
- A Lean-audit tool, `lean-vacuity-guard`, with grant text.
- Referee and session reports dated Dec 17. Some of these review v6 worktree studies.

All of it is after Thanksgiving.

## What it says the algorithm is

Only one passage defines it, in `dec17-0053-all-sessions.md`. Test whether the requested answer is the same for all cases that share the available record (001). Two cases with the same record and different answers refute any decoder. A program in `obelisk-core` is said to return that pair, the smallest probe that repairs it, and the smallest quotient that keeps what was observed (002). In a session: restate the request as recovery from a record, look for a collision, say "no" with the pair, then find the smallest added distinction (003).

The note cites `Obeliskal-Theory/notes/Glossary.md`. That file and the program are not in this pack.

The underlying Lean theorem, `recovery_iff_constant_on_fibres`, was judged safe (008). It covers exact, deterministic recovery only (009). The user of the theorem picks the states, record and target (010).

The pack has no v1 to v8 comparison, no `.obl`, no CANON, and no statement of a separate v6 algorithm.

## Corrections about the method (latest first within Dec 17)

- The referee had read repeated "no" answers to "derive X from otherness" as failure. That was withdrawn: a "no" with a witness and the missing distinction is the intended output (004).
- A governor-prompt ban on such requests rested on the same mistake (005).
- Still true: the outputs show what must be supplied, not that it is forced (006, 007).

## What is proved

The preprints claim:
- Sharp even-Clifford norm bounds (012), with limits: a range of Harper ranks is not claimed (013), and several arguments are written only (015). Entropy rate 4 up to eight modes is computer-assisted, not Lean (047).
- Gate counts for Hamiltonian-cycle parity (019). The five-vertex bound is not formalized (021). The method cannot exceed the input count (020).
- A hyperbolic-quadric counting law, with an open range (022, 023).
- A confinement horizon of 2d+1; the lower bound is written only (018).
- A noisy-parity common-information formula, partly Lean-checked (048).

## What was later withdrawn or cut back

- Constant-1 entropy inequality: a purification proof only gives half the claimed constant (036). A later referee found no error in an eight-mode proof (037). Parts of it repeat a published result (038). The all-dimension case is open in these reports.
- One pointwise bound in `stationary-heat` is false (040). The owner's two-part criterion was refuted by example (043).
- Seven-row LCS: the 256 ceiling is not established and a shipped log is not a valid certificate (028 to 030).
- A length-seven theorem was false as printed and repaired (025, 026).
- Holonomy-cut paper: five errors (044). P versus NP statements were imported without proof (050).
- Lean narrower than its headline for the C76 work (035).

## What runs

No referee ran Lean. They read source and saved logs. Python checkers were rerun and reported to reproduce. Certificate READMEs give run orders. I ran nothing from the pack.

## Which is latest

The Dec 18 preprint text already contains several fixes the Dec 17 audit asked for: the four-mode proof is now a "sketch" (014), and the confinement outline now points to Lean as the proof of record. So for those papers, the preprint text is newer than the audit's defect list. I did not check all eight must-fix items (016) against it. The audit called the written confinement proofs an outline (017).

## Apparent contradictions

- At about 03:30 a check said no Dec 16 to 17 mathematics was in the Lean registry (011). A later audit says the papers' cited declarations are registered (016). Probably timing; not settled.
- The session table says constant-1 for n=5 was written by 00:53, then later reports cover six, then eight modes. This is progress, not conflict.
- LCS: the "128" ceiling applies to exactly seven equations with a length-seven dependency (033). The "256" result is a different, broader case (028).

## Other

- ISIT target: before Jan 10, 2027, not confirmed on the official page (049).
- Missing from here: `WALL.md`, the Lean files, the checkers, certificate files, and the v7 research folders the reports cite.
- I read every line of the pack. Repeated paragraphs had been removed before I got it, notably most of the ISIT copy. I did not check any mathematics.
