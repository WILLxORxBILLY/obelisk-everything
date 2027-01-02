# Reproduction and source ledger

## Replay

Verify release/SHA256SUMS inside release. Unzip the package and run these commands inside Obelisk-32. Python 3.12.14 with assertions enabled suffices for the standalone path. The archive contains the individual output receipts.

~~~sh
sha256sum -c SHA256SUMS
python -IB replay.py
~~~

For the extended path export LEAN as the absolute Lean 4.24.0 executable, OBELISK as the Rust obelisk-lang reader from [27](../27/Replay.md), and REPO as a clone containing the pinned Git objects. The tested interpreter SHA-256 is 2c5b851da6d42f8bc592162f5541f6a03eaa8c0b44d48a1b5d93e1401e528603. Each missing dependency is reported as SKIP. The separate browser check uses Playwright and system Chromium. Repack from a clean directory with the same Python and zlib versions.

~~~sh
python -IB replay.py
"$LEAN" --trust=0 -DwarningAsError=true Pulse.lean
python -IB native.py --run
python -IB browser.py
python -IB pack.py
~~~

All of the above checks exited zero here. After repacking, optionally run python -IB matrix.py --export in a disposable extraction to obtain comparison.bin. It is row-major, little endian, 402 bytes per 3,209-bit row with high padding zero. The expected SHA-256 is in [matrix.txt](matrix.txt). The axis order is the six split-space units, the four G tags lane by lane, the four F tags lane by lane, the nine markers and the three station tag dictionaries in insertion order. Use the supplied generator to preserve that order. Relative links outside this directory use the parent repository.

## Checks and limits

| Evidence | Scope |
|---|---|
| [lanes](lanes.py) | Every pair of six-bit cold probes, coverage through rank three, each source and lane, both directions of gate and flag edges, all reachable instantaneous lane cuts |
| [delay](delay.py) | Separate positive grant and commit, all one-lane interleavings including release at any cut, a delayed loser, the restart invariant and a duplicated-grant control |
| [ring](ring.py) | Generates station tags and branch relays. All 780 choices of frame, port permutation and vector of successful lane choices over three laps. Includes a split-source example on frame 3 |
| [matrix](matrix.py) | Constructs the full global pairing, checks every arm's hit endpoints on the encoded classes, the gate, latch and flag incidences and 299,452 controller branch and veto cases. This uses the station compiler. It checks the assembled geometry against the intended symbolic logic |
| [trace](trace.py) | Generates 112 six-lap traces from productive transitions, checks common load indices, outputs and costs. Representative interleavings. The all-order result is a proof by invariants in Machine.md |
| [Pulse.lean](Pulse.lean) | Bare involution bounce, cold two-step reversal, Boolean valve, exhaustive kernel reduction of the instantaneous one-lane tree including arbitrary release, progress from descent, and the equal-view induction. No sorry or native_decide. The [axiom report](lean.txt) lists propext, Quot.sound and Classical.choice where used. The dimensional proof, entire distributed composition and sharp work bounds are mathematical proofs without full Lean formalization |
| [Capture.obl](Capture.obl) | Native value computation on the eight-axis projection of each lane. G projects to a on open and a+k on parked, with $B(k,m)=1$. Recompute load, held load, unload and parked idle on 84 actor-lane cases. Check all eight coordinates at all stages by dual comparison, four rails and a negative covers test. [109 judgments and rejected mutations](native.txt). Replacing a hold guard and splicing another actor into one rail pair each exit 2. This interpreter does not enact the stationary circuit or authenticate a source |
| [Atlas](Atlas.html) | Offline playback of two actual compiled laps for every frame, fast and draining orders, low and high winning indices. [Browser checks](browser.py) include both deadlines, mobile layout and invisible substitution. The spare switch changes the interpretation under the proved projection. It is not an experiment with two physical bodies |

## Dependency map

[sources.tsv](sources.tsv) pins 67 path, revision, Git blob and SHA-256 records. The 53 inherited pins follow [31](../31/Replay.md). The 14 new ones bind the directed-control antecedents and exact 31 target to 131f4186. Local provider mirrors of 7ccb1c6e, 92efb2c0 and 131f4186 are accepted only under full tree equality in replay.py. The copied prior30.py and prior31.py match the earlier frame.py and protocol.py. Historical checks establish source correspondence, without adjudicating unrelated source claims.

* Reg, Dict and Guide, F1–F22 and 27/Register identify the original 32 words. F2 self-silence yields bounce and reversible clearing, F7–8 give profile addition and pairing, F9 gives conjunction, F12 distinguishes the formulation, F14–16 separate output from provenance, F18–19 supply action and crossing, F20–22 discriminate continuations. No new lexical primitive is required. A stationary single-guard installation, a suitable comparison form and its service are operational assumptions.
* S12 §4.1 gives the December 21 algorithm. Delete the earlier recurrent-supply assumption, retain two opposite frames with identical offered actor and use F16 to expose failure. Add separate incidence, then remove guarding to get an avoiding orbit. With one guard, test every indistinguishable miss and derive the spatial bound. Finally remove original occupancy while retaining the whole execution record. The hidden substitution survives. S14 and the shared S0, S1 and Six11 records constrain which conclusions may be promoted to primitive laws.
* [18](../18/Feedback.md), [19](../19/Control.md), [20](../20/Theorem.md) already supply directed control, the involution obstruction, clique orientation and serialized service. [21](../21/Shared.md) separates individual deletion from numerical agreement. [30](../30/Rigidity.md) and [31](../31/Fairness.md) give the comparison chart, target and external visitation problem. The contributions here are the adaptive cold-guard lower bound, matching autonomous reusable capture, its composition and the exact work envelope in this model. Earlier signed, quantum and real-valued architectures are not implementations of this interface.
* Fixed0–6 distinguish calibration, hidden reuse, physical locator and private token. No extra reference body, measurement probability, real-time service, hidden-body continuity or Hilbert realization is inferred. The original calibrated source representation, initialized seam, separate incidences and delivery contract are supplied.

## Prior art

Targeted primary-record and abstract checks, without a global priority claim. [Dijkstra 1974](https://doi.org/10.1145/361179.361202) is prior work on distributed cyclic control. We initialize a legitimate state and make no self-stabilization claim. [Sparsø 2001](https://orbit.dtu.dk/en/publications/29b028bf-26fd-408a-8ab7-37a8ca4d7fd8) covers asynchronous four-phase and dual-rail protocols. Ready and return-to-empty logic, token passing and dual-rail coding are established methods. [Chaney and Molnar 1973](https://doi.org/10.1109/T-C.1973.223730) and [Marino 1981](https://doi.org/10.1109/TC.1981.6312173) address physical arbiter and metastability limits. Treating a local choice as eventually committed is substantive. No gate-level bounded-time resolution follows. The avoiding-cycle criterion is elementary finite-state reasoning. The argument here depends on the specific reversibility, charge and single comparison constraints of the installed turn family.
