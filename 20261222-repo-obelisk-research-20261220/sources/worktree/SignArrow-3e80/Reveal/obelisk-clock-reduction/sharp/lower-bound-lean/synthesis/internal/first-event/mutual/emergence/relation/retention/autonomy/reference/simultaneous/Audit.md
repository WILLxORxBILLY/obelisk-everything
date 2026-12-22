# Proof and replay audit

[Manuscript](Report.md) · [Kernel source](Synchronization.lean) · [Axiom log](Synchronization.log) · [Recheck result](recheck.log)

## Scope

The attempted implication from the port sentence alone is refuted. Active common exchanges preserve relative placement. Restricting the anchors to disjoint raw pairs rules out that counterexample for a one-exchange update. Both hypotheses are visible in Tandem.intrinsic. Admitting the two branches without specifying the branch, across every common frame, gives a separate question about information available independently. Requiring that the subsequent record be invariant gives a third question about genuine collisions. The three conclusions have different quantifiers.

The top-level proof combines the frozen parent with the new namespace files. [Lockstep.lean](Lockstep.lean) is the incremental version. The separate namespace fragments are included for reading and assembly. The hash of the integrated source is `baa2d6f126a46e42d31a023324df6a2cd5318eca594b1c4688210be4adf6010a`.

| Obligation | Evidence |
|---|---|
| A guarded inhabitant, finite private alternatives and unique raw triples | RationalPorts.sentence, Raw.selectL, Raw.selectR, Raw.survives in the integrated source |
| Distinct changes require no independent action | Tandem.intrinsic, stable, least, alternatives |
| Nonstationary synchronized counterexample | Pulse.active, synchronized, alternative and EndToEnd.counterexample |
| Two branches realized by the same operation on sets | Pulse.leftRule, rightRule, Witness.oneRule, allStates, disjoint |
| Common information, arbitrary target | EndToEnd.commonLaw and anyCommon |
| Every prescribed nonempty finite set of rational roles has infinite repair cost | Landmarks.free, noTag, noFiniteSet, countableRepair |
| Exact invariant quotient and optimal mark | Witness.fiber, maximal, agreement, bit, repair, oneBit, classify |
| Infinite history of the invariant record cannot see the phase | EndToEnd.forgotten |
| Recovery after the actual update | EndToEnd.noErasure |

The coset formulation is the written identification of the checked finite-chain relation. The group expression uses right multiplication of a frame by powers of the relative map. The displayed positive and negative results concern exact deterministic readings. A finite tag is any additional function of the world with finite range, unconstrained by who can generate it. The countable upper bound permits coding rational triples. The marked bit is a separate equality test on live ports. No physical interaction, clock, stochastic model, or time orientation follows from the algebra alone.

## Environment and kernel

The original guarded signatures were checked against the read-only v7 files. [Query record](queries) includes the topic, synchronization, rigidity, diagonal action, transport, independent motion, exchange, overlap, continuation and recovery. In particular the closed-route warnings concerning joint laws from local charts, geometry alone, and reversible transport are respected. The signed four-state contexts and reference-bearing comparison theorems have extra structure. The proof here uses the port exchange and recovery theorems directly.

[Probe.lean](Probe.lean) imports Obelisk and instantiates the guarded fourth-port and continuation results. The cache and environment are in [cache.sh](cache.sh). The full source was checked as one file using Lean 4.36.0, one thread, warnings as errors, with outputs under this study. The integrated 933 propositions include 847 earlier propositions and 86 new ones. The 949 axiom reports include 16 extra dependency checks. All use at most propext, Classical.choice and Quot.sound. The [audit script](audit.py) checks declarations, proof logs, forbidden placeholders and receipts. The Lean kernel checks the mathematical proof.

## Exact experiments

Before the new runs, the previous archive [SharedReference.zip](SharedReference.zip) was compared to its [pinned digest](upstream.sha256). Its adversarial controls were replayed in a scratch copy, including the nested BoundaryLaw controls and the previously rejected input. [Prior run log](prior.log) and [replay script](replay-prior) reproduce the controls. The imported sources are rechecked in the combined file. The [before](before) and [after](after) lists match on 728 previously sealed entries.

[Experiment script](trial.py), [engine identities](engines.sha256), [contract](contract.json), [manifest](computation/manifest.json), [tables](computation/table.json), [verified results](audit.log).

* The native projective operator applied the two anchor exchanges in order to five input points through powers 1 to 16. The rational matrix recurrence was checked independently. The sixteenth [checked native result](computation/native/power16.checked.out) still distinguishes points extremely close in floating point.
* The recovery experiments used frames of the form p raised to exponent z, with or without right multiplication by the left involution. Windows have 2, 4, 8 and 16 exponents. Both private choices and both coupled phases are included. Thus the largest run has 256 worlds. Windows are open, with no fictitious periodic identification. Each finite compatibility component has as many possible left frames as exponents. Comparing different worlds in a component does not represent iterating the coupled physical operation.
* The full 48 recovery instances ran through both engines. Every native calculation was repeated with its requested SHA-256. The [invariant reading](computation/native/unordered16local.out) leaves two targets per fibre. The [one-comparison repair](computation/native/compare16local.out) and [joint control](computation/native/raw16local.out) resolve every case. The generic auxiliary probes encode the rank of a target within its fibre. The minimum is independently cross-checked by counting distinct targets per attained record.
* Eight local memory tests use the one allowed action that flips the phase. At 256 worlds the [invariant record](computation/native/invariant16local.out) has 128 classes. The [raw record](computation/native/raw16memlocal.out) has 256. These checks supplement the infinite-horizon proof.
* [Display tests](test.cjs) replayed 477 dynamic views across nine widths, checking exact numerical labels, state restoration, agreement of output counts and the control alternatives. The static fragment checks passed. This is a DOM simulation without browser pixel inspection. The depth of the compatibility diagram encodes which branch relates two readings. No spatial metric is inferred.

## Reproduction

Run `sh Recheck.sh` in the extracted study on the same workstation. [Recheck.sh](Recheck.sh) uses the installed pinned tools and v7 cache read-only, writes temporary output under the study, compares kernel logs, replays the nested controls and recomputes the native and display checks. It runs no Lake commands. The toolchains and external caches are not part of the archive.
