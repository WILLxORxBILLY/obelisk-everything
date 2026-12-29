# What it costs to turn existence into an actual positive reply

[Lean reduction](Witness.lean) · [Native test](Prior.obl) · [Finite checks](Witness.py)

An expression might have to give a demonstrable example of a distinction. This tests a stronger interpretation of existence than merely having a true existential formula. Three tasks have different exact costs.

## The three questions

Suppose a table on n named positions is hidden. Its comparison is symmetric, binary and self-silent. The only promise is rank at least 2s, with 1≤s≤floor(n/2). Taking s=1 is exactly [F2](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md). A call returns a comparison bit. We may even ask for the comparison of two arbitrary formal XORs of positions by [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Coefficients can depend on all preceding answers. The hidden bits enter only through the calls and any specified prior record. We charge no computation on previous answers. In the upper bounds only original pairs are called.

Write C(a,2)=a(a−1)/2, m=C(n,2), and

    τ = min{ m − C(2s−1,2), C(n−s+1,2) }.

| Required result on every admissible table | Minimum worst-case calls |
|---|---:|
| State whether a positive comparison exists | 0 |
| Name a pair guaranteed positive | τ−1 |
| Obtain a positive reply on an actual call | τ |

For F2 alone, τ=m. For full rank in even dimension, τ=n−1. On two positions the name of the unique positive pair follows before any call, yet obtaining its reply still costs one. On six positions the three possible rank promises give witness costs 15, 10 and 5 respectively.

These are guarantees for a procedure that delivers a result. They quantify the work implicit in the stronger requirements. F2 alone does not require the procedure to run. Nor does an actual positive reply always take τ calls. It could happen on the first one.

## Reduction for arbitrary families, even with adaptation

Take any nonempty family of possible inputs with a fixed menu of tests. Suppose each input has a positive test. Let τ be the smallest number of tests covering the family, meaning that each input gives one on at least one of these tests.

Follow a deterministic procedure down the branch receiving only zero replies. For a guaranteed witness, the questions on that branch must cover all inputs. Otherwise an uncovered input follows that very branch and no positive reply occurs. For naming a guaranteed positive test, add the final proposed test to the list and the same argument applies. One can truncate the decision tree at the worst feasible depth and fill any infeasible branches arbitrarily. Conversely scan a minimum cover until a positive reply arrives. To save one call when only a name is required, name the last remaining test after every previous one was negative. [Witness.lean](Witness.lean) checks the depth bounds, restriction to the negative branch and the two matching scans.

This exact one-call gap uses a common fixed menu. If only original pairs may be named and a larger set may be called, the same lower bound follows by appending the proposed original test. The upper bound still holds here because the optimal cover below uses original pairs.

## Why the rank promise gives this precise τ

Each call along the negative branch is a linear equation in the m unknown entries, even when both arguments are XORs. Thus k negative replies leave a linear space of dimension at least m−k before imposing the promise. To cover the promise every matrix in this residual space must have rank at most 2s−2.

We use the established bounded-rank theorem for alternating matrices over arbitrary fields, as given in Roy Meshulam, [Maximal rank in matrix spaces via graph matchings, Theorems 1.2 and 1.4](https://arxiv.org/pdf/1703.05551#page=3). The sharp maximum dimension is

    d = max{ C(2s−1,2), m − C(n−s+1,2) }.

Thus k≥m−d. The two attaining spaces are tables supported within 2s−1 positions and tables supported on edges meeting s−1 fixed positions. The former has even rank at most 2s−2. For the latter, the columns outside the fixed positions are supported inside them, so the total rank is at most 2(s−1). Test every coordinate outside the larger support. The negative branch is now impossible under the promise. This proves the formula.

### Binary proof of the dimension input

Here are the details in the case used, following the matching argument. Order the upper triangle by decreasing weights 2^i+2^j on pairs i<j. Take an echelon basis for the residual space and draw its distinct leading edges. A matching of s leading edges would give a matrix of rank at least 2s.

Indeed take a sum of their s basis matrices with separate binary variables as coefficients. On the matched 2s vertices form the polynomial that sums the products along all perfect matchings. Its square is the determinant. In the binary determinant expansion, permutations with cycles longer than two cancel against their inverses and the diagonal is zero. The coefficient of the product of all s variables in the matching polynomial is one. Every matching has the same total weight, the sum of vertex weights. Using even one edge below the leading edge of its assigned variable would lower that weight. Thus only the leading matching contributes. Reducing powers of binary variables cannot change that coefficient since the polynomial has degree at most s. Some binary evaluation therefore has nonzero determinant.

For completeness, a graph with no matching of size s has at most d edges. Shift neighbors of a higher vertex j to a lower vertex i whenever the replacement edge is missing and not a loop. A new matching using a shifted edge ik lifts by putting jk back if j is unused. If jl is used then il was already present, so replace both by jk and il. Repeating decreases the sum of endpoint numbers until stable. In the shifted graph at least one of the disjoint edges {i,2s+1−i}, 1≤i≤s, is missing. By downward closure, every edge then meets the first i−1 vertices or lies inside positions i through 2s−i. The bound

    m − C(n−i+1,2) + C(2s−2i+1,2)

is convex in i and reaches its maximum at i=1 or i=s. Those give d. The number of leading edges is the dimension, as required.

## What the expression already knows

Supply a b-bit record before any calls, with its contents allowed to depend on the hidden table. Let w count subsequent calls guaranteed sufficient to obtain an actual positive reply **after the record was supplied**. The record itself is data, with no authenticated past calls assumed.

| Best record allowed | Exact minimum worst-case w |
|---|---:|
| Any function of the table | ceil(τ/2^b) |
| Only linear or affine bits of the table | max(1, τ−b) |

For arbitrary records take the union of the negative-branch covers for at most 2^b messages. Conversely partition a minimum cover into that many nearly equal groups, omitting empty groups. Encode a group containing a positive test. For affine records fix the record of the zero table even though zero violates the promise. It costs at most b homogeneous constraints to agree with that record. Fewer than τ−b calls cannot exclude the entire promise there. One actual call is always necessary. Storing b entries of a minimum cover, or all entries if fewer, attains the bound. A known positive entry still needs to be called. For naming alone subtract one in both rows.

## Charging nonlinear work gives a conservation bound

Suppose the record is prepared using XOR, constants and at most p shared binary products of the [F9](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) type on the original table bits. One lower bound holds across all these choices,

    b + p + w ≥ τ.

This does not charge the preparer for inspecting the table. It quantifies even that generous case. Process the p products in dependency order. Restrict one operand of each to its value at zero. That operand is affine on the subspace left by earlier restrictions. This costs at most one dimension and makes the product affine there. Now also fix the b output bits to their values at zero, and take the negative branch of the subsequent procedure. Unless b+p+w≥τ the remaining subspace still contains an admissible table, a contradiction. The argument also works for a preparer defined only on promised inputs by taking the total Boolean circuit's value at zero.

For **one stored bit** the sharp tradeoff at every p is

    w = max{ ceil(τ/2), τ−1−p }.

Choose a group of min(p+1,floor(τ/2)) tests from the optimal cover. Store their OR using one product per merge since OR is XOR plus product. Search that group if positive and the complement otherwise. When τ=1 no prior information is needed. More generally the lower bound is attained whenever one can partition τ into b+1 groups of size at most w with the last group of size w and b nonempty others, and use τ−w−b products for their b ORs. An exact simultaneous optimum for arbitrary b,p outside these regimes is not claimed.

[Prior.obl](Prior.obl) represents all 63 nonzero four-position tables with no extra rank promise. No prior record requires six calls. One XOR bit gives an optimum of five. With two products one can store the OR of three chosen entries and reduce the worst case to three calls. The native tests check the relevant forced and undetermined answers for both groups. [Witness.py](Witness.py) reconstructs the candidate table, checks all 2,825 linear subspaces of the six-entry space for the rank bounds, and independently minimizes original-pair covers for n through six. The general dimension and cost arguments above are written proofs.
