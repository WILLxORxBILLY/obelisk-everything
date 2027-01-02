# Exact price of a beginning detectable from one state

The [rigidity theorem](README.md) and the [periodic obstruction](ORIGIN.md) interact. Can a law close to the rigid pair make **a single present profile** certify an absolute first 255 turn, with no previous profile, clock, endpoint difference or event log?

Take a stationary deterministic law on the full nonzero bank, translation equivariant and locally idle or one native effective turn. Histories follow it at each step, are connected, have a successor at every visited context and may be rays or lines. Measure the failure of positive preservation by L as in [the margin proof](MARGIN.md).

**Theorem.** The minimum L allowing a state with no predecessor and an indefinitely effective continuation beginning with 255 is exactly **488**. The same minimum suffices for a transient state of any kind. For any odd cube dimension d≥3 replace 255 by the all-port sum c and 488 by n(N/4−d) where n=2^d and N=2^n. Full cube symmetry and effectiveness on *every* odd input can both be retained.

Below this threshold the only possibilities are identity and T_c. Both are permutations. Neither has even one transient state. This proves both lower bounds. We now attain them simultaneously.

## Derivation and native source query

The small-deviation estimate singles out a free translation orbit at equality. Search the unit orbit, starting from T_c off that orbit, and demand that every odd state stay odd and move. On the historical cube, equivariance under all port symmetries and a different image for port 1 leave these possibilities. The search enumerates all profiles for that image.

| Image of 1 | Lost comparisons | Profiles without predecessors |
|---:|---:|---:|
| 22 | 512 | 8 |
| 127 | 488 | 0 |
| 151 | 488 | 8 |

[Search](sourcecost.py) · [Ledger](data/sourcecost.json) · [Native query](data/AskSources.obl) · [Tests](data/Sources.obl) · [Reversed tests](data/SourcesReverse.obl)

For the survivor the evaluator forms every successor with turn. Against these cases, for each candidate profile, conjoin its eight required comparison bits using change and other. Ask force for a constant zero reading on the matching fibre. By F16 the question passes precisely when that fibre is inhabited. No source list is supplied. The eight empty fibres are exactly the complements of unit masks. The test also checks every post-law comparison and all eight paths through the first return. The search and validation use O(N²) pair tests per candidate, with n bits per profile. No assertion of efficient scaling in n is needed for the analytic construction.

## Why this works in all odd dimensions

Write A for adjacency and P for the antipodal port permutation. The discovered mask 151 is the sum of port 1, its neighbours and its antipode. Define Z=I+A+P over the binary field. Use F(e)=Ze on unit masks e, and T_c elsewhere. The summands commute, are symmetric, and square to I. Thus Z²=I, and Z preserves comparison since ZᵀAZ=A. The rule respects every cube symmetry.

The weight of Ze is d+2, odd, strictly between 1 and n−1. The turn is effective since B(e,Ze)=1. For every port neighbour f of e,

    B(Ze,T_c f) = B(Ze,f+c) = 1+1 = 0.

Indeed AZ=A+I+AP and AP has support at distance d−1, disjoint from the neighbours. Each changed e would lose N/4 positive comparisons against the unchanged reference T_c, by independence of the two different nonzero response rows. Exactly the d port neighbours among them receive changed images and are saved by Z. This gives the claimed equality.

Exactly the states c+e lack predecessors. They lose their unique preimage e under T_c and no new image has weight n−1. From any such state the law follows

    c+e  →  e  →  Ze  →  c+Ze  →  Ze  →  …

Every transition is hot. The last two masks have weights strictly between 1 and n−1, so they alternate forever. For the first port this is

    254  —255→  1  —150→  151  —255→  104  —255→  151  →  …

A single verified occurrence of **any** weight-seven state in this law therefore forces that very state to be first and 255 to act next. Mere knowledge that a transient state occurs is weaker. Starting at 1 is legal too and gives a first actor of 150. The same law also admits a beginningless line alternating 151 and 104.

## Why the primitive question is still open to a negative answer

No obligation to start at a state without predecessors was used to derive the graph. No sighting of such a state follows from having drawn the graph. The construction quantifies the change of law needed to admit a witness. It supplies neither a physical reason to adopt that law nor a reason that the witness occurs. If arbitrary idle insertions outside the specified law are allowed, the conclusion about the first context would also need revision.
