# Optimal equality tests on the two starts

**20, 36 or 118 comparisons suffice, and each number is sharp even for adaptive tests.** The target is carrying on all readings reached by legal trees from $x,y$. One query asks whether the outputs of two specified legal trees are equal. The two trees can be arbitrarily large. The tester learns just this Boolean answer. Recovery, where specified, is a promise.

| Suite | Promise | Decide | Reference states | Active ordered cells | Comparisons |
|---|---|---|---:|---:|---:|
| `keep_R` | Recover the second maker given the first and the product | Right carrying | 6 | 24 | **20** |
| `both` | Loss allowed | Right and left carrying | 8 | 42 | **36** |
| `right` | Loss allowed | Right carrying | 14 | 130 | **118** |

Use the rows with the selected suite name in [comparisons.tsv](comparisons.tsv). Accept exactly when every comparison in those rows returns equal. For example, the first `keep_R` comparison tests `[x,[y,x]]` against `y`. For `both` these trees have different made status, so that equality would be too strong.

The inputs are the existing [ordered trees and readings](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L5-L54). An internal node fires only on two different meanings, and its meaning is the third. Each reading retains the meaning and computes the next output from its children's readings. A right turn by $c$ takes $s$ to $s*c$ when active and keeps $s$ otherwise. Left turns use $c*s$ when active. Carrying means $T(s*t)=T(s)*T(t)$ for every active pair and every actor. We place no size bound on the reached part. No equality at unused states is inferred. The [four local tests](PROBES.md) assume cyclic return everywhere, a stronger promise.

## Construction

Evaluate every tree in the corresponding finite table $A$. Each table retains the meaning and the sign, starting with sign zero at each seed. At a firing, XOR the child signs with the bit for going against the round $x,y,z$. The eight-state table also records whether the tree was made by a firing. The fourteen-state table further records whether the leftmost leaf was $x$ or $y$. Thus the three tables have respectively $6$, $2+6$ and $2+12$ reached states. In each the required turns carry. In the fourteen-state table the first leaf stays fixed during a right turn. Left carrying can fail there.

For each reached state $a$, choose a shortest legal representative $r_a$ by increasing number of firings, always forming new representatives from chosen children. For each active ordered pair $a,b$ compare

$$[r_a,r_b]\quad\text{with}\quad r_{a*b}.$$

Omit each row where the trees are literally the same. Exactly $|A|-2$ rows disappear, one defining product for each representative beyond the two seeds. The numbers of states of the three meanings are $(2,2,2)$, $(3,3,2)$ and $(5,5,4)$. Summing the products of sizes over distinct ordered meanings gives the active-cell counts above.

**Why passing suffices.** Map $a$ to the tested reading of $r_a$. The rows say exactly that this map preserves every active product. It preserves meanings, hence also the silent branches of both turns. Induction on the tree shows that the map hits every reached reading. The required carrying laws in $A$ therefore descend to the tested reading.

**Why every row is necessary for a carrying reading.** The reference tables give the finest possible distinctions in their respective regimes. For six and eight states see [`read_alike` and `made_things_alike`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L159-L357). The following finite derivation verifies the needed implication in all three regimes independently, including the bound of fourteen.

Start with 132 **distinct syntactic trees** consisting of the two leaves and the 130 active products of the fourteen representatives. Every representative occurs among them, and so do both trees of every test in all three suites. Use the tags to choose these trees only. Begin with no equalities between distinct trees. Repeat the following deductions on the current classes.

1. Known products with the same input classes have equal outputs.
2. For `keep_R`, equal first inputs and equal outputs imply equal second inputs.
3. For each known product and representative actor, look up the turn of the product and the product of the two turns. A silent turn returns its target. Whenever both sides can be evaluated with known products, identify them by right carrying. In `both` also use left carrying.

Each identification follows from equations at reached readings. A missing lookup licenses no inference. The [calculation](suite.py) uses the previous classes to form the lookup table in each round. The resulting class counts are

| Suite | Counts through closure |
|---|---|
| `keep_R` | 132 → 102 → 52 → 8 → 6 |
| `both` | 132 → 86 → 14 → 8 |
| `right` | 132 → 102 → 56 → 14 |

The calculation checks **each required equality** in the final classes. Induction as above then gives factorization of every legal tree through the corresponding table. This argument only requires sound deductions on the finite list, with no completeness assumption about the procedure.

## Why even adaptive tests need this many equal answers

Write $D$ for the number of retained rows. Attach an extra bit to the reference reading. Assign one free bit $h_{ab}$ per retained cell, setting it to zero on defining cells. Give both seeds bit zero. Use the product

$$(a,p)*(b,q)=(a*b,\ p\mathbin{\oplus}q\mathbin{\oplus}h_{ab}).$$

This describes a family of questions on the original trees. Both maker recoveries hold in the six-state case since the underlying table recovers both makers, then XOR recovers the missing bit. Opposite orders remain distinct in all cases.

Every representative has extra bit zero. The test for cell $(a,b)$ reads exactly $h_{ab}$. Thus every nonzero assignment violates the required carrying by the necessity just proved. There is a second check. Evaluating the differences of the two sides of right carrying at the representatives gives linear forms of ranks **20, 36, 118** respectively. So in fact every nonzero assignment already fails on the right.

Follow any exact tester on the reference reading. Every **unequal** reply stays unequal throughout this family by projection. Every **equal** reply imposes at most one homogeneous binary linear equation, since the extra bit of any tree is the XOR of the variables encountered, with multiplicity. With fewer than $D$ equal replies a nonzero assignment survives. It produces the very same transcript, including any adaptive choices, yet the decision must change. This proves the bound even if the tester also asks arbitrarily many questions receiving unequal replies.

These adversaries are finite. One nonzero cell supplies both bits over its output. Using this doubled reading in the second slot and varying the first reaches both bits at every made state of each other meaning, then at its own meaning as well. The first slot can supply either sign and, when recorded, either first leaf. Thus a nonzero assignment reaches exactly 12, 14 or 26 states respectively. In the six-state case **every** proper refinement respecting second recovery has at least twelve reached states by the same propagation of distinct answers.

For either loss-allowed suite one can use a smaller adversary. Let the extra bit depend only on the final cell, discarding both child bits. For each reference output, draw a graph whose vertices are the active cells giving it. An equal reply between products joins their final cells. The seeds have their own distinct tags. Each graph must be connected. Otherwise set the extra bit to one just on a component missing the defining cell. This splits one reached state, preserves every reply and fails a required equality. **Nine or fifteen reached states** suffice for these adversaries.

## Tree costs are sharp as well

Count a firing once per occurrence in a written tree. The cost of a question sums the costs of its two trees. Depth and cost are zero for leaves. These bounds count literal occurrences, with no discount for shared computations.

| Suite | Largest single tree in firings | Maximum depth | Largest comparison in firings | Total firings |
|---|---:|---:|---:|---:|
| `keep_R` | 5 | 3 | 6 | 84 |
| `both` | 5 | 3 | 6 | 192 |
| `right` | 9 | 4 | 12 | 888 |

Let $d(a)$ denote the shortest cost of a tree representing $a$. In the loss-allowed cases take the final-cell bit family. In the recovery case use the additive bit family. In either case the equal replies must have rank $D$. Select a nonsingular square submatrix of replies against variables. A nonzero determinant term assigns each variable a **different** reply in which it occurs.

For cell $(a,b)$, one tree in its assigned reply contains that cell, so has cost at least $1+d(a)+d(b)$ and the analogous minimum depth. In the final-cell family the occurrence is at the root, so the other tree costs at least $d(a*b)$. In the additive family it may lie deeper. In the six-state table, $s*t=u$ implies $t*u=s$ and $u*s=t$. Thus either child's minimum cost is at most the parent's minimum cost plus one and the sibling's minimum cost. Applying this up the path shows that the rest of the occurrence tree together with the other tree costs at least $d(a*b)$.

The resulting bounds per assigned comparison are attained by the displayed construction. [The script](suite.py) verifies that the representatives minimize both cost and depth by the corresponding local inequalities at every active cell. Induction on arbitrary trees proves their minimality.

Run `python3 -IB suite.py` here to reproduce [the log](logs/suite.txt). The script recomputes and byte-checks [the entire suite](comparisons.tsv). Use `python3 -IB suite.py --tsv` to emit it. The finite derivation and rank calculations are Python checks. The optimality proofs above are by hand.
