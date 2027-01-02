# Blueprint 32 · The request can carry its own return address

[Report 32](REPORT-32.md) · [Interactive atlas](atlas/index.html) · [Control lab](atlas/mixer.html) · [Replay](REPLAY.md) · [Cross-session handoff](HANDOFF.md) · [Evidence boundaries](SOURCES.md)

The same 1,848 packets and the same one-bit observation admit two strikingly different kinds of control. With a global request cycle they are all distinguishable, yet their permutations preserve a phase partition. One controlled XOR suffices to make every permutation possible. The price of that extra command is 9 E turns or 13 U turns. Invocation, routing, ingress and the actual return have separate costs.

| Proof | Exact question | Executable evidence |
|---|---|---|
|[32.1](CYCLIC.md)|Which permutations and linear answers are possible with one cycle?|[5,040 certificates](generated/contours.csv), [Rust](rust/contours.rs), [independent proof](atlas/README.md)|
|[32.2](FUSION.md)|Which further controls remove the obstruction?|[All 40,320](logs/fusion.log), [Lean](lean/Fusion.lean), [native](native/PermuteU.obl)|
|[32.3](PRICE.md)|What does loading cost for fixed and replaceable data?|[Writable mux](native/Writable.obl), [exact gates](logs/price.log), [timing](logs/race.log)|
|[Cuts](cuts/README.md)|Can two affine controls suffice, and what do acyclic machines need?|[Group certificate](cuts/proof.py), [Lean](cuts/Cuts.lean)|
|[Turns](turns/README.md)|What can installed actors, feedback and charged loaders achieve?|[Word synthesis](turns/rail.py), [Lean](turns/Pulse.lean), [execution](turns/replay.log)|
|[End to end](REPORT-32.md)|How do the actual historical algorithm and original words enter?|[Core](evidence/core.json), [full E](native/ClosedE.obl), [full U](native/ClosedU.obl), [Rust](rust/rail.rs)|

Open the HTML files locally. GitHub source view does not execute embedded JavaScript. The downloadable distribution includes these pages and offline sources. In the published branch the `delivery` directory also contains the single-file reader, three print plates, checksums and replay ZIP. The ZIP excludes its own wrapper directory.
