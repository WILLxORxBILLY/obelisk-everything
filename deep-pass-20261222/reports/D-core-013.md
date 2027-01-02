# D-core-013

## What this pack is

One file slice: `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, part 13 of 13 (about source lines 106060 to 111415). There is no date.

**The task said the pack holds v6 and v7 documents. It holds v6 only.** It has no v7 text, no prose document, and nothing typed by Billy. Every claim is labelled `ai`.

It is a list of Lean theorem statements, each with its axiom list. The top of WALL.md says a script (`scripts/wall.py`) generates it from guard files (001). I read that header for context. It is outside the pack slice.

## What it says the algorithm is

Nothing. The slice has no statement of the Obelisk algorithm, no loop, no steps, no start condition and no stopping rule. It does not mention otherness or charge. It does not say how any theorem connects to the algorithm.

## What it lists as proved

Status here means "listed in WALL.md". I did not build or recheck any Lean. The header says v6 has 12204 theorems, and that some rest on cited hypotheses, a conjecture or outside certificates (002). The count includes short helper steps (003). The axiom lists in this slice show only `propext`, `Classical.choice`, `Quot.sound`, or fewer. No `sorryAx` appears. An axiom list does not show hypotheses written into a theorem's own statement, so read each statement.

- **Cone, no hidden state.** At sizes 8, 9 and 10, a state whose pooled readings stay zero over all time is zero (004-006). It is proved by checked certificates, size by size (007). This slice shows no general-size version.
- **Signed cycle game.** An upper bound of 2 cos(pi/(m+2)), attained, with a rigidity result at the bound (008-010).
- **Clifford and word algebras.** Dimension divisibility (011), which words are reachable (012), realising any symmetric table of anticommutators (013), dimensions, centres and projections (019-021).
- **A limit result.** Measured pairs do not force the unmeasured anticommutator (014). This is the one most relevant to what a record of partial readings can determine. That link is my reading, not the file's.
- **Cost of added structure.** The index for nested word spaces is 2 to the dimension difference (022). Added wiring is either no new information, purely classical, or creates coherence (024).
- **Gluing local views.** Two local assignments glue exactly when they agree on the overlap (027). Parity can be invisible to each mode alone (028).
- **Smaller results.** Quadratic law and bilinear forms (015), compact automorphisms (016), a common-eigenvector test (017), a normal form for an anticommuting pair (025-026), Ising and fusion index results (029-030), and anomaly detection by index (018, 031-032).

## What it adds, changes or corrects

It adds an inventory of exact statements for v6. It contains no retraction, failure note or correction. It gives no comparison with other versions and says nothing about whether any engine runs.

Some theorems are under `Obelisk.*` names and others under `ObeliskV6.*`. The header says `Obelisk` is the core package (outside the slice). I did not trace which parts came from earlier versions.

## Contradictions

None found inside the slice.

## What I did not read or could not settle

- I read all 5370 lines of the pack.
- I did not read the other parts of WALL.md, beyond its header.
- I did not open the Lean sources, so definitions such as `L0`, `finePooled`, `completeIndex` and `Order` are unchecked. My plain-English readings of them rest on the names and statements.
- The listing hides some arguments as `⋯` and some names as `wE0✝`, so a few statements cannot be fully read from this file.
- Whether a later document withdraws any of these cannot be settled from this pack.
