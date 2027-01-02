# Vacuum, Thermodynamics and Continuum · IV
## Which distinctions must survive?

[Open the offline atlas](atlas.html) · [Proof of the threshold](TWO.md) · [Sibling handoff](HANDOFF.md) · [Evidence ledger](SOURCES.md) · [Reproducible archive](closure.zip)

One ordinary comparison between two ordered F18 products can force **a path and positive transport**. A second, well-chosen comparison forces **the transported inversion bit on every history**. These statements concern a question that must remain answerable under every legal continuation. Two successful example runs would not establish that guarantee.

### The reduction

Use the original comparison, collision, minimal repair and closure algorithm. Give it distinct live frame grades, the raw subset profile, arbitrary unused appends, one addressed common F18 turn or abstention on the live factors, and the obligation to connect singleton addresses. Minimize retained supplementary bits first and the worst Boolean product count for the entire next record second. The controller sees the record and address. The eventual question is supplied only to the decoder.

1. Require a terminal distinction between `12…` and `21…` with a common tail containing every other name. The original interpreter separates these products. A single supplementary bit is necessary. At zero paid products the next record is affine. Singleton behavior fixes the recoding that makes each hit preserve that bit. A branch or cycle would permit a return exchanging two live participants, contradicting the required distinction.
2. The exact condition for this class of questions to force the full inversion code is **empty intersection of the disputed first pairs**. Add `3412…` versus `4312…`. Now every append lies in some common suffix and cannot erase a difference. Even an arbitrary unpriced choice to execute on two occupied addresses is excluded by returning to a disputed prefix. With one common address a recorder can reset on that append and still pass every challenge. [Two](TWO.md) proves both directions. [Force](FORCE.md) gives the full comparison problem and the sharp one-product escape for arbitrary connected graphs.
3. Ask to retain one comparison at one past cut, with both choices deferred. On the compiled path, hit histories have to be counted exactly iff the available comparison tuple separates all distinct immediate successors. Two-step returns decide every horizon. [Price](PRICE.md) also proves a strict rate loss for any deficient linear menu and gives the exact augmentation width.
4. [Cut](CUT.md) classifies the entire family of optimum tag functions. Even batch tags reveal a circular order but hide its endpoints. Four odd queries suffice and are necessary at J8. With the separately selected open-path seas, far-separated cuts become distinguishable by one threshold on simultaneous occupations. [Calibration](CALIBRATION.md) gives a sharp finite-state error bound using hit-only alphabet ratios and one signed exchange expectation.

F12 makes the target and price part of the problem. There is no formulation-independent obligation to remember order, retain a deferred comparison or choose a positive state. The exact thresholds apply within the specified families. These proofs remove sign, positive transport, adjacency and equal route weights as **independent inputs to the respective record problems**. They do not turn record counts into a law of actual event frequencies.

![Record size, finite-depth crossover and the cut detector](closure.svg)

### Matched costs and units

| Experiment | Quantity charged | Remaining obligations |
|---|---|---|
| Retained monitor | Fixed $n$ raw bits plus one supplementary bit. Zero `change` per externally addressed request on the optimum path. One in the worst case on any other connected graph at that width. | Constants, fixed probes and XOR are free in F9–11. Addresses, dispatch, frame construction, producing a turn, decoding and clocking cost resources outside this score. Affine admission also attains zero on the path. |
| Retrospective query | Minimum terminal labels for a known start, end and length, or their rounded binary width. The optimal record is a rank among distinct answer strings. | Separate experiment. No free access to this history register during the one-bit proof. Online construction space, computation, query delivery and execution are additional. |
| Find the missing edge | After empty and all pairs, four odd binary responses at J8. The four batches in the atlas take 7, 3, 1 and 1 appends plus preparation and readout. | No access to motion tables or interior tags. The simulator displays the hidden cut for comparison. |
| State calibration | Dimensionless hit counts, exchange score, gap, occupation statistic and trace distance. | Additional signed reading and positive state. Physical preparations, repeated measurements, errors, time and energy require independent calibration. See the [measure and dimension ledgers](../LEDGERS.md). |

At J8 the starting mask 85 has all seven hits enabled. For 18 intervals returning to this same mask, the first three comparison wires give the following exact label prices. Each column specifies its own allowed questions. The two rows use different clocks.

| Clock | No wires | First wire | First two | All three |
|---|---:|---:|---:|---:|
| One hit | 1 | 131,072 | 3,882,372,750 | 207,251,920,759 |
| Hit or stay | 1 | 131,072 | 8,590,065,664 | 3,335,427,915,776 |

The full hit-only alphabet takes 38 whole bits. A controller asked only about the endpoint needs one label in this fibre. In the conditional occupation model the eight-site detector sees just one site and fails completely. At 1,024 sites the two variances are about 0.1282 and 0.4683. The limiting discrimination proof uses a growing separation of endpoints. It supplies no promise of fast convergence.

### Verification and reproduction

From the extracted ZIP root run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd closure
bash check.sh ../inputs ../check-out
python3 test_atlas.py
python3 bundle.py ../inputs ../check-out/closure.zip
```

Compare the printed digest with [ZIP.sha256](ZIP.sha256) outside the archive. It includes the preceding three studies at the root, `modular/` and `selection/`, their pinned inputs and this study in `closure/`. The archive omits itself and the external ZIP checksums. For a Git checkout use the parent's `stage.sh` in a clone containing its pins and supply the absolute staged path instead of `../inputs`.

Tested on Linux with GNU coreutils, Bash, Python 3.12.14, NumPy 2.3.5, mpmath 1.3.0, Matplotlib 3.10.8, z3-solver 4.13.4.0, Rust/Cargo 1.85.1 with locked crates, Lean 4.19.0 Std, Playwright 1.62.0 and Chromium on PATH. Cargo requires cached crates or registry access. Package versions and plotting fonts can affect numerical and graphic bytes. [Replay](Replay.txt) and [atlas checks](Atlas-check.txt) report the checked runs.

* [Native](native.py) replays untouched `Order.obl`, two terminal questions, matched 16-row `build` costs, the probe fork, a broken program and the 1,792 J8 transitions twice each. The broken `Dropped` exits 2 at judgment index 3. All others exit 0. This uses the archived parser, checker and evaluator with the previously documented replacement for the unavailable v8 dependency.
* [Lean](Record.lean) checks eleven components. Ten report no axioms and arbitrary-walk recovery reports `propext`. No proof holes. The general compiler, spectral, and asymptotic arguments are hand proofs.
* [Finite search](search.py) explores all four-address affine record updates with one command per pair and arbitrary admission tables. It tracks 65 lists × two possible tags. Forward closure plus decreasing predecessor ranks exclude invented unreachable alternatives. Eight rank bits suffice for a simple path through 130 states. The connectivity constraint uses the undirected union of possible singleton edges, a relaxation for the impossibility tests. All 12 paths have explicit constructions. The solver checks finite instances without being given parity as an axiom.
* [Independent audit](audit.py) closes reset histories through size eight, classifies small tag tables, determinizes possible endpoints of each color string, compares integer traces against mode sums, and checks the finite determinant distributions by direct subset sums at sizes 8 and 16. [Report](report.json) preserves integer prices and rounds floating controls to 11 decimals. The atlas uses the full distributions for the error readout even when the plot clips tails. Both animations and all 16 calibration responses are tested at two viewport widths.
