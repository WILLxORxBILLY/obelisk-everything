# Evidence and replay

## Offline

Extract [the release](release/Obelisk-Correspondences-16.zip). In Obelisk-16, with Python 3.10 or later and assertions enabled, run

```sh
sha256sum --quiet -c SHA256SUMS
python3 -IB replay.py
```

This executes the algebraic checks, reconstructs the native sources and their aggregate digest, checks archived Swift answers against regenerated request hashes, solves the finite subset minima independently and checks the embedded figures and collision data. The replay explicitly reports skipped optional programs. Open `atlas.html` as a standalone file with WebGL 2. Three.js r174 and its MIT licence are packaged. The atlas does not download dependencies. The CAD file is a 222 mm illustrative assembly, not a working instrument. All paths within the ZIP are relative.

## Full verification

```sh
work=$(mktemp -d)
bash core-build.sh "$work/finite"
# With a local source repository containing the pinned d92abba objects
bash native-build.sh "$work/rust" /path/to/obelisk-everything
CORE="$work/finite" LEAN="$(command -v lean)" \
 OBELISK="$work/rust/w/fundamental/rust/target/debug/obelisk-lang" \
 CAD=1 BROWSER=1 python3 -IB replay.py
```

The Rust build needs Cargo and locked dependencies. Alternatively set OBELISK to an existing build at d92abba. The release test uses that existing build, and recompiles Swift from the archive. Linux Swift uses two temporary Darwin name substitutions in the transport. `Finite.swift`, `Sign.swift` and the archived input `Wire.swift` remain byte exact. Lean 4.24.0 uses `--trust=0 -DwarningAsError=true`. No mathlib, admitted lemmas or custom axioms. See [kernel](kernel.txt) and [negative controls](negative.txt). The optional `REPO` environment variable enables 133 object checks with git rev-parse and cat-file. `BLOBS` may point to a separate bare object store for peer blobs if the checkout is partial. This requires the referenced private objects. No credentials or remote access are needed for baseline replay.

* [triangle.py](triangle.py) generates twelve local cases per context and tests all one-parity supplements in the specified menus. [Triple.lean](Triple.lean) proves the decision, diagonal reduction, induction over passed lists, double hit and abstract hidden pair. It does not formalize the full finite enumeration, physical interpretation or CAD.
* [checkcore.py](checkcore.py) invokes `finite` on the transition cases, context panels, fixed forbidden differences compressed by attained four-bit code, cut-design constraints, capped-count composition and four two-row projections of the countermodels. The projection columns encode the already exhibited equal records. The triple menus are split into batches of at most ten probes. The core finds least subsets within these menus, tests collisions and closes both composition slots. The independent check exhausts subsets and re-applies each returned decision graph. [Schedule file](schedules.json) gives mode, word, one minimum list of interior cuts and the number of optima. Global panel lower bounds come from the proofs, not search failure.
* [native.py](native.py) builds 96 installed-bank programs in both directions, two isolated programs and an actual signed triple and inverse. It checks all 99 input digests, expected evaluated values, 497 positive or negative judgments and the opposite of every judgment. `Lock0` and `Lock1` have an explicit fourth comparison port for the single-direction test. The two-axis control uses retained input expressions. [Order.obl](Order.obl) independently enacts the signed words and checks reverse restoration via the harness. The judgment on the literal phase column is validated against those returned values outside the interpreter. Input cases and truth columns are supplied, never sensed. A reverse grade edge is not a general signed inverse.
* [audit.py](audit.py) verifies the explicit linear masks without a solver, the 15-vector subspaces, two-sided elementary cases, the exact meet-in-the-middle triple test, signed rivals at four, schedule DP and full sign restoration. [blocks.py](blocks.py) generates the directed alternatives. Optional discovery with python-sat 1.9.dev28 uses `python3 -IB panel.py EU 4`. Running without arguments regenerates `masks.json` in a scratch copy. The SAT encoding uses XOR gates and an OR of output bits per forbidden vector. For the first sorted inputs it triangularizes their images by invertible output row operations. No result requires a solver's unsatisfiability verdict.
* CAD validation uses CadQuery 2.7.0 to reimport 68 solids, test validity and compare volume with the parametric source. `python3 -IB cad.py` exports STEP and the shared triangle mesh. The WebGL view uses these mesh coordinates directly, with added bit lights, arcs and labels. Browser testing uses Python Playwright and /usr/bin/chromium with software WebGL. To regenerate, install three@0.174.0 and esbuild@0.28.2 in a separate npm prefix and run `bash build.sh /absolute/prefix`. `python3 -IB browser.py --capture` saves the two inspection renders. `python3 -IB plates.py` uses ReportLab 4.4.9 and Debian DejaVu fonts. GPU, font, STEP headers and renderer bytes can vary. The supplied fixed artifacts are hashed. Regenerate in a scratch copy before repackaging.
* `python3 -IB package.py /absolute/outside/archive.zip` creates a sorted fixed-time ZIP of the top-level files. The release folder is excluded to avoid recursion. It also rebuilds the internal manifest.

## Algorithm and dependency ledger

[Inputs](inputs.tsv) records key, object store, commit, path, git blob and SHA-256. The initial 80 pins are inherited from [15](../15/Replay.md) and reverified. Nine prev/ rows pin this continuation directly at 40883ea0. Keys p1–44 record the changed peer sources sampled across [initial](heads.tsv), [intermediate](final.tsv), [later](snapshot.tsv) and [survey](surveyed.tsv) and [cutoff](cutoff.tsv) head inventories. These are targeted source checks on the GitHub repository, not a claim to have read every branch file or private Drive document. Peer claims below are dependencies or contrasts. Their entire proof suites were not rerun.

| Keys | Consequence for this work |
|---|---|
| s1–10, p3–4, p26 | Original Core plus Dec 21 method in ALGORITHM §4.1. Ground cases, strip hypotheses, search collisions, repair, compose, report. |
| l0–30, p17, p30–31 | Dictionary, force texts, comparison and lift rules. A product sign and an actual sign observation are separate. Common_11 is a fixture check. |
| g1–6, g24, g28–31, prev/Isolation.md, p8, p24, p36 | Origin's working incidence, hold and relay results, Lincoln's overwrite analysis and 15's separated triple. The new monitor admits hostile incoming writes. A fixed-resident target calculation does not. |
| p1, p9–10, p13–16, p20 | Excursion, comparison algebra, guarded normal forms and return costs explain why equivalent terminal actions do not preserve actual histories. Our rivals may also change the actor bank. |
| p5–7, p18–19, p21, p28 | Blueprint 26 compiles prescribed guarded fragments. Fork 21, Entropy 43 and Integration 25 distinguish joint support, implementation and history. The new minimization pays for emitted parity readings and retained cuts separately from raw comparisons and Boolean work. No population sampling law enters. |
| p2, p11–12, p22, p25, p27, p29, p32–37, p39 | [Framework §14a–15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/160ec35f0b50471df86d2840f6a84ee2b2a24fcf/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md), Lincoln's progress audit, Ellis 81 and acts accounting. Eventual meeting is a premise. Depth, a growing record and squared gap cost supply no exact mutable release schedule. Reported but unlanded extensions were not used. |
| p23, p38 | Peer 3D atlas as a visual comparison. [Presentation obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dff1df1ab758f7c2b6c8bfb2c9f16c28e07a55c/new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md) concerns equivariant selection. Here the marked pair fixes a functional on its plane, while the named ambient extensions use a supplied chart. No unique symmetry-free choice is asserted. |

The actual dictionary at l3 is

```text
model port line case word bit read compare other change branch
turn braid produce witness compose compile enact covers force switch
perp cancel derive reuse reversible build encode decide perp_inf prove refute
```

F1–8 supply the alternating profile calculation. F9–11 govern exposed combinations. F12–14 require the supplied machine, admissibility, cost and equality. F15–17 ask if the requested answer is constant over each observed fibre. F18–19 act on the represented operands. F20–22 require issue and future distinctions to be checked on composition. The compression defect here is literal disagreement on a single retained record. A first-conflict pair, a hitting-set column, a cap, a frozen axis and a release monitor are mathematical descriptions. None adds a native word. The familiar linear separation, parity tests, finite-state observers and interval scheduling methods themselves are not novelty claims.

### Final peer cross-check

At the 43-head cutoff p40 corrects the status of counting each way once. We need no such measure. p41 routes the next discovery assignments. p42 (SignOutcome.lean at 744254be) makes an important boundary explicit. A central minus can be invisible to every turn on held things. The internal square and signed interval receivers here deliberately admit extra readouts. The single-direction variant needs only alternating comparisons once the direction is provided. The multiple history projections in p43 (Hidden Return 21) and round counts in p44 (Turok Common_12) have different observed predicates. A count of acts does not identify the occupants tested here. The conclusions in the text use none of these peer numerical counts as premises.
