# What survives when every charge comes back?

17 December 2026 · [Interactive model](Loops.html) · [Lean](Loops.lean) · [Kernel replay](loops.log) · [Exact search](loops.py) · [Results](loops-finite.log)

## Why test the complete action?

The previous [retention argument](Retention.md) eliminates recovery from aggregate charge alone. Give the model more information. For a word of nonzero axes w take its sum s and its whole permutation T on binary vectors, composing the usual turns in the listed order. The order specifies a mathematical product, with no physical execution claim. It is additional structure beyond a set of profiles. Define m as parity of positive pairs of positions and P as m plus length modulo two. These scores ignore order. Each axis q sends x to x+B(x,q)q, using adjacent binary coordinate pairs for B and low bits first in integer labels.

## Four witnesses with one observation

| Word | Axes | s | T | m | P |
|---|---|---|---|---|---|
| E | empty | 0 | identity | 0 | 0 |
| C | 1 4 5 16 17 20 21 | 0 | identity | 0 | 1 |
| D | 2 1 3 4 5 8 9 12 13 1 | 0 | identity | 1 | 1 |
| H | C followed by D | 0 | identity | 1 | 0 |

C uses the seven nonzero vectors of a totally silent three-dimensional subspace. The [earlier execution study](../consciousness/execution/README.md) used this identity to synthesize a missing turn. All these turns commute. Each basis vector occurs four times and each pair of basis coordinates occurs together twice, so their rank-one changes sum to zero. All 5,040 orders give the same result. D uses only the first four coordinates and its order matters. It was found by comparing short words with identical sum and action. Repeated labels count as positions in the action. They cancel for the two scores. A word and its reduced support need not have the same action.

Lean verifies the three nonempty permutations on all 64 inputs and the four summary values. The code updates m by B(s,q), the parity of cross pairs with the appended label. P changes by the complementary bit. These witnesses extend to every standard binary symplectic space of even dimension at least six by leaving the other coordinates fixed.

For every background word, appending any of E,C,D,H leaves its observation unchanged and shifts the scores by the indicated pair, because the added sum is zero. Thus *each* reachable observation admits all four answers. No probability statement follows. No common prefix, suffix, repeated endpoint query or adaptive procedure receiving only complete actions and charges can separate equal observations. This follows from composition of the two observed quantities. Access to intermediate factors is different.

## Exact small dimensions

Python breadth-first search starts with the empty word and appends each nonzero axis to each new state (s, images of a basis, m, P). Linearity makes the basis images exact. The state suffices to compute every successor, so exhaustion covers all word lengths. Distances count individual turns.

| Dimension | Reachable states | Distinct (s,T) | Possible score pairs per observation |
|---|---:|---:|---:|
| 2 | 24 | 24 | 1 |
| 4 | 23,040 | 11,520 | 2 |
| ≥6, even | — | — | 4 |

In dimension four the differences over the identity with zero sum are 00 and 11. The shortest word giving 11 there has length 10. Appending it toggles both scores. Therefore m XOR P is the one surviving bit. Finite exhaustion and minimality are computational results. The general extension is a written argument. The Obelisk Core replay tests five signatures on the four explicit witnesses. It is independent of the breadth-first search for the size of the state space.

## Next question

Which information can pass from one composite to another if a comparison is allowed *inside* a composite? Require any proposed mechanism to give an explicit local rule and explain whether it depends on choosing a factorization or a cut. Use E,C,D,H as a rejection test. An output depending solely on the completed transformation and charge cannot work. A mechanism separating them must retain information beyond that interface. The exact minimum additional capacity for reporting both scores at every endpoint is two bits from dimension six onward. Necessity is the fourfold collision. Sufficiency is the explicit update above. This is a conditional resource price, not a deduction that such a mechanism occurs.

## Sources and verification

I screened the local index of 664 threads including 30 archived and searched latest final messages available for 632 indexed IDs. I also inspected the latest replies or progress in 29 other recent Codex app threads. This was a targeted review, not a full proof audit. The [closed-loop discussion](codex://threads/01a281f5-850f-7e73-9c8f-3465066d166f), [regrouping discussion](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca), [boundary comparison](codex://threads/01a2823d-b1f8-7041-8944-644de39c94b9) and [continuity example](../continuity/README.md) motivate the test. Their models differ. The binary witnesses do not establish a result about quantum phases or boundary gluing.

Run bash verify-loops.sh in the setup of README.md, and python3 loops.py with the sibling Obelisk Core. The Lean file is standalone with its Mathlib import. The replay script also checks the previous chain.
