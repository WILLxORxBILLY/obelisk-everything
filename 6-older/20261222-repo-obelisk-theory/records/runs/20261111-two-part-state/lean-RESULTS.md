# Lean results: a two-part state, a field that falls off, and back-action

Agent-written 2026-11-11 by the theory prover (alpha-trion, Opus 5.5) for the Claude Code session `62d1a55c`. **No tracker issue**: Will's rules for this line of work do not use the tracker; the brief says so. Nothing here is adopted, nothing is committed, and no theory text, approval carrier or existing Lean file was changed.

Module: `theory/proofs/lean/Obelisk/TwoPartState.lean` (namespace `Obelisk.TwoPartState`, imports `Obelisk.ConeField`), outside the build root. Axiom report: `theory/proofs/lean/check/TwoPartStateAxioms.lean`. No step was added to `theory/proofs/reproduce.sh` (the brief said to write nothing else).

## What is Will's and what is not

His: cells are fixed places (W-090); expression sits in the space and the cell is the unit of space; the angle test from A is out (W-091); the inclusion bar (a measurement enters only as a geometrically meaningful rule or with a testable hypothesis); no theory term is called "distance"; no landing or aperture rule. His sentence, typed in the Gemini thread, turn 9: "a cell can be highly excited and still not update its priors". That is a statement, not a ruling.

Everything else is the agent's: each definition is an ADDED candidate encoding, and its docstring names the hypothesis it encodes (or says "none: a tool only") and what would test it. The module uses no `Interior.pair`, `fromA`, `pairKernel`, `pairGen`, `resultant` or dual interior. The only ConeField items it uses are ones that file's own note lists as not resting on the angle test: `Innards`, `Generator`, `kernelGen`, `kernelGen_append`, `Innards.reweight`, `FollowsResponse`, `placeValue`, `responseRun`, `response_local`, `Coupled`, `coupledRun`, `coupledRun_follows`, `oneWay_state_driven`, `readResp`, `oneLattice`, `weightFromState`, and the witness points `qAxis`, `qLeft`, `qRight` with the innards `ISym` and `IAxis`, used as data only.

## 1. One-part laws cannot carry his sentence

**Picture.** A fixed place holds one dial. Before: the field at the place climbs higher and higher, and the dial is the only thing the place has. If "how excited" is what the dial reads and "updating" means the dial moves, then every rise in excitation moves the dial, so the place updates every time it is driven harder. After: give the place a second, slower dial behind a latch. The first dial follows the field and can climb without limit. The second dial moves only when the latch opens, so it can sit still the whole time. Only the second picture has room for his sentence.

**The class, stated exactly.** A *one-part* description: the place's state is one object `e : E`; its excitation is some reading `exc e : ℝ` of that object; and *updating* is any change of the object (`Updates s n := s (n+1) ≠ s n`). "Highly excited" is taken as strongly as possible: from any moment on, the excitation passes any level at some later moment (`ExcitedWithoutBound`).

**Proved.**
- `excitation_change_is_update`: whenever the excitation changes, the state changes.
- `one_part_excited_updates`: a place excited without bound updates again and again, from any moment on. So no place in this class is highly excited without updating.
- `one_part_update_iff`, `one_part_same_excitation_same_updates`: if the state *is* its excitation (the reading is injective), the place updates exactly when its excitation changes, and two places with equal excitation histories update at the same moments.
- The two usual law classes fall inside it. Memoryless, where the next state is a function of the present field value alone (`FollowsMemoryless`): `memoryless_no_priors` (two places reading the same value now are in the same state next, whatever their pasts, so nothing of the past survives a step) and `memoryless_driven_updates` (if the state registers the field, a place driven without bound keeps updating). State and field (`FollowsLaw`, the one-place form of `ConeField.FollowsResponse`; `followsResponse_iff_law`): `registering_driven_updates`. A law that does not register the field at all (`resp e x = e`) leaves every place's history the same whatever the field does (`no_trace`): the place is not excited in any sense its state carries.

**What this is and is not.** The impossibility is close to definitional, and I am saying so. What it shows is where the line falls: his sentence can only hold if "update" means a change of *part* of the state rather than of all of it. That is a second part. Nothing here says what the parts are.

**Two parts** (`TwoPart`, `twoPartStep`, `UpdatesLasting`). There is a fast part, set at once by `drive` from the fast part and the field value, and a lasting part, changed by `learn` only when `gate` holds. `drive`, `gate` and `learn` are free parameters. Under ConeField's response law this is just the state type `TwoPart` (`followsResponse_iff_law`). Proved for every choice of the parameters: `fast_driven`, `last_of_gate_shut`, `gate_shut_lasting_constant` (if the gate stays shut, the lasting part is constant whatever the field does), and `fast_same` (the fast part never reads the lasting part).

The witnesses use one law, `wStep`: the fast part reads the field; the gate opens when the reading falls below what the lasting part holds (a mismatch with what was taken on); when it opens, the lasting part takes the reading. This is a witness and is not put forward as a law.
- `excited_without_updating`: with the field at `n` at moment `n`, the fast part is without bound and the lasting part never changes.
- `gate_can_open`: with the field held at −1, the lasting part does change (at moment 1). So the gate is not idle.
- `same_excitation_different_updates`: two places, same field, same fast start, lasting parts 0 and 5. Their excitation histories are equal at every moment, yet at moment 0 one updates and the other does not.
- `witness_not_one_part`: no one-part description whose state is its excitation can reproduce that pair.

**Hypothesis: a place's state has two parts**, a fast part driven by the field and a lasting part changed only through a gate. **Test:** find two places with equal excitation histories and different lasting changes, or a place excited without bound whose lasting part never changes. Either one refutes every description whose state is its excitation.

## 2. A field from the innards that does not use A

**Picture.** Before (the pairing field, now out of the theory): two facts of weight 1, a quarter left and right of the axis at half height, and one fact of weight 2 on the axis at half height made the same field everywhere, so the outside could not tell them apart. After (a field that falls off with separation): at the fixed place half-way up and three quarters from the axis, the pair reads 13/10 and the single fact reads 32/25. The arrangement now shows.

**The class.** Separation is the Euclidean length in the ambient space, `sep p q = √(‖x−y‖² + (h−h′)²)`. It is written out because the product norm on `Point` is not Euclidean. It is mathematics, not a theory term, and is not called "distance". A profile `k` is in the fall-off class `Decays` when it is positive on [0, ∞) and strictly decreasing there. The kernel is `sepKernel k p q = k (sep p q)`. The one concrete instance is `invSq s = 1/(1+s²)` (`invSq_decays`, `sepKernel_invSq`), and the field is `falloffGen = kernelGen (sepKernel invSq)`. Nothing in it reads a line through A.

**Proved.**
- (a) `falloffGen_append`: superposition (from `kernelGen_append`).
- `falls_off`, `falls_off_field`: for any profile in the class and a fact of positive weight, the nearer of two points reads strictly more.
- (b) `same_wsum_different_fields`: `ISym` and `IAxis` have the same weighted sum of points `∑ wᵢ qᵢ` and the same total weight (2), yet their fields differ: 13/10 against 32/25 at `toPoint (basePlace 0)`.
- (c) `outside_tells_apart`: on ConeField's one-place lattice at that place, the reading response gives states 13/10 and 32/25 at moment 1, from any start.

**Hypothesis: the field falls off with separation from what sits inside the cone. Test:** places at different separations from the same innards read different values (`falls_off`), and innards with the same weighted sum but a different arrangement read differently somewhere.

**Not established.** That 1/(1+s²) is the right form; that the outside can read *everything* about the innards (only one pair is told apart here); any statement about places that are not on the lattice.

## 3. Back-action makes look-alike innards part

**Picture.** One fact of weight 1 sits a quarter from the axis at half height on the near side (`JNear`). One fact of weight 8/5 sits at the mirror point on the far side (`JFar`). The far fact is heavier by just enough that, at the one fixed place, both read 4/5 (`lookalike_on_lattice`). Elsewhere they differ: at the centre of the base they read 16/21 against 128/105 (`lookalike_differ_elsewhere`). Before (one way): if the inside ignores the outside, the place sees 4/5 from both forever and cannot tell them apart. After (back-action): if the inside answers the state of expression, here by setting each fact's weight to the place's state, the compensation is undone, and at the next moment the place reads 4/5 from one and 1/2 from the other.

**Proved.**
- `oneWay_lookalike_same_history`, the general result: for any coupled system whose update ignores the state, if the two innards' own courses give the same field at every lattice place at every moment, the state histories are identical at every place and moment.
- `oneWay_lookalike_instance`: the case of the two facts above with the inside held still (`oneWaySys`).
- `backAction_parts_lookalikes`: under `backSys` (fall-off field, reading response, ConeField's `weightFromState`), from state 1, the states agree at moments 0 and 1 (1, then 4/5) and differ at moment 2 (4/5 against 1/2).

**My choice, stated.** The back-action update `weightFromState` is a labelled witness and is not put forward as a law. It parts the two because it *sets* the weights rather than scaling them. An update that scales every weight by the state would keep them alike, because of superposition. So the witness shows that back-action *can* part look-alikes. It does not show that every back-action does.

**Hypothesis: the inside responds to the state of expression. Test:** innards that look alike on the lattice give identical histories under every one-way update (proved), so look-alike innards seen to come apart are evidence of back-action.

**Added 2026-11-13 (alpha-trion for the Claude Code session `b7231f99`, tracker #211; agent wording; from the recheck in `review.md`, finding S3).** Any two innards can be tuned to agree at a single place, so the look-alike is cheap; the general content is the one-way theorem (`oneWay_lookalike_same_history`). The same sentence is in item 4 of the module header. No proof changed.

## Choices made by the agent

- One-part is "update means any change of the single state", with excitation a reading of it. The memoryless and state-and-field classes are shown to be special cases. I did not try to formalize "one variable" in any other way.
- "Highly excited" is taken as excited without bound. **Corrected by the lead after review:** a weaker reading (excitation above a fixed level) does not give the same results: a one-part place held constantly at a high level does not update, so for constant excitation his sentence already holds in one part. The result is about driven, changing excitation, and about defining "update" as a change of a lasting part.
- The witness gate is "the reading falls below what the lasting part holds". I chose it because it does not depend on magnitude, which lets excitation grow without the gate opening.
- The witness places and points reuse ConeField's (`basePlace 0`, `qLeft`, `qRight`, `qAxis`) so the comparison with the earlier pairing result is like for like.
- There is no tie between the fast part and activation. L2 stays given from outside (W-055, W-082, W-083).

## How to check

From `theory/proofs/lean`, with `~/.elan/bin` on the PATH: `lake build Obelisk.TwoPartState`, then `lake env lean check/TwoPartStateAxioms.lean`. No cache download is needed or was run.

## Build record

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, Mathlib as pinned (`v4.34.0`). Repository HEAD `ce12dcf` (the build is of the working tree; `ConeField.lean` and other imported modules are uncommitted).
- `lake build Obelisk.TwoPartState`: success, 8961 jobs. 47 warnings, all from upstream modules and none from `TwoPartState.lean`. The `lake env lean Obelisk/TwoPartState.lean` check also printed no output. Log SHA-256 `18878e177ba85c641971ebd532130cabab47b921c71612ffa4d5e8104030a2fd` (log kept in the session scratchpad, not in this folder).
- Declarations: 72 in source (23 definitions, 1 structure, 48 theorems and lemmas). The environment scan finds 117 constants in the module: 114 public, all listed in the axiom report, and 3 private match auxiliaries of `lawRun`, which cannot be named in `#print axioms`; `lawRun` and its equation lemmas, which use them, are listed.
- Axiom report: 114 checked. 19 depend on no axioms; 89 on propext, Classical.choice and Quot.sound; 4 on propext alone; 2 on propext and Quot.sound. No `sorryAx`, and nothing outside the three standard axioms. Output SHA-256 `4592d9619955a00cc5c2ed16a74617e7c68f2d51db14052c5e0fef101cc6bb87`.
- No `sorry`, `admit`, `axiom` or `native_decide` anywhere in the change. File SHA-256: module `8fb7d6c5…5649`, check file `3830cbc8…b9f7`.


## Review

`review.md`: pass with changes (one wording-blocking, three should-fix). Applied by the lead in the module's comments and here: the excitation reading, the definitional nature of the dichotomy, and the scaling limit of the back-action witness, now also in the Lean text. No proof changed; rebuilt and axiom-checked after the edit.
