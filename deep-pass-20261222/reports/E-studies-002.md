# Report: pack E-studies-002 (working studies)

## What this pack is
About 3,200 lines from `3-studies/computation/`. Three groups:
- the S4 lower-bound studies under `multi-cut-complexity/hc4-mod16-and-hc5/` (the biggest group: s4-compose with force17, joint48, joint54 and its sub-studies, joint83, transport, review24);
- the neighbours `uniform`, `multi-output-amortization`, `obelisk-algorithm`, `obelisk-sink-reduction`, `sink-rank-two`, and an unrelated `sources/eth` README;
- the `odd-routing` studies (memory, roles, parity).

Archive dates are "n/a". Only three files carry dates: Review24 (window ending 2026-12-18), Review18 (2026-12-18) and Local.md (2026-12-17). All speakers are `ai`. The pack was read in full.

## What the pack says about the algorithm
Nothing here states the algorithm as a procedure. The studies use Obelisk as a tool and say what it checks.
- Cost model. A circuit is a bank of readings. At each step pick two affine readings and append their crossing (one AND). Recurse with all targets. XOR and reuse are free (claim 029). Each AND is one scalar crossing with phase-bit readout (044). Recursive completeness is checked in Lean (030).
- Recovery. A question is answerable from a record exactly when it is constant on each fibre of the record (059). Probe selection works by hitting every separator set, and the leftover sets are the memory (045).
- Collision and minimum repair. This is the repeated pattern. Find two targets with the same record, then count the extra bits that separate them (060). The studies say this is an information price, not a gate price.
- What actually ran. The frozen executable rejects the flag sequence written in the study (042). Native jobs were repeated with expected SHA-256 values (043).

## The main study: S4 and 31 ANDs
The question is whether S4 (32 inputs) can be computed with 31 ANDs. No study builds such a circuit, and none proves a 32-AND bound (001, 013, 024).
- Reduction. First three gates give normalized "prefix patterns" of raw rank 4, 5 or 6 (012). Status: written reduction. Later results rest on it as a premise.
- Counts over time. joint83: 145 of 199 patterns excluded (013). joint54: 151 of 199, with 38 rank-five and 10 rank-six open (015). Later studies (joint48, quotient1, kernelpush, rawkernel, allblocks, slack, jointproducts, exterior9222, compression86) exclude more embeddings or spaces, and each says "no pattern ID is globally eliminated" or "all 48 remain open" (020, 023, 024, 026, 031, 033).
- Architecture exclusions. Translated products (force17, review24) and two 16-bit blocks (transport/joint) are excluded (008, 009, 036). They do not cover arbitrary DAGs (010).
- Rivals that pass every test. Two Boolean rivals pass the Gram and trace tests on pattern 105 (016). One extra bit separates them (060).
- Lean. Every study says Lean checks only selected identities. The enumerations and the DAG-to-chart reduction are written arguments plus programs (011, 018, 022, 030).

## Corrections and the latest statements
- Rank six was withdrawn and replaced (027, 028). It keeps all seven mass columns. The old 256 exclusions hold and a 257th was added.
- A counting error was fixed (019). A parity bug was withdrawn (025). A claim that every cell reading was exact was cut back to degree five (exterior9222, "Correction to the earlier record"; no claim id). The coordinate result must not be cited as fifth-order only (032).
- A cubic-formula criticism was called too broad (005).
- Latest-dated material is Review24 and Review18 (2026-12-18). Review24 says every remaining translated product needs d at least 17 (036). Review18 says the "full menu" implication stands but its premise is impossible in the class (057). The studies in this pack that postdate the Thanksgiving cutoff are all of the dated ones; undated ones cannot be placed.
- The latest S4 state, judged by the chain of folders, is joint54 and its children (exterior9222, jointproducts, allblocks, slack). exterior9222 closes the one open orbit that jointproducts left (033).

## Other studies
- `uniform`: an explicit two-sided protocol that wrongly rejects satisfiable formulas, with its own caveat that a copying pass defeats it (038, 039, 040).
- Amortization, sink studies: exact costs for disjoint cubics (041), a collision at every fixed precision (048), and directed HC4 needing at least nine ANDs by a 30-versus-28 rank gap (049, 050).
- `odd-routing`: finite-memory results. Minimum memory with a transport that respects fresh writes forces Q8 x C2, with sixteen records (052, 053, 058). Roles, local tests and privilege give forced-order results (054, 055, 056). These are separate from the S4 program. The odd-routing studies call themselves local side studies.
- `sources/eth` claims an AI-found 2^o(n) algorithm for 3-SAT (051). It is a source folder, not an Obelisk result. I did not check it.

## Contradictions and gaps
- Counts differ by design (145, 151, 48 open). They are consecutive states, not conflicts.
- Pointers to files not in this pack: `OPEN.md` on Billy's Mac (034) and several `codex://threads` links.
- The whole pack is AI-written. None of it was rechecked here. Quotes were checked against the pack only.
- Not read: nothing skipped. Dense proof passages were read but not independently verified.
