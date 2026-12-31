# Integration 17 · One carrier for the whole service

Continues [Report 16](../report-16/README.md) at 1893603235 · [Interactive atlas](index.html) · [Isolated replay](certificates/replay.log)

**Two numerical minima remain open.** The clock excludes another multiple of six. The walk now has an explicit common 27,560-state receiver and a separation between local lower bounds and what can coexist. The exact new composition result is [Theorem 17.9](06-joint.md). A receipt can disappear from the device for precisely one reply. A legal question to a stable exterior recovers it. The game loss at that cut is forced even for optimal quantum hardware.

| Experiment | Certified result | Proof and evidence |
|---|---|---|
| One noisy receipt, sharp phase forever, joint error $2/11$ through 36 | Quantum **1,050–1,092** in multiples of six. Classical 2,688 | [01](01-clock.md) · [80 rational bounds](certificates/residuals.json) · [Spectrum](figures/01-clock.png) |
| Ten captures, four genuine advances, full lattice, flagged loss and arbitrary later junk | **27,558–27,560 classical**, **27,556–27,560 quantum**. Full word refusal still costs 64,086 | [02](02-correlated.md) · [198 permutations in compressed form](certificates/carrier.json.gz) · [Clean](figures/02-walk.png) · [Loss](figures/07-walk.png) |
| Simultaneous prediction, correlated payload and rejection | Minimize the sum of jointly realizable layer ranks or point counts under common erasure. Two-call five-cycle costs 27 for payload two. Thirteen rays give quantum 52 and classical 53 | [03](03-composition.md) · [Graph atlas](figures/03-graph.png) |
| Anonymous nonempty proper face, fixed hidden membership | Three calls for frame. Five adaptive or seven fixed for frame and mask. Exactly 56 states at the adaptive deadline | [04](04-aperture.md) · [Complete](figures/04-aperture.png) · [In progress](figures/08-aperture.png) |
| Opposite chirality, one consumed program | Exact iff both classes can be declared without mistakes sufficiently often. Pure overlap at most $2/3$ at weights $3/4\to1/2$ | [05](05-sectors.md) · [Channels](figures/05-channel.png) |
| Four controllable exterior sectors, paid register of size four | Sixteen classical names fit. For coherent dimension sixteen optimal half diamond error is $3/4$ | [05](05-sectors.md) · [Rational controls](certificates/program.json) |
| Protected initial name and the stable aperture | **3,553** with 64 names, **52,504** with 946. Requiring intermediate access adds 32 and 473 respectively. Both models, unit payload | [06](06-joint.md) · [112-point pair](certificates/joint.json) · [Critical cut](figures/06-joint.png) |

## Logical dependencies

~~~text
Legal realities + preparation + actual delivered inputs + terminal duties
   │
   ├── identical accessible views → collision game or required extra access
   │
   └── one history diagram → common-symbol isometry and output matrix units (17.3)
          ├── sharp cyclic phase → six equal reachable spaces → trace exclusion (17.1)
          └── common flagged loss + arbitrary later input → sum of live costs (17.4)
                 ├── suffix conflicts + transport → PairFold exclusions (17.2)
                 ├── full payload on each vertex → graph prices (17.5)
                 └── stable scalar replies → observer (17.6) → paired trees (17.9)
                                                            → interrupt game / defect
Terminal channel tests on actual inputs → program threshold (17.7) or sector loads (17.8)
~~~

The two open prices have distinct obstacles. Independent per-label trace tests discard the common identity partition. The walk has exactly two remaining early patterns at its quantum lower endpoint, both classically impossible. Neither a feasible moment relaxation nor an impossible coloring decides the corresponding quantum rank problem. On the walk the instruction order and loss handling are those of Report 16, including the same bit widths and strict read tolerance. No claim is made that a private numeric packet supplies event authentication.

## Interface checks and scope

[Observer 38–39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3/new/observer-composition/REPORT-39.md), [Blueprint 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f0a9ae61b/new/blueprint-aperture/visual/README.md), [Origin 44–46](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c9462f7e/new/relational-origin/REPORT-46.md) and [Dynamics](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1de3bbdb/new/dynamical-grounding/Sites.md) distinguish a tagged physical recipient, an independent shadow, a supplied pin order and an anonymous aggregate. The cube construction uses the ordered pin interface. The independent protected receipt in Chapter 06 and the ability to steer questions from it are additional premises. The co-write rank is a comparison rank, separate from the reversible receiver cost.

[Entropy 31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc487104/new/entropy-geometric-frontier-20261228/sync/Recovery.md) motivates the two chirality blocks. Observer 39 also derives the unprogrammed loss more generally. The additional resource here is the exact program condition. [Entropy 33](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2f1ba68/new/entropy-geometric-frontier-20261228/exchange/README.md) distinguishes recoverable signed information from restricted feedback implementations. Our arbitrary unitary model gives no bound on a restricted gate count. [Papers](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05672c925a/new/correspondences/01/Exterior.md) supplies the sector channel hypothesis. [Arithmetic 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/15c383d4/new/paper-frontier/09/Experiment.md) instead charges repeated Bernoulli starts with bounded calibration drift, a supplied clock and mandatory transcript replay. Its products cannot set the cost of the single evolving lattice experiment. Branch inventories are in [opening](opening.tsv), [interface](interface.tsv), [comparison](closing.tsv) and [latest scan](latest.tsv).

## Replay

The written arguments establish the general theorems. The executable checks certify specific finite data and implications. From this directory with the pinned d92abba4 Rust interpreter in $B$ as an absolute path, run

~~~sh
bash finite.sh
bash local.sh --render
bash verify.sh
~~~

The first checks this chapter's [16 Lean statements](Joint.lean) with Lean 4.36.0, [Pairs](Pairs.obl), [Merged](Merged.obl) and all 33 individual assertion reversals. See [raw log](certificates/finite.log). The native programs test actual turn differences, comparisons, selection logic, recovery and loss of distinction. They run eagerly. They do not establish physical issuance. The Lean file checks arithmetic, finite Boolean and counting implications. It does not mechanize the operator theorems, exclusion search or general operational semantics.

The second regenerates the walk from the physical enumeration, checks every certificate, recompiles the offline atlas and exercises it in Chromium. Omit the optional flag to skip rendering. The third includes the full historical chain and accepts the same flag for the last atlas. Use Bash, Rust 1.90, Python 3.12 with NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0, python-flint 0.9.0, mpmath 1.3.0, Z3 and python-sat 1.9.dev28. Rendering requires Playwright with Chromium on PATH. Dependencies and Rust source instructions for the historical replay are in [16](../report-16/README.md).

* [moments.py](moments.py) verifies the rational [clock factors](certificates/clock.json.gz). [fit.py](fit.py) is optional discovery code. Floating-point optimization is outside the proof.
* [form17.py](form17.py), [projective.py](projective.py), [finite.py](finite.py), [exclude.py](exclude.py) and [construct.py](construct.py) rebuild prefix conflicts, check forced orthogonality, verify nine unsatisfiability proofs and replay one common machine. Two proofs use a local unit propagator. Seven use MiniSat propagation against Glucose proofs.
* [interfaces.py](interfaces.py), [program.py](program.py), [joint.py](joint.py) and [native17.py](native17.py) test graph, field, channel, tree and native cases. The paired programs include full checks at 4, 6, 8 and 10 coordinates, both recovery orders, all legal cases and arbitrary suffixes after loss.
* [build.py](build.py) embeds data, including the entire lattice. [render.py](render.py) checks all table paths at both denominators, seven viewport widths and the interactive decisions. The data download in the atlas supplies plotting and construction data. Compressed proof files are in the full package.
