# Multiscale Geometry and Learning · IX

**The product is a displacement. The later answer is a difference between two displacements. The phase is where the carrier is.** This revision replaces the Rev C gate network, flip-flops and delay chain with a moving mechanical register. The proposed device needs forward shaft work and passive retention. It has no logic IC, electronic state, volatile latch, timed pulse, detector service or command sequencer.

**Unbuilt research design.** Native here means that the observable update realizes the ordinary-turn comparison law on the declared service. Contact geometry physically implements conjunction and alignment implements otherness. The mechanism still embodies fixed logic, ordering and writable data. A real drive, fitted material interfaces and measured retention are outstanding. There is no claim of a fabricated device or that physical autonomy follows from the native algebra alone.

[Interactive atlas](atlas.html) · [Print plate](Plate.pdf) · [Theorem and counterexamples](THEOREM.md) · [Assembly STEP](mechanism/IX.step) · [Build and qualification](BUILD.md) · [Parts](BOM.csv) · [Markings](Markings.pdf) · [Source ledger](SOURCE.md) · [Handoff](HANDOFF.md) · [Reproducible ZIP](Obelisk-Scale-IX.zip)

![Exploded view from the proposed CAD assembly](IX.png)

## One moving record

A carrier with a removable pin X passes a guide Y. Only the encounter XY moves slide N outward. At the pending port neither input is in contact. A later guide sets R to T. A flag fixed to N looks through two openings at a stripe on R. The relative reading is D=N⊕R. Combining N with D returns T. The machine physically exposes the relation and a direct check on the answer. It does not actuate the full grade-level inverse.

Two arms cross four sectors containing the four Y,T settings. One loaded revolution covers the eight triples. Travel between encounters can pause. No elapsed-time threshold determines an answer. The angular order is still essential. All valid inputs are possible in the open passage model. A fixed loaded disk runs a periodic task.

**Causal reuse.** Fit just one product writer on the disk and each arm can carry a product to four successive target probes before replacement. In a stronger matched calculation, remove all product writers and start with opposite registered N values. With the same subsequent hardware and target sequence 01010101, the relative readings are **01010101** and **10101010**. This rules out output determined by the current guide settings alone. The test assumes retention over the observation. It can be repeated on a future specimen using the alternative layouts in BUILD.md.

**A physical limit.** Fixed independent one-sided pushes compose to a clamp on each material slider. A clamp applied twice gives the same result as once. Thus no rearrangement of those guides can produce a material period-two orbit across whole revolutions. Different arms can carry alternating records past a stationary observer. The machine can reuse and transport data, with no claim of spontaneous learning or unbounded new behavior.

## What was checked

* The historical interpreter passed 1,626 judgments across two native fixtures. Lean reports 30 component theorems including 16 new ones. General results and physical assumptions are separated in THEOREM.md.
* Of 1,024 possible input layouts, 720 can be inferred uniquely from a complete output trace. The all-zero product leaves 19 indistinguishable assignments per target layout. All 48 complete challenge layouts survive one known erased pair.
* The pair-only observer needs eight readings for one substitution corrected and doubles rejected. Seven positions were sufficient for the previous unrestricted code. All 56 single substitutions recover and 196 double substitutions reject. This is a **reader contract**. A slipped slider can cause a valid wrong record. No automatic decoder, repair drive or electronic alarm is fitted.
* The solid audit checked 1,225 pairs at the parked pose. DXF geometry was used for contact extrema, cross-lane checks, 1,024 stroke challenges and complete loaded travel. The drift proof needs registered mechanical bounds. The 8 mm stroke has a sharp independent-marker error threshold of 2 mm, with 1 mm comparison margin under the proposed 1.5 mm total marker budget. No measured tolerances or loads are claimed.

![Geometric travel and error bounds](Plate.png)

## Matched resources

| Model at the same delayed data ports | Paid resources |
|---|---|
| Deterministic state-space or future-equivalence machine | Seven semantic states, ≥3 unrestricted binary coordinates including phase. At a common F location at least two answer bits are needed. One bit retained from XY suffices through subsequent HOLD probes. Inputs, sampling, write actuation, retention and direction must also be supplied. |
| Threshold network | One threshold for AND, two threshold indicators of sum ≥1 and sum ≥2 and one more threshold for their difference give XOR. Two retained answer bits plus phase and an acquisition interface are still needed. If unrestricted protected storage is required, the same seven-position minimum of VII applies. Four binary markers with pair-only observations require eight reads regardless of implementation. |
| [VIII](../08/README.md) | 465 fitted positions, eight circuit boards, seven relays, 56 Mesh logic packages, 22 flip-flops, 15 RC stages and electrical drive, sensing and verification. Includes active single-cell repair and a failure stop. |
| IX | One bed, shaft, two bearings, two arms on a single beam, four friction-held slides, two flags, 16 guide pieces installed in the default trial, five downward pins, two posts, rails, covers, fasteners, ten input choices, positional phase marks, shaft source, support and guard. Eight observer comparisons per protected sample and any digital decoding are extra. See BOM.csv. |

The comparison is the semantic interface. The systems differ in protection, diagnostics, physical history, clocking and I/O. IX has an assumed drive resistance bound of 0.790 N m, equivalent to ≤4.964 J shaft work over one forward turn under that premise. Count startup, motor losses, programming, readout and test costs separately. There is no measured efficiency or reliability advantage.

## Replay

Extract the ZIP, enter Obelisk-Scale-IX and use the versions in SOURCE.md. Supply Lean and Rust on PATH. Install Python requirements in a clean environment. The pinned Rust interpreter and its dependency sources are vendored. No firmware is installed on the apparatus.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
sh replay.sh
~~~

Use CHECK_BROWSER=1 for the additional Playwright checks at three widths with Chromium at /usr/bin/chromium. CHECK_CAD=0 leaves the supplied STEP and DXF audits on and skips geometry regeneration. Set REPLAY_PARENT to choose a writable scratch directory. The full replay uses CHECK_CAD=1 and CHECK_BROWSER=1. It checks Lean output, native replays, exact enumeration, the original and regenerated solid assemblies, independent guide execution, clearance and tolerance calculations, synthetic bench receipt, plate and atlas. The full build can take a few minutes.

Optional exploded-view regeneration in a separate working copy uses python mesh.py body.json then blender -b -P render.py -- body.json. Repackage from the repository with python package.py using the pinned Git objects and Cargo cache. The displayed rendering and supplied geometric files represent the design only.
