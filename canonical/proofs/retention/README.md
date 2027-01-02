# Retention compatibility replay

The historical retention sources import four modules that are absent at their recorded module paths in Git tree `0b49eb63260b413613f7b46c55c70ae35fd457d9`. This replay reconstructs part of their environment from public definitions and signatures. It keeps replacement modules in a temporary directory and preserves the archived sources byte for byte. [Historical import routes](../../MODULES.md)

The archived v7 theorem ledger at blob `177893ea1d8e90d06af90d4e07a78a1e78c77853` gives the signatures of `Seed.both`, `Seed.onlyPair` and `Seed.closed`. [Seed.lean](Seed.lean) proves that interface against the public exchange law at the same tree. The exchange implementation is rooted at `3-studies/otherness/Otherness-Discoveries-2006/input/Exchange`, with `Axiom.lean` at blob `1e4d6821c696dc12a32b728c3fd97bc60a7991ec` and `Derive.lean` at `9fe1543e77048df7267ae5956417b2fa5c9e1900`.

- `both` exhibits the identity and the flip on a Boolean carrier. Two distinct anchors exhaust the carrier, so the condition for an additional sample fails and every admissible sample is the second anchor.
- `onlyPair` retains the third-port hypotheses in the archived signature. The public fixed-point theorem then applies to each ordered pair of distinct anchors, and the diagonal acts as the identity by definition.
- `closed` treats the cases separately. If a third port exists, induction on the term and `onlyPair` preserve membership in the two-element hull. If no third port exists, membership follows because the pair exhausts the carrier. The conclusion here is closure, which also holds for the Boolean flip where the anchors move.

The reconstructed rule table and term constructors are defined explicitly. The repository contains the historical signatures and client reductions. The original implementations of those definitions remain unavailable at this pin.

Use Lean 4.36.0 at commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` and a built Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with its dependency cache. The Linux runner uses Bubblewrap to compile each module with one worker, offline, from an empty build directory.

```sh
bash canonical/proofs/retention/replay.sh /path/to/lean-toolchain /path/to/built/mathlib4
```

The default replay builds the Seed compatibility module and extracts the archived declarations of `Return.seedCases`, `Anchors.generated`, `Anchors.hull`, `Anchors.still` and `Anchors.singleton` from `AnchorUse.lean` at blob `4eb7b64bd9ed85f7d699f00a90278498138085dd`. The extraction keeps the declaration bodies, restates the namespace openings needed by those declarations, and omits `Anchors.separation`, whose proof uses the separate `Coordinates` construction.

A network-isolated execution with warnings treated as errors compiled the three Seed theorems and all four extracted client theorems. Each lists only `propext`, `Classical.choice` and `Quot.sound`. This execution reused the compiled exchange dependencies after comparing their source bytes with the pinned Git versions. The script rebuilds those dependencies from the pinned source.

The optional `anchor` mode attempts the entire unmodified `AnchorUse.lean` after restoring three paths to the public `Axiom` and `Derive` modules and the Palomar `Visibility.lean` at blob `b0510c4e75d0924c8eb2b17e9402d56f1aeaa1d5`. Palomar's own Lake configuration pins the same Lean and Mathlib versions. Its file provides 239 theorem declarations whose final names also appear in the archived `TwoPortVisibility` ledger, which lists 271. A successful client compile would establish compatibility for those clients under the replacement, independent of the lost release module's implementation.

## Integer-line fragments

```sh
bash canonical/proofs/retention/replay.sh /path/to/lean-toolchain /path/to/built/mathlib4 sections
```

The sections replay uses the same AnchorUse blob, creates a temporary module from exact source spans, and supplies the enclosing namespace declarations for selected prerequisites. It imports the original Obelisk.Recovery and the Mathlib modules used by these spans. The checked file contains 13 distinct complete fragments that previously failed as standalone files. They cover the dihedral action and its integer coordinates, the selection and recovery rules, and the domino incidence, persistence, capacity, gate, partition and search constructions. Byte comparison against the fragment registry establishes the exact fragments in the compiled input. The 200 axiom reports list only `propext`, `Classical.choice` and `Quot.sound`, and the compiler exited successfully.

`Incidence.fibres` gives a complete criterion for equal records: the offsets coincide, or both have no cross-reading. On rooted connected domains, `Interval.retention` characterizes decoding by unbounded coverage in each direction across the two domains. The orientations may come from different domains. `Capacity.minimum` and `Capacity.attains` give the sharp `n+1` additional labels in the specified finite request problem. The proof separates `n+1` offsets with one common retained reading, then constructs the matching clipped label. `Search.exactTime` proves that a legal adaptive history yields the requested truncated offset exactly when its length is at least the truncation level. Each result uses the particular record, transition and legality definitions in these source spans.

## Quantum-memory fragment

```sh
bash canonical/proofs/retention/replay.sh /path/to/lean-toolchain /path/to/built/mathlib4 quantum
```

This mode checks the complete archived Budget fragment `f2a9377ec957dc9c55113498b55e5247324a100a`, with the exact `Seven.Readable` definitions, dimension proof and coordinate-mask witness. The input includes the full original fragment verbatim. The compiler exited successfully, and the eleven axiom reports list only `propext`, `Classical.choice` and `Quot.sound`.

`Budget.quantum` assumes finite-dimensional complex input memory, normalized finite ensembles, an inner-product-preserving split into two readout branches and zero wrong-branch mass for every test. Each label then has a nonzero representative. A test separating two labels makes their representatives orthogonal, since different summands vanish in the preserved inner product. Thus (n+1) labels require dimension at least (n+1). `Budget.attains` realizes the exact model with coordinate basis vectors and masks on that dimension.

## Projective-line and synchronization fragments

```sh
bash canonical/proofs/retention/replay.sh /path/to/lean-toolchain /path/to/built/mathlib4 late
```

This mode reuses the checked integer-line declarations and the Seed port, then checks the unchanged lines 6388–11401 of AnchorUse in their original order. It supplies Mathlib's rational countability instance directly. The full extraction compiled with warnings treated as errors and contains 38 further registered fragments byte for byte. The compiler emitted 462 axiom reports, each limited to `propext`, `Classical.choice` and `Quot.sound`.

`RationalPorts.sentence` checks the guarded exchange law on the rational projective line. `Correlation.exactTag` characterizes recovery by injectivity of the added tag on an injectively indexed orbit: the local pair observations agree throughout the orbit, while the joint targets distinguish the indices. `Calls.mandatory` forces both orientations in any natural valid call set recovered from a single nonzero chord in the given model. `Calls.pooled` attains a natural valid singleton with the pooled data.

The three fragment builds account for 52 distinct fragments. Their source hashes, git blob identifiers, outcomes and axiom reports are summarized in the machine-readable [retention receipt](receipt.json).

## Encounter-origin source gap

The ten encounter-origin fragments distinguish syntactic quotient calculations from implementation-specific gate and memory semantics. For example, `EncounterOrigin.stateEq` uses `Track.cold` to identify the full transition on the bank, kit and flag, including the initialized flag constraint. `Catalog.smaller` invokes `realizes exampleSeed`, so its proof of agreement between the seventeen-state and smaller tables depends on that concrete initialized witness. The archived theorem ledger records signatures for parts of `MixedWrites`. Replaying the ten whole fragments requires the definitions and proofs behind those signatures and the encounter components named in the study's environment.
