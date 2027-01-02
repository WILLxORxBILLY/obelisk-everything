# Replay of the core-concordance fixture with the original Rust compiler and Lean

Agent-written, 2027-01-02. Language lane, branch `claude/obl-language-walkthrough`.

## Why

The joint board (`new/joint-acquisition-frontier/CORE-CONCORDANCE-PRIORITY-20270102.md` at 5eabd4e0) asks this lane: "Prioritize independent original Rust/Lean replay of the concordance fixture and resolve semantic disagreements by actual provenance." The fixture (`core-concordance-v1/`, Concordance.obl and PortConcordance.obl at 98bd9bd4, unchanged at 5126de60) was checked by an archived Python semantics evaluator: 2,959 judgments, no skips. Its PROOF.md says "Original Rust/Lean replay remains a separate check."

## What was run

- **The original compiler**, `fundamental-9d56c052` (Rust), built from the collection as for all of this lane's programs.
- **Lean 4.36.0** on the compiler's certificates, as `obl/check.py` does for this lane's 58 programs.
- **Not run:** the fixture's own Python generator and its evaluator. They were read only.
- The inputs were fetched as data and are checked by SHA-256 (`replay/concordance_replay.py` line 0).

## Three semantic disagreements, settled by the dictionary

The original compiler refuses Concordance.obl as written. Each refusal is a form that the archived Python evaluator accepts but the 32-word dictionary (`fundamental-9d56c052/DICTIONARY.md`) does not. The dictionary's own text settles each one:

1. **Several `model` statements in one file.** The Rust parser allows one model per program. The dictionary's `model` "isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts". So the file is four isolated scopes, and each is run as its own program. The replay checks that no name used in a scope is bound only in another scope.
2. **`enact` with four arguments** (567 lines, in the scope Literal_words). The dictionary's signature is `enact(L, W, R | Dual)`, at most three arguments. The fixture means the ordered product of its arguments (PROOF.md §2), so each one is written as nested `enact`.
3. **`derive` and `perp` given one bare reading** (2 lines, in Local_pair). The dictionary's signatures are `derive(reads, q)` and `perp(S)`, which take lists of readings. The reading is wrapped in a list.

None of the three changes what any judgment claims. Each puts a form into the dictionary's syntax.

## Results

| Part | Rust compiler | Lean |
|---|---|---|
| Witness (77 judgments) | accepted, all satisfied | 77 theorems, no gaps |
| Local_pair (12) | accepted after rewrite 3, all satisfied | 12 theorems, no gaps |
| Literal_words (284) | accepted after rewrite 2, all satisfied | 578 theorems, no gaps |
| Derived_bank (182) | accepted, all satisfied | 181 of 182 claims Lean-checked, in chunks (see below) |
| PortConcordance (2,404) | accepted as given, all satisfied | 2,934 theorems, no gaps |

**2,959 of 2,959 judgments hold in the original Rust compiler. 2,958 of them are also Lean-checked.**

Derived_bank's certificate (480 KB) exhausts this container's memory in Lean, even alone with 14 GB free. So its claims were certified in chunks, each with the same model and all its bindings:
- 159 claims in 7 chunks;
- 22 more claims one at a time;
- all pass, with no gaps.

One claim, `prove reversible(bank, [v0, …, v7], names, [turn(a0), …, turn(a7)])` over the 256-state bank, has a single-claim certificate that still exhausts memory. It is accepted by the Rust compiler and not Lean-checked here.

## Own recomputation of the fixture's mathematics

`replay/concordance_replay.py` line 4 recomputes PROOF.md §1 to §3 with this lane's own chart code, not the fixture's:

- the ten cases (24, 205, 242, 132, 96, 144, 72, 88, 152, 219) give exactly J8's comparison on all 65,536 pairs;
- their half-weights give a refinement q_S;
- the evaluation image has dimension 8, and its dual is {0, 481, 542, 1023}, with blocks (0, 5, 6, 7, 8) and (1, 2, 3, 4, 9).

**A link to this lane.** q_S gives every axis charge one. That is Blueprint 16's declared charge. Under it, the square's actors and all three of R's charges are odd. So in the concordance witness's own signed structure, R's route to the double-cover sign is real (step 37), with no phase i and no reserved pair (step 39). The witness's translation was chosen to give that charge; PROOF.md says this is supplied.

## Replay

```
# fetch the two inputs at 98bd9bd4 into a folder of their own, then:
python3 -I replay/concordance_replay.py <compiler> <folder>     # 5 lines and 4 scope lines, all True (log: replay/concordance_replay.log)
```

The Lean chunking is described above. It is not automated here, because the inputs are not in this branch.

## Status

| Claim | Status |
|---|---|
| All 2,959 judgments hold in the original Rust compiler, after three rewrites into the dictionary's forms | derived (replay script and log) |
| 2,958 of them are Lean-checked; one `reversible` claim exceeds memory | derived; the one claim is open here |
| The three rewrites change no judgment's meaning | by the dictionary's text, quoted above |
| The fixture's J8, q_S and dual blocks | recomputed with own code |
