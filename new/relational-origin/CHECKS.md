# Replay from this directory

Use Lean 4.36.0 (611c117), CPython 3.12.14 with assertions on, Rust and Cargo 1.90.0. The Lean source imports only Std. The Rust runtime is an isolated build of the collected interpreter with the collected replacement for its core dependency. Both source tree IDs are checked by the [build script](build-native.sh). This is the scope of “native” here.

```sh
lean Origin.lean
python3 experiment.py
bash build-native.sh /workspace/scratch/build
export B=/workspace/scratch/build/w/fundamental/rust/target/debug/obelisk-lang
python3 native.py Plane.obl
```

For replay change both instances of the build path to a fresh absolute directory. The script and [judgment checker](native.py) are copied from [observer composition](https://github.com/WILLxORxBILLY/obelisk-everything/tree/523c021b1063e67dc1f5059dcda744e681500912/new/observer-composition) at `build-native.sh` and `boundary/native.py`. They check source identities and reverse every judgment individually.

All commands above exited zero after the corrections in the [journal](JOURNAL.md). [Origin.lean results](evidence/origin.txt) include the complete axiom printouts for the main equivalence, uniqueness and two-turn proof. No admitted theorem or custom axiom. [Enumeration](evidence/experiment.txt) generates assignments directly, groups them by readings and compares projection sizes, collisions and counts. It covers all proper reference subspaces with every graph at rank two through four slots and rank four at two and three slots, plus the specified four-slot record at rank four. The examples use adjacent paired bit coordinates. [Plane replay](evidence/plane.txt) checks 11 judgments, with each negative control individually returning exit 2. General finite-dimensional arguments in the reports remain paper proofs unless explicitly matched to a Lean declaration.

## Relative comparisons and populations

```sh
lean Pair.lean
python3 populations.py
python3 native.py Cleavage.obl
```

All three exited zero. [Lean](evidence/pair.txt) checks the general cross term expansion, the integer uniformity equations for two hidden directions, the ordered pair contrast, and the three single-map flips. [Python](evidence/populations.txt) regenerates the native example, the [k=3](evidence/k3.csv) and [k=4](evidence/k4.csv) lists and checks the certificates by enumerating all masks in the given sets and all possible single-fusion tests. It uses a seeded search only to find the displayed witnesses. The check of their properties is exhaustive. The script also compares the eight orientations directly against the ambient four-dimensional table with silent first two coordinates, tests all 64 pairings and exhausts all 6435 nonnegative size-eight populations. [Native](evidence/cleavage.txt) checks 16 judgments and the 16 individual reversals. The native source lists compatible cases. It does not generate the fibre or assert probability statements. The general reconstruction proof is mathematical, with no Lean claim for that theorem.

## Calibration and reconstruction

```sh
python3 calibrated.py
out=$(mktemp -d)
lean -o "$out/Origin.olean" Origin.lean
LEAN_PATH="$out" lean Motion.lean
python3 motions.py
python3 render.py
```

All exited zero. [Calibration](evidence/calibrated.txt) cross-checks two different enumerations for every mask at k=1 through 5. [Motion](evidence/motion.txt) gives axiom output for the minimal-support classification, fusion reconstruction, naming, comparison reconstruction and commutation criterion. The only dependencies reported anywhere in these three Lean files are subsets of the standard propext, Classical.choice and Quot.sound. No sorry, admit, custom axiom or native_decide is present. The linear dimension and population reconstruction arguments in the reports are paper proofs. [Backtracking](evidence/motions.txt) checks every preserving map on the two scrambled tables without assuming a permutation. The third example is deliberately outside the closure assumption.

[UI checks](evidence/render.txt) ran offline with Python Playwright 1.62.0 and Chromium 156.0.8078.79 using the generated markup in memory. Tested all three tabs, nine reference settings, 51 slider values and seven count orders, including exact correspondence with both CSV lists at 1220 and 390 pixels. Six screenshots in evidence. Visually checked all three views at both widths and removed a missing arrow glyph. The generated HTML requires no installed libraries.

The native binary used here had SHA-256 abcd4bbcfac7c0a34f50571b8d6260805a60a6204d6b29a49ac6987317629c1a. Absolute build paths can affect the bytes. The replay checks the pinned source trees and native source digests. The interpreter build requires the parent repository. The Lean, Python algebra checks and interactive viewer can be run from just this directory.

## Occurrence · Report 06

Use the same versions and native binary as above. The following commands exit zero.

```sh
out=$(mktemp -d)
export LEAN_PATH="$out"
lean -o "$out/Origin.olean" Origin.lean
lean -o "$out/Motion.olean" Motion.lean
lean -o "$out/Occurrence.olean" Occurrence.lean
python3 occurrence.py
python3 native.py Return.obl
```

[Lean](evidence/occurrence.txt) checks the return criterion, erasure of two effective turns for target-based views, transport of two probes and the state-preserving choice lemma with its explicit duality alternative. The finite dimension classifications are paper proofs. [Exhaustive search](evidence/residuals.txt) performs breadth-first enumeration from the unknown initial target, classifies every continuation signature of depth two and independently checks flat counts and all stable candidates against the shear construction. [All 240 proper rank-four states with shortest words](evidence/residuals.json) use positive integer bit labels with adjacent coordinate pairs. [Native replay](evidence/return.txt) verifies all 16 generator-pair judgments and individual negative controls, using F9 on readings to check the conjunction of two hits. It supplies all possible starting targets as cases.

## Compulsory groups and composition · Reports 07 and 08

After the commands for Report 06 with the same LEAN_PATH, run

```sh
lean Forced.lean
lean Guard.lean
python3 forced.py
python3 guard.py
python3 cut_native.py
python3 sandwich_native.py
python3 native.py Crossing.obl Guard.obl
python3 render_occurrence.py
```

All exit zero. The three new Lean files have no admitted results or custom axioms. [Forced](evidence/forced-lean.txt) covers displacement, the order-independent comparison bit, weight telescoping and the local neighbor bound via conjugation. [Guard](evidence/guard-lean.txt) covers the threefold production identity and rigidity of words succeeding on a whole hit set. The spectral inequality, full parity classification, minimum characterization, ideal and observer reconstruction proofs are on paper.

[Actor search](evidence/forced.txt) exhausts all deletions and all reachable parity records through rank four, verifies triangle ranks, computes orbit-union deletions and checks the elliptic partitions at ranks six and eight. The high-rank tests do not enumerate all subsets of actors. [Scrambled table search](evidence/guard.txt) checks the reconstructed operations and every point-image pair. The code compares the entire equivalence relations induced by future nonfailure and by right ideals. The small multiplication table is saved [here](evidence/plane-monoid.json). [Native crossing](evidence/crossing.txt) and [native guarded return](evidence/guard-native.txt) check 15 and 16 judgments respectively, plus a one-by-one reversal of each. The former runs on all 16 targets and all nonzero actors and the latter uses all targets and all ordered pairs of the four generators.

[Interactive replay](evidence/occurrence-ui.txt) used the same local, offline Chromium and Playwright versions as before. A second enumeration in JavaScript independently compared all 32,768 deletion sets for the pair 1,2. Both tabs and their controls were exercised and inspected at desktop and phone widths. [Actor graph](evidence/actors-1220.png) · [Return test](evidence/return-390.png).

## Fixed-duration histories · Report 09

Continue with the preceding build and LEAN_PATH.

```sh
lean -o "$LEAN_PATH/Guard.olean" Guard.lean
lean Respelling.lean
python3 spelling.py
python3 native.py Respell.obl
```

All exit zero. [Lean log](evidence/respelling.txt) checks the mixed triple identity and substitution in every context, using only previously listed standard axioms. The constructive graph and infinite-tree arguments are mathematical proofs. [Exhaustive counts](evidence/spelling.txt) test all mixed triples through rank six, including impossible triples. The script aggregates by actual partial map through length 32 at ranks [two](evidence/spellings-2.json) and [four](evidence/spellings-4.json). For each rank in each length the JSON lists the number of nonzero effects, minimum, maximum and sum of multiplicities. Large integers are strings to avoid rounding. [Native](evidence/spelling-native.txt) tests seven mixed triples on all sixteen inputs by all four generator comparisons. All 28 controls individually reversed fail only at the reversed index.

## Continuing laws and probabilities · Reports 10 and 11

Use the same Lean, Python, Playwright and Chromium installations.

```sh
lean Mixture.lean
python3 continuation.py
python3 render_history.py
```

All exit zero. [Lean](evidence/mixture.txt) checks the rational variance identity and its rigidity implication using the standard axioms listed there. There are no admitted results or project axioms in this file. The mixture theorem, convergence, real-weight argument and entropy maximization are written proofs.

[Exact checks](evidence/continuation.txt) use rational arithmetic, direct composition of partial maps, all 6 and 240 components in ranks two and four, and a signed perturbation giving identical shorter frequency tables. The [rank two](evidence/weights-2.json) and [rank four](evidence/weights-4.json) files give exact counts through length 24. The field `pinned` gives the fraction of paths with a unique start, `distance` the total variation distance of uniform words from the projected path count, and `bridge` the largest discrepancy in the first-letter distribution for a prescribed effect at each rank.

[Offline browser checks](evidence/history-ui.txt) compare all 3,375 triple tables on all 15 nonzero inputs with the Python partial maps. In both viewports the controls and the integer counts for all 144 rank and length settings pass an independent rank recurrence. The [routes](evidence/history-1220.png) and [open future](evidence/open-1220.png) screens were inspected at both desktop and phone widths.

## Transport, repeats and the four-call test · Report 12

Use the same environment as above, including the built Occurrence.olean and the native executable B.

```sh
lean Transport.lean
python3 transport.py
python3 native.py Transport.obl
python3 render_history.py
```

All exit zero. [Lean](evidence/transport.txt) checks both directions of the frame conversion, common-input success and adjacent equality. Only the indicated standard axioms are used. The probability and coding arguments are written proofs. [Exact enumeration](evidence/transport-counts.txt) checks every four-letter word in ranks two and four, all repeat masks for every component, and 12,869 integer mass vectors of total mass one through eight on a fixed eight-point hit set. Of those, exactly 205 satisfy the four-test equality. The script also compares the two rational counterexample laws before and after translating to actual calls and generates [Transport.obl](Transport.obl).

[Native replay](evidence/transport-native.txt) compares the fusion of the first three pulled tests with the fourth on two lists of sixteen words. For the first list they agree. For the second they differ by generator c. All four generator readings of each case agree with prediction and each individually reversed judgment fails at only the required index. Native checks concern the underlying operations. The native interpreter is never used to assign probabilities.

[Browser replay](evidence/history-ui.txt) now includes a third tab. Independent JavaScript big-integer counts by composition agree for every nonempty effect rank at every length through 32, including the minimum and maximum multiplicities, effect and word counts. All controls passed at both widths. [Desktop](evidence/record-1220.png) · [Phone](evidence/record-390.png).

## Exterior crossings · Report 13

Lean 4.36.0 (611c117), CPython 3.12.14, the isolated native executable B described above.

```sh
lean exterior/Links.lean
python3 exterior/links.py
(cd exterior && python3 ../native.py Links.obl)
```

All exit zero. [Lean](evidence/links-lean.txt) checks the positive-column inverse and injective recovery, scalar incoming and outgoing braid expansions, strict square and involutive collision, using Std with the axioms reported there. No admitted proofs or project axioms. The general pairing representation, strict normal form and universal claims are written proofs. [Enumeration](evidence/links.txt) checks effective triples at ranks two and four, equal-effect pairs, parity, both oriented braid words and inverse crossings. The script generates Links.obl using the initial four-profile basis syntax of Respell.obl. [Native](evidence/links-native.txt) checks all four generator readings for eight test words against the predicted residue. Each of 32 judgments was reversed alone and failed at its own index. This is a check of the projection. Native binary turns do not implement integer storage.

## Effect fibres and precision · Report 14

Run here with Python 3.12.14 and g++ 14.2.0, assertions enabled.

```sh
python3 exterior/fibres.py
g++ -std=c++17 -O3 -Wall -Wextra -pedantic exterior/direct.cpp -o /workspace/scratch/proof-direct
/workspace/scratch/proof-direct > evidence/fibres-direct.txt
python3 exterior/check.py
```

Use a fresh temporary executable path if replaying elsewhere. All exit zero. [Subspace inversion](evidence/fibres.txt) uses all subspaces in ranks 2, 4 and 6 for length eight. [Independent rank-four program](evidence/fibres-direct.txt) checks all words effective from 1, counts full spans by endpoint, decodes both exteriors on every member of each representative full-span fibre, and sorts complete bit planes. [Cross-check](evidence/fibres-checked.txt) compares all histograms, independently replays the limiting precision witnesses and verifies plane lengths 1 through 10 against explicit word enumeration. [Full data](evidence/outside.json) uses detail tuples in order reduced length, reduced span, distinct records, words per record. Each histogram pair gives words per record then number of records. The general inversion and rate estimates are mathematical proofs.

## Strict decoder, native integer circuit and visual checks

Use the same versions and a writable LEAN_PATH as above. The first command builds the local dependency. Playwright 1.62.0 drives Chromium 156.0.8078.79 offline.

```sh
lean -o "$LEAN_PATH/Links.olean" exterior/Links.lean
lean exterior/Strict.lean
python3 exterior/circuit.py
(cd exterior && python3 ../native.py LiveLinks.obl)
python3 exterior/render.py
python3 exterior/plates.py
```

All exit zero. [Strict Lean](evidence/strict-lean.txt) proves factorization through pair cancellation for involutive actions and recovery of the origin and word on reduced paths satisfying the pivot hypotheses. No admissions or custom axioms. The written proof establishes how these conditions follow from the projected experiment and extends cancellation to arbitrary inverse edge transports.

[Native circuit](evidence/links-circuit.txt) runs 24 simultaneous three-call cases on the plane. Incoming links start at 0 or 3. A forward crossing selects the indicated pivot and adds three times that value to both other entries. The inverse sees only the current three bytes, compares them by subtraction with carry, and subtracts three times the minimum from the other entries. Only postconditions compare against supplied actors, origins and expected final links. All 13 judgments and their individual reversals pass. The generated file unrolls the three steps at width eight. The maximum entry on these trajectories is 147. This tests finite arithmetic on the indicated cases. The general decoder does not require a supplied duration.

[Browser test](evidence/outside-ui.txt) checks all feasible rank-four triples against Python, all exact eight-call summary rows, all 84 precision settings for each viewport, the forward controls and inverse display, invalid inputs and witness transfer. The integer tab uses BigInt. The other tabs embed the enumeration output from check.py and recompute pair equality modulo the selected power of two. Open [outside.html](outside.html) offline. The two plates are standalone [SVG 1](evidence/plate-1.svg) and [SVG 2](evidence/plate-2.svg) with corresponding PNG renders. Their text bounds and layouts are checked before publication.

## Local arithmetic and reversal · Report 15

Use the same Lean 4.36.0 and Python 3.12.14 with a writable directory on LEAN_PATH.

```sh
lean -o "$LEAN_PATH/Local.olean" direction/Local.lean
lean direction/Direction.lean
python3 direction/enumerate.py
```

All exit zero. [Scalar Lean proof](evidence/local-lean.txt) starts with the four-slot identity, zero axes and two-sided inverses, proves commutation, the three operator identities, and builds addition, its laws, and the associative distributive product on one orbit covering all values. [Direction](evidence/direction-lean.txt) checks the return argument on the two nonpivot link values. The model translation, disconnected cover, pair of complete-effect witnesses, and interpretation of the assumptions are written proofs. Only the standard dependencies printed in the logs are used. No admissions. [Enumeration](evidence/laws.txt) covers every parity-compatible reversible update on four labelled values with fixed zero axes. The two zero specializations have no choices. Each of the nine other input pairs has four available permutations. It also checks the disconnected order-six example. [Tables](evidence/laws.json) are indexed by row-major argument pairs. Entries give the images of 0, 1, 2 and 3 in that order.

## Report 16

Run from this directory with the native interpreter in B, as above.

```sh
D=$(mktemp -d)
export LEAN_PATH="$D"
lean -o "$D/Origin.olean" Origin.lean
lean direction/Orbit.lean
python3 direction/pairs.py
(cd direction && python3 ../native.py Orbit.obl)
g++ -std=c++17 -O3 -Wall -Wextra direction/unit.cpp -o "$D/unit"
"$D/unit" > "$D/output"
diff evidence/unit.txt "$D/output"
python3 direction/verify.py
```

[Lean output](evidence/orbit-lean.txt) records the three support cardinalities for arbitrary separated rows. [Native](evidence/orbit-native.txt) checks the first component of the turn against the predicted next position on all 225 ordered inputs by four separating comparisons. The second component is the old first by definition. Each of the four accepted judgments fails alone when reversed. [Independent replay](evidence/pair-tests.txt) includes all positive first-hit swaps at two loadings, distinguished silent swaps with the link suppressed, 6,750 ordered triples for the braid, 5,460 three-slot growth tests, and the six last modular collisions.

## Report 17

```sh
lean direction/Arrow.lean
python3 direction/depth.py
```

[Lean output](evidence/arrow-lean.txt) covers the abstract disjointness and reversal conditions and the obstruction from two distinguishable first letters on returning loops. [Exact output](evidence/depth.txt) checks Gaussian and quotient-ring collisions, all shorter fixed-start histories at the indicated cutoffs, the rank-four product control, all 37,448 nonempty paths from 1 through length five for its integer component, and the polynomial differences in section 3. Finite checks supplement the proofs. They do not prove claims at arbitrary horizons.

## Explorer, plates and bundle

```sh
python3 direction/browser.py
python3 direction/plates.py
python3 direction/bundle.py /tmp/Obelisk-direction.zip
```

The [offline explorer](arrow.html) uses JavaScript BigInt. [Browser tests](evidence/arrow-js.txt) use Python Playwright and Chromium on PATH. Each of three widths checks all 127 plane paths from 1 through length six under five laws against independent Python calculations. The test also covers 294 crossing settings, alternate examples, error recovery, a long input and viewport width. [Desktop](evidence/arrow-1100.png) and [mobile](evidence/arrow-390.png) captures show the default comparison. The [count plate](evidence/plate-3.svg) and [direction plate](evidence/plate-4.svg) also have PNG copies.

The last command needs a Git checkout and a fresh destination filename. It reads HEAD and the two pinned source trees named in build-native.sh. The resulting archive contains the report strand, F specifications, native interpreter and stand-in sources. It checks every Git blob identity before adding it and rereads every ZIP entry. START.md contains the no-Git build instructions.

## Report 18

Run from this directory with the versions at the top of this file and the same pinned B.

```sh
lean persistence/Cut.lean
python3 persistence/control.py
python3 persistence/native.py
(cd persistence && python3 ../native.py Idle.obl Split.obl DegreeTwo.obl)
```

All exited zero. [Lean](evidence/cut-lean.txt) checks four declarations without axioms. [Arithmetic](evidence/control.txt) includes both signs on all plane words through length six for every start, 3,375 rank-four braid tests and all 960 effective rank-four two-hit paths. [Native output](evidence/persistent-native.txt) includes 16 judgments with each polarity reversed separately, exit 2 with only that judgment rejected. The idle bit is supplied as a query, never inferred by assuming coverage. The two split-coordinate effect columns use produce with failure represented by zero. The six-bit signed circuit uses other, change and branch to compute both weights, multiply and accumulate, undo with supplied increments, and test against independent integer predictions. No general unbounded-integer theorem is inferred from these finite gates.

## Report 19

```sh
lean persistence/Degree.lean
python3 persistence/degree.py
```

Both exited zero. [Axioms](evidence/degree-lean.txt) give no dependencies on the common-square lemma and the standard propext, Classical.choice and Quot.sound on the distinct-letter reduction and fixed-loading degree theorem. No placeholders. [Finite audit](evidence/degree.txt) tests permutation lifts, projected groups and positive words. The auxiliary operator-order convention in both files reverses chronology.

## Report 20

```sh
lean persistence/Echo.lean
python3 persistence/histogram.py
```

Both exit zero. [Axiom list](evidence/echo-lean.txt) and [integer checks](evidence/histogram.txt) show the proof scope and exact counts. The Python test constructs the matching prefixes and runs both signed continuations on common-end pairs.

## Report 21

```sh
D=$(mktemp -d)
export LEAN_PATH="$D"
lean -o "$D/Links.olean" exterior/Links.lean
lean persistence/Join.lean
python3 persistence/join.py
python3 persistence/branch.py
(cd persistence && python3 ../native.py Anonymous.obl)
```

All exit zero. [Lean](evidence/join-lean.txt) records uniqueness for the format and its assumptions. [Exact arithmetic](evidence/join.txt) checks 3,238 pointed plane trees and 1,096 rank-four trees, including every interior split. It separately evaluates the full polynomials through four and two leaves respectively. [Native](evidence/anonymous-native.txt) checks all 48 pointed plane triples with both bracketings, 23 bits per incoming value, exact removal of the root change and recovery of the split. Four judgments pass and each isolated reversal exits 2 with only that judgment rejected. The independent full operand restoration is in Python and the written proof.

## Report 22

```sh
lean persistence/Half.lean
python3 persistence/midpoint.py
(cd persistence && python3 ../native.py TwoBitsOnEdges.obl Halves.obl)
```

All exit zero. [Lean](evidence/half-lean.txt) proves midpoint injectivity and the lower divisibility bound with propext and Quot.sound. [Finite trials](evidence/midpoint.txt) cover each unary orbit by a transient length and cycle period. The stride rows are periodic after the transient with period dividing twice the cycle period, so the finite comparisons suffice for those orbit types. [Native](evidence/midpoint-native.txt) verifies five judgments on actual rank-four probe changes and fifteen on the finite bit promises. Each reversed judgment alone exits 2 with the corresponding index rejected. For each depth the native control includes the promise flag, and the masked answer outside its promise is zero.

## Whole replay for 18–22

From this directory with the pinned interpreter in B, Lean 4.36.0 (611c117), CPython 3.12.14, Rust and Cargo 1.90.0, Chromium 156.0.8078.79 and Playwright 1.62.0.

```sh
bash persistence/replay.sh --visual
```

Omit --visual to run just the proofs, arithmetic and native controls. The commands regenerate native programs, visual captures and plates in place from source. [Browser results](evidence/boundary-js.txt) cover the entire 4,334-tree set of Report 21 with independent JavaScript and Python arithmetic, eight midpoint depths, six examples, invalid inputs, 16 leaves and the inverse controls at three widths. [Desktop](evidence/boundary-1120.png) · [Mobile](evidence/boundary-390.png) · [Return plate](evidence/plate-5.svg) · [Join plate](evidence/plate-6.svg). The browser reconstructs both child columns from the uniquely recovered tree. The direct matrix algorithm in join.py restores both operands without reconstructing the word or tree. The archive command in the previous bundle section now includes this continuation and its replay instructions.
