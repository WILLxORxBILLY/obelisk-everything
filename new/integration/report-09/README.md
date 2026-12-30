# Integration 09 · Trace fibres and continual memory

[Interactive atlas](index.html) · [Pinned sources and assumptions](08-interface.md) · [Verification](verify.sh) · [Exact data](certificates/) · [Previous report](../report-08/README.md)

**A single final effect can cost zero extra spelling bits to query, two physical slots to maintain, and three extra bits to identify the spelling.** In the binary plane five four-call words have exactly the partial effect $2\mapsto1$. Two earlier effects disagree about start 3. Appending the same actor 2 makes them identical, yet a reversible device that could answer at the earlier stop must keep those alternatives orthogonal. The [opening plate](figures/01-fibre9.png) shows the entire conflict graph in that fibre.

### The reduction

Use a finite prefix graph, sharp labels separated at each stop by common legal tests, and a deterministic partial successor per letter. Each supplied letter acts by an independently chosen fixed permutation or unitary, with no intermediate release. Join histories whose required answers disagree. Carry each such conflict forward through any common suffix. A maximum clique is simultaneously a list of forced orthogonal alternatives and an achievable palette size. Ordering slots by their first date makes one reversible implementation realize that size at every permitted stop through the horizon.

On a maximum witness tree, give equal mass to its leaves. Price each binary split by the December conditional sign defect $u=4p(1-p)$ of the erased distinction. The sum of the local ranks is the required slot count minus one. The sum of $h_2((1-\sqrt{1-u})/2)$ weighted by the probability of visiting each fork is the logarithm of that count. This is a maximizing challenge law. Counting histories alone supplies no enacted probabilities. The earlier sharp tests suffice to force the price even if the decoder may never ask for an old input.

| Question | Result and proof |
|---|---|
| Which history differences must survive? | [01 · Operational theorem](01-operational.md) gives the static repair, physical recurrence, inspection game and its access conditions. |
| How many spellings are possible? | [02 · Fibres](02-fibres.md) counts by actor spans and subspace inversion. A retained position comparison can expose chronology. Every surrounding feasibility test collapses on one complete effect. |
| How much continual space does the complete effect need? | [03 · Transport](03-transport.md) proves matching classical and quantum leading terms proportional to $T^N$ in dimension at fixed rank $N$, with or without the date. |
| What if the decision arrives after encoding? | [04 · Games](04-games.md) separates whole-history guesses, all Boolean questions and restricted menus. Twelve large shared-code games have exact matching primal and dual certificates. |
| What if the answer has to keep changing? | [05 · Reuse](05-toggle.md) prices indefinitely repeatable independent toggles with one terminal bit. Any positive bias costs $2n$ classical points. For even $n$, bias up to $1/\sqrt2$ costs exactly $n$ quantum dimensions. |
| Does fixed rank force linear growth in bits? | [06 · Growth](06-growth.md) gives the exact saturated archive rate, a regular-language boundary, an irrational sparse schedule and a fixed-graph realization of every interior rational power with terminal tolerance. |
| Where does the signed return enter? | [07 · Defect](07-defect.md) proves both tree identities, shows why a fourth return can miss a full bit and checks the December and temporal controls. |
| Which joint experiments are authorized? | [08 · Interface](08-interface.md) matches the premises to Origin 09–12, Observer 17–18, Entropy 23–24 and Hidden Return 08. The last result concerns two actual releases and unlimited recurrence. |

### Benchmarks

| All feasible histories | Rank 4 at 8 calls | Rank 6 at 10 calls |
|---|---:|---:|
| Largest singleton-origin fibre | 1,075,200 | 16,862,860,541,952 |
| Extra bits for exact spelling given that tag | 21 | 44 |
| Peak private slots behind a literal effect-and-date display through that date | 119 | 54,972 |
| Total slots for continually computing the effect and date | 92,881 | 876,062,944 |
| Total slots for reporting the whole prefix at every stop | 278,592,631 | 70,964,974,101,017,809 |

For the first fibre a budget of 20 bits gives worst-case late-bit error $1/2$ with private classical coins and $0.009708921005\ldots$ with a free shared code choice hidden from the adversary. A question specified in advance takes one exact bit. With no access to the historical actor panel and only effect-dependent challenges, zero extra bits suffice. The separate [toggle price](05-toggle.md) includes the working bit and every block of the device. The exact quantum dimension for some intermediate biases remains open. The late-question quantum formula is variational. No auxiliary flags, receipt, date or legal inverse command are implicit.

### Proof and replay

The general theorems are written mathematics. [Lean](Trace.lean) checks 21 finite lemmas. [Native Obelisk](Trace.obl) checks 27 judgments. Reversing each one individually must reject exactly the altered conclusion. [Axioms and native receipt](certificates/finite.log) · [Full run](certificates/replay.log).

* [Graph computation](fibres.py) checks cycle inequalities and tight walks. [Independent enumeration](independent.py) uses all 2,825 subspaces at rank six and builds both rank-four permutations for each actor, checking inverses.
* [Optimization](game.py) constructs the rational solutions. [Independent verification](dual.py) tests the primal across integer intervals and the dual for all block sizes using the tail inequality of 04. [Certificate data](certificates/minimax.json).
* [Bridge checks](bridges.py) cover the small conflict graphs, signed tables, toggle blocks, mirror parser, involutions and the peer's 512-window word. [Browser replay](render.py) tests the controls, mobile layout and offline operation. [Render receipt](certificates/render.log).
* Static plates cover [the five words](figures/01-fibre9.png), [register counts](figures/02-cost9.png), [the optimal game](figures/03-game9.png), [the qubit](figures/04-toggle9.png), [the signed fork](figures/05-fork9.png), [guarded words](figures/06-clock9.png) and [mobile](figures/07-mobile.png).

Build the pinned engine following the archive README, set B to the executable and run from the archive root

~~~sh
bash new/integration/report-09/verify.sh --render
~~~

Omit the flag to replay all mathematical, Lean and native controls without Chromium. The offline bundle includes Reports 01–09, proofs, exact sources, the Rust engine projection and an integrity manifest. Historical links to the peer branches are pinned external references.
