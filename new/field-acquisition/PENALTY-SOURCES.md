# Accumulation · Source and claim ledger

Base [6c5c251](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6c5c25129f52e34e7ee114355925d888d171b6ca/new/field-acquisition). [Historical evidence](SOURCES.md), [F18 equation, implementation and calibration](SYNTHESIS-SOURCES.md), [frame metric](ORDER.md) and [previous dimension law](DIMENSION.md) supply the definitions and dependencies. Timing, repeated clean presentations, all injective placements and a one-sensor actor interface are explicit added assumptions. The historical charge definitions alone do not mandate this game.

## Comparison to previous results

Huang, Lewis and Reiner, [Absolute order in general linear groups](https://arxiv.org/abs/1506.03332), Proposition 2.16, give the classical reflection metric. [ORDER §1](ORDER.md) derives the turn conversion. Bellman, [The theory of dynamic programming](https://doi.org/10.1090/S0002-9904-1954-09848-8), supplies general background for the independent state recurrences. Neither result supplies the disclosure schedule or the preservation argument here. [DIMENSION §§1–4](DIMENSION.md) gave a normal form and a sharp last possible increase but exhibited only one two-turn step in that family. [SCALE](SCALE.md) measured withholding an order choice at fixed width. Here the public menu stays the same across widths.

The per-disclosure simulation, two-continuation obstruction, retained inputs and exact family are derivations in [PENALTY](PENALTY.md). The maximum at even rank is bounded to within one rank unit. No literature-wide priority claim. No conclusion about finding new partners on sealed integers, physical realization, or general machine complexity.

## Reproduction

Run `VISUALS=1 sh reproduce.sh` from the lane or extracted archive. Recorded setup uses Python 3.12.14, rustc 1.91.1, Lean 4.36.0, Chromium and Playwright. B was the already built archived Rust interpreter with the documented public v8 stand-in. See [build.sh](build.sh) and [README](README.md). No core or guardrail changes.

|Evidence|Scope|
|---|---|
|[Small unrestricted audit](check_penalty.py) · [results](penalty-check.json)|At b=1, u=2, y=4, enumerate every invertible three-axis entering frame fixing b and y, every rank-one common prefix and all pairs of rank-one suffix paths. Exactly 256 pairs separate only in A, 256 only in B, 512 in both.|
|Cross-check|The older hidden.price and residual.solve_menu agree at widths 3,4,5 on all 12 one-round templates. The 28-template experiment checks the new solver at widths 4 through 7. Restricting both cases to one fixed final label removes the observed increase. The solvers share the template parser.|
|[Constructive adversary](penalty.py)|Fifty seeded arbitrary controllers, including high-rank moves, cover 105 active rounds. The audit checks 196 retained vector occurrences, including independence, unchanged displacements and separation by the newest row. A separate synthetic matrix tests the exceptional b fibre.|
|[Explicit paths](penalty.json)|2,044 single-round paths test every detection pattern through k=9 and both suffix choices using the independent literal basis simulator. Additional seeded multi-round words go through k=t=7. These finite checks complement the all-rank proofs.|
|[Native programs](penalty-native/receipts.json) · [generator](penalty_native.py)|Ten files, 640 case inputs, 1,688 judgments and ten rejected flipped claims. The five- and seven-axis placements are binary. Sensor checks for the four six-axis words also use exact integer products in Python. The native verifier observes full diagnostic profiles and is not the price model.|
|Negative control|At seven axes, omitting the first, second or both correction pairs leaves 64, 64 or 64 unrestored inputs respectively. The first case has a separate native refutation with a bitwise error profile. These word-specific counts do not prove minimality.|
|[Lean](Penalty.lean) · [axioms](penalty-lean.txt)|Eight component lemmas. The fork contradiction and two kernel eliminations are finite Boolean proofs. Arithmetic uses propext, Classical.choice and Quot.sound. No sorry or custom axioms. The simulation and rank induction are prose proofs.|
|[Browser audit](penalty_ui.py)|Three viewport widths, rank controls, all supplied paths and every input, with omission controls. The offline [generator](penalty_view.py) reproduces the chart and experiment.|
