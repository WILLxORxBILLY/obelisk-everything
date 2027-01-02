# Joint primitive closure: the literal comparator lane

Agent-written, Jan 1, 2027, on `claude/obelisk-algorithm-walkthrough`. New work, separate from the historical record. Start with [LEDGER.md](LEDGER.md): it names the assignment, every source pin, and every claim with its status (derived, supplied, countermodel, open, not rechecked).

## What is here

| File | What it does |
|---|---|
| [LEDGER.md](LEDGER.md) | The common indexed proof ledger, and this lane's answer on primitive closure |
| [clifford.py](clifford.py) | Exact charge-word arithmetic (integers over powers of √2), shared by the checks |
| [cover_replay.py](cover_replay.py) · [log](cover_replay.log) · [data](cover_replay.json) | Replays both coherent-contact proofs and the handoff's 16-pattern discriminator |
| [native_comparator.py](native_comparator.py) · [log](native_comparator.log) · [data](native_comparator.json) | Generates the `.obl` fixtures in [native/](native/) and runs them through `../checks/obl_eval2.py`. It checks every native column against the exact arithmetic, and computes the compiler obligation (Report 19, theorem 19.1) |
| [r19_tape.py](r19_tape.py) · [log](r19_tape.log) | Report 19's 512-phase figures, rechecked from its pinned inputs |
| [enum5.c](enum5.c) · [enum5_check.py](enum5_check.py) · [log](enum5_check.log) | Exhaustive C search over all five-turn words for Report 19's transport (needs gcc) |
| [enum6.c](enum6.c) · [enum6_check.py](enum6_check.py) · [log](enum6_check.log) | Exhaustive meet-in-the-middle search: no six-turn word gives Report 19's full extension with even parity (needs gcc) |
| [b20_checks.py](b20_checks.py) · [log](b20_checks.log) | Blueprint 20: the bill reconciled from its own prices, and the entropy appendix rechecked |
| [quantum_frontier.py](quantum_frontier.py) · [log](quantum_frontier.log) · [sp_gen.c](sp_gen.c) · [sp_words.c](sp_words.c) | Where the substrate stops being classical: native turns as Clifford conjugation, contacts as Majorana braids, the comparator criterion, exact infinite order (needs gcc; ledger section M) |
| [pfaffian_sign.py](pfaffian_sign.py) · [log](pfaffian_sign.log) | The literal relative sign as a Pfaffian of the contacts' Gram matrix, exact in O(k³), checked to 64 marks (ledger M7) |
| [universality.py](universality.py) · [log](universality.log) | Universality, exactly: the reality Θ (no-go for SU), closure USp(8) on 4 marks, USp or SO(2^(k+1)) for every even number of marks (induction step formal in Lean row 107), SU(2^(k+1)) with one non-real phase (ledger M8 to M11) |
| [compile_cost.py](compile_cost.py) · [log](compile_cost.log) | The compile cost: tetron encoding, every logical 2-qubit gate a relabeled word on the fixed 8-mark set (SO(32)), native input and output with a fan-out, cost (T + L − 1)·ℓ(ε/(T + L − 1)) with ℓ = O(log^1.45), lower bound Ω(log) (ledger M12, M13) |
| [native_charts.py](native_charts.py) · [log](native_charts.log) | Every native chart: Θ² = (−1)^Arf(q) for every nondegenerate chart and signed structure; closure SO or USp(2^(m+1)) by Arf(q) at every rank (two rank-4 bases and a subspace argument); J8: 136 SO(32), 120 USp(32), declared charge SO(32); plate 6 (ledger M14 to M16) |
| [native_radical.py](native_radical.py) · [log](native_radical.log) | The native imaginary unit: an odd silent charge acts as ±i, so coherent contacts reach SU with no supplied phase (rank-4 base, all 64 cases; every rank by windows); in J8 every odd grade is one for the grades silent to it; the square's silent h = 96 is odd exactly when its actors differ in parity; the declared charge's actor 32 is one (ledger M17, M18) |
| [counts_boundary.py](counts_boundary.py) · [log](counts_boundary.log) | The count boundary: a coherent sum (a + b w)/√(a² + b²) has finite order exactly when ab = 0 or \|a\| = \|b\|; equal counts are the native real turn (finite, Clifford); one unequal sum on one odd word with the real turns gives SO or USp(2^m) by Arf from rank 6 on, with no control qubit (ledger M19) |
| [peer_checks.py](peer_checks.py) · [log](peer_checks.log) | Report 19 and Blueprint 20 claims that follow from their stated structure |
| [battery.py](battery.py) · [log](battery.log) · [data](battery.json) | The native acceptance battery: the rank-eight square, PairFold, rank six, and the 512-phase transport, tested against the independent four-mark model; signed structures; `native/Square8.obl` |
| [ledger_check.py](ledger_check.py) · [log](ledger_check.log) | Checks each quote of the ledger against its pinned git object or zip member |
| [plates.py](plates.py) · [log](plates.log) | Seven static plates in [plates/](plates/) |
| [atlas.py](atlas.py) · [log](atlas.log) · [atlas.html](atlas.html) | The interactive atlas. It recomputes everything in its own JavaScript and runs a self-test |
| [render_check.js](render_check.js) · [log](render_check.log) | Opens the atlas in headless Chromium and checks its self-test and interactions |
| [replay.sh](replay.sh) · [SHA256SUMS](SHA256SUMS) | The full replay, and checksums of this folder |

Lean rows 99 to 107 are in `../checks/lean/Chain.lean` (log `../checks/lean/Chain.log`).

## Replay

From this folder, in a clone that contains commits 20f037ea, 32e210f9, 4c81047f and 5bcfdd53 (run `git fetch origin <commit>` for each), run `bash replay.sh`. It needs Python 3 with numpy, Node with Playwright and Chromium, and Lean 4.15 (`leanprover/lean4:v4.15.0`). It writes nothing in the repository. Each script regenerates its output in memory and compares it with the saved file. To regenerate the saved files, run the Python scripts with `--write`.

## Colours

The plates and the atlas use the three validated all-pairs slots of the dataviz reference palette (blue, orange, aqua). Every colour also has a text label.
