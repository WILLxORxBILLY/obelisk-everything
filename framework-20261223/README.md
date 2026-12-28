# framework-20261223: start here

Agent-written, Dec 23–25, 2026. This folder walks through every dimension of the formal framework of Obelisk. It derives the framework as one chain from one pair of things that are other to each other, and checks each step: in Lean, in `.obl` with `obelisk-lang`, or both.

## What to read

| File | What it is |
|---|---|
| `CHAIN.md` | **Read first.** The 67-step chain in a few pages (steps 51–67: the menu premise needs pooled answers for Born's rule (67); charge across several charge planes (66); the division into cells is forced (65); the bare register reads only the start and decision 1 (63); in the bare register the witness is a record, so one pair is forced; a second pair needs the formulation's `view` (A1); the firing rule from Billy's decisions; the start fixes how many pairs there are and the weights; after the first step the constant is primitive), with one line and one check per step, what is supplied, the contradictions the math settles, and how the chain is rooted in `.obl`. |
| `STATUS.tsv` | Every step: the claim, its check files, the kind of check (all sizes, finite, or one object), and whether `.obl` states it. |
| `NEXT.md` | The open work, best first. |
| `FRAMEWORK.md` | The full walkthrough: 22 dimensions with sources and exact quotes, the chain sections (Dec 24–25, newest, superseding older per-dimension notes), what I could not check, and the contradictions C1–C17. |
| `chain-obl/` | The chain written as `.obl` judgments: 13,981 judgments, all satisfied by `obelisk-lang`. Its README maps each step to "in the language", "partly" or "outside". |
| `checks/` | Every Lean check with its log, the earlier `.obl` checks (`checks/obl/`), the bridge to the language's own Lean dictionary (`OblBridge.lean`, `build_obl_bridge.sh`), and the bridge to the existing Obelisk core (`ExistingBridge.lean`, `build_v6core.sh`). |
| `tools/` | `setup.sh` (one-time toolchain setup outside the repo), `run_all.sh` (reruns every check), `quote_check.py`, and the stand-in `obelisk-core` crate. |

## How to recheck everything

```sh
framework-20261223/tools/setup.sh  ~/obelisk-check-tools   # once: Lean 4.15.0, Mathlib v4.15.0 + cache, obelisk-lang
framework-20261223/tools/run_all.sh ~/obelisk-check-tools  # every Lean file, the bridge, every .obl file, the quotes
```

Setup downloads Lean, Mathlib's prebuilt cache (about 5 GB) and Rust crates. It needs `git`, `curl`, `zstd`, a Rust toolchain (`cargo`) and `python3`, and about 10 GB of disk. Nothing is written inside the repo. A full run takes about an hour, most of it in the finite receiver checks.

## The standing caveats

1. **The stand-in `obelisk-core`.** `obelisk-lang` needs the `obelisk-core` crate from `obelisk-v8`. That crate is not in the collection or on GitHub; it is probably on the Mac mini. `tools/obelisk-core-standin` provides the two items `obelisk-lang` imports, following the dictionary's definition of `compare`. It passes all 40 judgments in the language's shipped examples. The `.obl` files that use `compare` and `turn` must be rerun against the real crate.
2. **Kinds of check.** "All sizes" means a Lean theorem with only the standard axioms and no `sorry`. "Finite" means an exhaustive computation up to a stated size. "One object" means a count about one particular system, such as the seven-port receiver. Several finite results use `#eval`, which runs compiled code; it is not a kernel proof.
3. **Sources.** Quotes from local files are checked word for word by `tools/quote_check.py`. The Drive quotes, which have no local copy, cannot be checked this way. Study files are AI-written; "proved" in a source is the source's word unless a check here says otherwise.
4. **What `.obl` does not state.** Geometry, entropy, probability, the physics matrices, group classification, the all-size counts and the seven-port receiver are mathematics laid onto the record. Lean checks them; the language does not state them.

## Main results

- Every dimension reduces to one comparison B and its one recovery test.
- **What is supplied, and only this:** the start, the first other pair (from it there is exactly one pair at every depth, step 56; the number of pairs and the weights are facts of the start, steps 56 and 58); the constant, where parity fails (after the first step it always fails, so it is primitive, step 57); whether anything fires; a record of which actor fired first (step 26f; it is both the order sign of step 26a and the orientation bit of step 47); a symmetry-breaking record (a kept item is one, and once a trace is disclosed it is also the i of the complex numbers, step 62; with several charge planes a silent set can force it, step 68); the selection criterion; the weights between the forced points (for a pool against a port they are counts, step 78); and the real completion. Physics adds nothing to this list: its four items reduce to no priority, the criterion, a kept item, and the charge of what fires (step 64).
- **The firing gap is a genuine primitive.** No law built from the comparison alone can choose what fires (proved for every size). In `.obl` it is the program text itself.
- The core of the chain is proved about the `.obl` kernel dictionary's own definitions, for every size.
- **The existing Obelisk core builds in full** under its own toolchain (v6 `core/`, Lean 4.36.0: 1,914 jobs, 7,464 guarded declarations, no `sorry`). The chain's objects are proved equal to its objects, and it already proves many chain steps (`checks/ExistingBridge.lean`). It also corrects step 28: with no preferred axis, the quaternion sign of one cell is forced. From two cells on, i is forced instead, once every turn acts on the signed words (`checks/SignBit.lean`).

## Related work

`related/` holds reports from nested research sessions, saved verbatim, except that the Pusey and Ellis ones were reworded in Obelisk's own terms at Billy's request (`PUSEY-grounding.md`, `ELLIS-grounded.md`; first versions in `related/not-obelisk/`). Each report says what it checked and what is its own reading. `TUROK.md` covers Neil Turok's work; its exact match 2.1 is proved in `checks/TurokBridge.lean`. `FINSTER.md` covers Felix Finster's causal fermion systems. Write a word P as the point 1 + τP. For τ² ≥ 2, B is exactly Finster's causal relation on these points (other = spacelike, silent = timelike, apart from P and −P). At τ² = 2, the six signed words of one cell are a least-action configuration (`checks/FinsterBridge.lean`). The radius is supplied, and the roles are reversed. `LINCOLN.md` covers Don Lincoln's work. It finds no Obelisk claim about three generations; the one exact contact is that five mutually other items give the 16 states of one generation (`checks/Lincoln.lean`). Corrected: two other pairs force the five and the 3 + 2 split (`checks/Five.lean`), so what is supplied is a second other pair and the charge rule. `PUSEY.md` covers Matthew Pusey's work. Its main finding is that B without the sign is Spekkens' classical toy theory, and the sign law gives the Mermin–Peres square, which is proved in `checks/SignSquare.lean`. `ELLIS.md`, `ELLIS-forced.md`, `ELLIS-two-halves.md`, `ELLIS-frame.md`, `ELLIS-place.md`, `ELLIS-net.md` and the grounding page `ELLIS-grounded.md` cover George Ellis's work: his coherent higher level is Obelisk's recovery test, and Obelisk's memory is the coarsest such level (`checks/Levels.lean`).
