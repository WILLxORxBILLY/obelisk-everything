# F-outside-050: subset-transversal Hadamard on phantom codes

## What this pack is

Text from one dossier zip on one outside quantum error correction problem. It holds a symbol and Lean declaration index, a handbook, a manuscript, a source map, three earlier "wave" reports and a figure list. Archive dates run 2026-12-19 to 2026-12-21. All of it is AI-written (label `ai`).

Obelisk is never named. The pack says nothing about otherness, charge, force logic, the cone, the 32 words or the language. It adds nothing to the algorithm and corrects nothing in it. **How the algorithm was used: the pack does not say.** Any link to Obelisk would have to come from another source.

## The problem and the claimed results

Problem (001, 002): some codes get every logical CNOT just by permuting wires. Can Hadamards on chosen physical qubits, plus permutations, give a logical Hadamard when there are more than two logical qubits?

Claimed answers:

- No, with single-qubit gates (003, 005). The reason: symmetry pins one logical subspace to pure-X or pure-Z, which traps every gate (006).
- Yes with gates on small blocks of qubits, on some code families (007, 017, 030).
- Depth 5, or 7 for all qubits when their number is odd, in one model of logical shear words (021, 022).
- Minimum sizes of a related self-dual code family form a sawtooth (023, 027).
- Constant-rate versions need repeated small symmetry blocks (028). The example's distance is at most 3 (029).

Status as stated: 16 theorems "formally verified in Lean 4" with no gaps (031, 032). Some rests on Python enumeration (033). The finding was staged but not submitted (036). I did not check any proof or run any code.

## Method as recorded

Eleven waves of guesses, collisions, falsifications and changes of representation (034). The first move was to find an object every candidate gate fixes, instead of listing gates (035).

## Corrections over time

- "Only the empty subset works" fails for decomposable codes (018). The logical conclusion survives.
- Wave 2 left small blocks open (016). Wave 3 says block size 2 suffices (017).
- Pairwise Hadamards stall in a subgroup until a phase gate is added (019).
- A sign assumption was caught in wave 11 (020).
- Wave 6 left three sizes as ranges (026). The manuscript closes them at 21 (027).

The latest statements are the manuscript and handbook (2026-12-21 archive). The manuscript copy adds waves 8 to 11 (038).

## Contradictions and gaps I found

These are my readings of the text, not tested.

1. **Headline wider than theorem.** The handbook says no single-qubit Clifford plus permutation circuit works on any CSS or non-CSS code (003). The manuscript theorem for that gate class covers only indecomposable CSS codes (004). The non-CSS no-go I see covers only subset Hadamards (005).
2. **A proof step that looks short.** The manuscript says the minimum X-block size on the Reed-Muller family is 2^(D-r-1) for every r of 2 or more (008). The lemma it cites (009), with the numbers it gives, only reaches 2^(D-2r+1). These agree at r=2 and not beyond. The handbook lists r of 3 or more as an open conjecture (010). This affects the minimality claim, not the construction.
3. **Silent reversal.** Waves 3 and 6 say any single two-qubit-block layer on the 16-qubit code stays trapped (011, 012). The manuscript gives one that escapes (013, 014). I saw no retraction.
4. **"Strictly minimal" depth 2** on the 32-qubit code (015) rests on scans of certain partition families, not all of them.
5. **Sawtooth headline.** It says pinned through k=12 (024), but k=11 is open (025).
6. "Completely resolved" appears from wave 2 on (040), while later waves kept changing results.

## Not read, or not settled

I read the whole pack. The long declaration table was read as a list; it holds names and line numbers only.

Not in this pack: the main Lean file, the Python verifier, the posting payload and the PDFs (037). The zip listing shows copies of some Lean and Python files, and three other top-level documents (reasoning arc, proofs, counterexamples). I did not open them. They may sit in other packs. The reasoning-arc file is the likeliest place to say what method or algorithm drove the work.
