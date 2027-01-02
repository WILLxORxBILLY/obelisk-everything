# Handoff: the algorithm walkthrough session, joint-closure lane (checkpoint, Jan 2, 2027)

Agent-written. Branch `claude/obelisk-algorithm-walkthrough` of `willxorxbilly/obelisk-everything`. Edits are only under `algorithm-20261223/`.

## State at this checkpoint

- Last research commit before this checkpoint: `79bfe904` (M20). Its full check suite (`checks/run_all.py`) and replay bundle (`joint-closure/replay.sh`) both reported ALL SAME.
- Running jobs: none. No process of this session was running when this checkpoint was taken, so there are no live logs to save. The last verification logs were in the scratch folder as `run_all52.out` and `replay_f10.out`. Both end with ALL SAME, and they are archived in `scratch-20270102/`.
- The checkpoint commit adds only this file and the scratch archive. No check was rerun for it.

## What is done (ledger rows, `joint-closure/LEDGER.md`)

- M1–M7: the quantum frontier. The native turn is Clifford conjugation with the phases forgotten. The literal contacts are Majorana braids. The two-sector comparator is Clifford exactly when the native endpoints are equal. Coherent control gives elements of infinite order. The literal sign is a Pfaffian.
- M8–M11: universality. The literal layer is real (Θ, with Θ² = (−1)^{k(k−1)/2}). On 4 marks the closure is USp(8). For every even number of marks it is USp or SO(2^{k+1}), with the induction step formal in Lean row 107. With one non-real phase it is SU.
- M12–M13: compile cost. Tetron encoding; one word on the fixed 8-mark set per logical 2-qubit gate, of length O(log(1/ε)^1.45) (Kuperberg) and at least Ω(log 1/ε). Native input and output use a fan-out.
- M14–M16: every nondegenerate native chart. Θ² = (−1)^Arf(q), and the closure is SO or USp by Arf(q). On J8, 136 structures give SO(32) and 120 give USp(32); the declared charge gives SO(32).
- M17–M18: the native imaginary unit. An odd silent charge gives SU on its sector with no supplied phase. The square's h = 96 is odd exactly when its actors differ in parity. Under the declared charge, the actor 32 is such a unit.
- M19: the count boundary. (a + b w)/√(a² + b²) has finite order exactly when ab = 0 or |a| = |b|. Equal counts (the real turn) stay classical. One unequal sum with the real turns is universal from rank 6 on.
- M20: the quaternionic-descent lane's split A + C of J8 has Arf 1 + 1 = 0, so the cells are quaternionic and the whole is real.
- The ALGORITHM.md sections are 1.19 (Lean rows 99–107) and 1.21–1.27. Plates 1–7 are in `joint-closure/plates/`.

## Exact commands (from the repository root; Lean 4.15.0 core at `~/.elan/bin/lean`; Python with numpy; gcc; node with Playwright)

```
./rejoin.sh                                              # rebuild the split collection files (the one collection script allowed)
cd algorithm-20261223/joint-closure && bash replay.sh    # every joint-closure check, plates, render check, Chain.lean, SHA256SUMS (about 35 min)
cd algorithm-20261223 && python3 -I checks/run_all.py    # the whole suite (about 80 min; run from a scratch folder, it joins paths itself)
python3 -I checks/quote_check.py > checks/quote_check.log   # after any ALGORITHM.md edit; then:
python3 -I checks/refresh_counts.py
cd checks/lean && lean Chain.lean > Chain.log            # after any Chain.lean edit; then from a scratch folder:
python3 -I checks/lean_deps.py --write && python3 -I checks/row_map.py > checks/row_map.log   # and update the "All N rows" paragraph by hand
cd joint-closure && find . -type f ! -name SHA256SUMS | sort | xargs sha256sum > SHA256SUMS   # after any joint-closure change
```

Individual checks, each writing its `.log` next to it: `universality.py` (about 2 min), `compile_cost.py` (2 s), `native_charts.py` (about 7 min), `native_radical.py` (about 3 min), `counts_boundary.py` (9 s), `quantum_frontier.py`, `pfaffian_sign.py` (about 2 min). Commits use `[skip ci]` and the two trailers. After each push, compare the remote tree with the local tree and the raw bytes of the changed files.

## Inputs and source pins

- The assignment is the joint handoff `20f037ea:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md`, section "claude/obelisk-algorithm-walkthrough", checkpoint `094ce322`. All other lane pins are in `joint-closure/LEDGER.md`, "Sources read, with pins".
- REALTURNS (language lane, step 37): `c0cf1a07:obl-20261223/contact/REALTURNS.md`, branch `claude/obl-language-walkthrough`.
- The actual charts: J8 = (22, 41, 73, 134, 97, 146, 148, 104) and J6 = (36, 20, 11, 4, 2, 1), from Origin Report 57, as read in that lane's `checks/square_checks.py`.
- The quaternionic-descent lane: `93fe36cb:new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md`, branch `frontier/quaternionic-descent`.
- The latest board read: `93fe36cb:new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md` and `WHOLE-BOARD-CONVERGENCE-20270102.md`.
- `checks/quote_check.py` pins the sibling walkthroughs to `c0cf1a07` (language) and `53d64a57` (framework).
- Published theorems used: Kuperberg, "Breaking the cubic barrier in the Solovay-Kitaev algorithm", J. Amer. Math. Soc. (2026), arXiv 2306.13158; Benoist and de Saxcé (2016) is cited only in a remark.

## Not delivered

- The save status for the deep-pass session (`session_01K7geJkKps47JAF4qHE132a`) was refused: that session has, or had, the owner's computer attached. The framework session could not pass it on either. The owner has to paste it there.
- The Pusey session's step 458 was relayed and checked (M19 covers it), but it was not yet pushed when it was checked. M19 cites it as relayed.

## Next steps (open)

1. Which signed structure the actual receipts carry. REALTURNS leaves the Arf bit free (the 64 split 32/32, the 32 split 16/16); the declared charge fixes it at 0.
2. Whether any native dynamics selects a sector of an odd silent charge. This would make the i of M17 and M18 fully native.
3. Explicit constants or exact synthesis on the 8-mark window set; a layout-aware cost; compile cost for general charts and for the control-free gate set of M19. The latter needs an inverse-closed finite set, and its closure U(2^m) on a sector is not semisimple.
4. Odd numbers of marks in the Majorana chart. There the product of all Majoranas commutes with every gate.
5. Formal Lean proofs of the integer lemma of M19 ((a + b i)^8 real iff ab = 0 or a² = b²) and of the rank-4 base cases (now exact Python computations with a modular rank bound).

## Scratch archive

`scratch-20270102/` holds this session's own scratch scripts, notes and logs, those not already stored in git (compared by blob hash). Left out, and listed here:
- extracted copies of the collection zips (`master/`, `zz/`, about 3 GB, which `rejoin.sh` rebuilds);
- Lean build outputs (`deps/`, `*.olean`);
- compiled binaries;
- numpy arrays;
- rendered PNG screenshots, which `render_check.js` regenerates;
- one PDF.
